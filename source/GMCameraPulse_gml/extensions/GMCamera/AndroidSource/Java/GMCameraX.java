package com.gamemaker.GMCamera;

import android.Manifest;
import android.app.Activity;
import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.ImageFormat;
import android.graphics.Matrix;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.params.StreamConfigurationMap;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Range;
import android.util.Size;
import android.view.Surface;
import android.view.WindowManager;

import androidx.annotation.NonNull;
import androidx.annotation.OptIn;
import androidx.camera.camera2.interop.Camera2CameraInfo;
import androidx.camera.camera2.interop.ExperimentalCamera2Interop;
import androidx.camera.core.Camera;
import androidx.camera.core.CameraInfo;
import androidx.camera.core.CameraSelector;
import androidx.camera.core.CameraState;
import androidx.camera.core.ConcurrentCamera;
import androidx.camera.core.ExposureState;
import androidx.camera.core.FocusMeteringAction;
import androidx.camera.core.ImageAnalysis;
import androidx.camera.core.ImageCapture;
import androidx.camera.core.ImageCaptureException;
import androidx.camera.core.ImageProxy;
import androidx.camera.core.SessionConfig;
import androidx.camera.core.SurfaceOrientedMeteringPointFactory;
import androidx.camera.core.UseCaseGroup;
import androidx.camera.core.ZoomState;
import androidx.camera.core.resolutionselector.ResolutionSelector;
import androidx.camera.core.resolutionselector.ResolutionStrategy;
import androidx.camera.lifecycle.ProcessCameraProvider;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleRegistry;
import androidx.lifecycle.Observer;

import com.google.common.util.concurrent.ListenableFuture;

import java.io.File;
import java.io.FileOutputStream;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;

/**
 * CameraX for GMCamera's C++ (src/backends/backend_android.cpp), which calls the static methods here and gets frames
 * through the native ones. CameraX only works on the main thread, so every command is posted there; frames arrive on one
 * background thread per camera (keep-latest: CameraX drops what we are too slow for).
 */
public final class GMCameraX {

    static { System.loadLibrary("GMCamera"); }

    public interface ActivitySource { Activity get(); }

    private static final int PERMISSION_REQUEST = 0x6CA3;            // a 16-bit code no other extension uses
    private static final String PREFS = "GMCamera";
    private static final String PREF_ASKED = "asked_camera";
    // DeviceCameraError
    private static final int NOT_FOUND = -3, PERMISSION_DENIED = -4, IN_USE = -5, OPEN_FAILED = -6, DISCONNECTED = -7,
                             IO_FAILED = -11, FAILED = -13;

    private static final Handler main = new Handler(Looper.getMainLooper());
    private static final List<Session> sessions = new ArrayList<>();  // main thread
    private static volatile ActivitySource source;
    private static volatile boolean resumed = true;
    private static ProcessCameraProvider provider;
    private static Owner owner;
    private static CameraManager.AvailabilityCallback availability;

    private static native void nativeInit();
    private static native void nativeFrame(long session, int width, int height, ByteBuffer y, ByteBuffer u, ByteBuffer v,
                                           int yStride, int uvStride, int uvPixelStride, int rotation, long timestampNs);
    private static native void nativeReady(long session, boolean torch, float zoomMin, float zoomMax, float zoom,
                                           double evMin, double evMax, boolean focus, boolean flash, double fps);
    private static native void nativeFailed(long session, int error, String message);
    private static native void nativeInterrupted(long session, boolean on, String message);
    private static native void nativePhoto(long photo, int error, String message, int width, int height, long size);
    private static native void nativePermission(boolean granted, boolean asked);
    private static native void nativeDevicesChanged();

    private GMCameraX() { }

    public static void setActivitySource(ActivitySource s) { source = s; nativeInit(); }
    private static Activity activity() { ActivitySource s = source; return s == null ? null : s.get(); }

    // -----------------------------------------------------------------------------------------------------------------
    // Activity events
    // -----------------------------------------------------------------------------------------------------------------

    public static void onActivityResumed(boolean on) {
        resumed = on;
        main.post(() -> {
            if (owner != null) owner.registry.setCurrentState(on ? Lifecycle.State.RESUMED : Lifecycle.State.CREATED);
            if (!on) for (Session s : sessions) nativeInterrupted(s.id, true, "the game is in the background");
        });
    }

    /** One lifecycle for every camera: it follows the game's activity (the runner's is no LifecycleOwner). */
    private static final class Owner implements LifecycleOwner {
        final LifecycleRegistry registry = new LifecycleRegistry(this);
        @NonNull @Override public Lifecycle getLifecycle() { return registry; }
    }

    // -----------------------------------------------------------------------------------------------------------------
    // Permission
    // -----------------------------------------------------------------------------------------------------------------

    /** DeviceCameraPermission: 0 not asked yet, 1 refused, 3 granted. */
    static int permission() {
        Activity a = activity();
        if (a == null) return 0;
        if (a.checkSelfPermission(Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED) return 3;
        return a.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getBoolean(PREF_ASKED, false) ? 1 : 0;
    }

    static void requestPermission() {
        main.post(() -> {
            Activity a = activity();
            if (a == null) { nativePermission(false, false); return; }
            if (permission() == 3) { nativePermission(true, true); return; }
            // asked before and the system would not show the question again: answer at once
            if (permission() == 1 && !a.shouldShowRequestPermissionRationale(Manifest.permission.CAMERA)) { nativePermission(false, true); return; }
            a.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putBoolean(PREF_ASKED, true).apply();
            a.requestPermissions(new String[] { Manifest.permission.CAMERA }, PERMISSION_REQUEST);
        });
    }

    public static void onPermissionResult(int requestCode, String[] permissions, int[] results) {
        if (requestCode != PERMISSION_REQUEST) return;
        boolean granted = false;
        for (int i = 0; permissions != null && results != null && i < permissions.length && i < results.length; i++)
            if (Manifest.permission.CAMERA.equals(permissions[i])) granted = results[i] == PackageManager.PERMISSION_GRANTED;
        nativePermission(granted, true);
    }

    // -----------------------------------------------------------------------------------------------------------------
    // Devices: Camera2's list needs no permission and no waiting
    // -----------------------------------------------------------------------------------------------------------------

    static boolean isSupported() {
        Activity a = activity();
        return a != null && a.getPackageManager().hasSystemFeature(PackageManager.FEATURE_CAMERA_ANY);
    }

    /** One line per camera: id, facing, torch, then width:height:fps for each size, all separated by tabs. */
    static String devices() {
        StringBuilder out = new StringBuilder();
        Activity a = activity();
        if (a == null) return "";
        CameraManager cm = (CameraManager) a.getSystemService(Context.CAMERA_SERVICE);
        try {
            for (String id : cm.getCameraIdList()) {
                CameraCharacteristics c = cm.getCameraCharacteristics(id);
                Integer lens = c.get(CameraCharacteristics.LENS_FACING);
                int facing = lens == null ? 0 : lens == CameraCharacteristics.LENS_FACING_FRONT ? 1 : lens == CameraCharacteristics.LENS_FACING_BACK ? 2 : 3;
                out.append(id).append('\t').append(facing).append('\t').append(Boolean.TRUE.equals(c.get(CameraCharacteristics.FLASH_INFO_AVAILABLE)) ? 1 : 0);
                StreamConfigurationMap map = c.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
                Size[] sizes = map == null ? null : map.getOutputSizes(ImageFormat.YUV_420_888);
                for (int i = 0; sizes != null && i < sizes.length; i++) {
                    long ns = map.getOutputMinFrameDuration(ImageFormat.YUV_420_888, sizes[i]);
                    out.append(String.format(Locale.ROOT, "\t%d:%d:%.2f", sizes[i].getWidth(), sizes[i].getHeight(), ns > 0 ? 1e9 / ns : 30.0));
                }
                out.append('\n');
            }
        } catch (Exception e) {
            // a device policy can forbid the camera: then there are none
        }
        return out.toString();
    }

    static void watch(boolean on) {
        main.post(() -> {
            Activity a = activity();
            if (a == null) return;
            CameraManager cm = (CameraManager) a.getSystemService(Context.CAMERA_SERVICE);
            if (on && availability == null) {
                availability = new CameraManager.AvailabilityCallback() {
                    @Override public void onCameraAvailable(@NonNull String id) { nativeDevicesChanged(); }
                    @Override public void onCameraUnavailable(@NonNull String id) { nativeDevicesChanged(); }
                };
                cm.registerAvailabilityCallback(availability, main);
            } else if (!on && availability != null) {
                cm.unregisterAvailabilityCallback(availability);
                availability = null;
            }
        });
    }

    // -----------------------------------------------------------------------------------------------------------------
    // An open camera
    // -----------------------------------------------------------------------------------------------------------------

    private static final class Session {
        final long id;
        final String device;
        final int width, height;
        final double fps;
        final ExecutorService executor = Executors.newSingleThreadExecutor(r -> new Thread(r, "GMCamera"));
        volatile boolean closed, paused;
        ImageAnalysis analysis;
        ImageCapture capture;
        Camera camera;
        Observer<CameraState> observer;
        CameraInfo observed;
        boolean focusLocked;
        // analysis thread
        long rotationCheckedMs;
        int rotation = -1;

        Session(long id, String device, int width, int height, double fps) {
            this.id = id; this.device = device; this.width = width; this.height = height; this.fps = fps;
        }

        void analyze(ImageProxy image) {
            try {
                if (closed || paused) return;
                long now = SystemClock.uptimeMillis();
                if (now - rotationCheckedMs > 200) { // the player turned the phone: the next frames say so
                    rotationCheckedMs = now;
                    int r = displayRotation();
                    if (r != rotation) { rotation = r; analysis.setTargetRotation(r); if (capture != null) capture.setTargetRotation(r); }
                }
                ImageProxy.PlaneProxy[] p = image.getPlanes();
                nativeFrame(id, image.getWidth(), image.getHeight(), p[0].getBuffer(), p[1].getBuffer(), p[2].getBuffer(),
                            p[0].getRowStride(), p[1].getRowStride(), p[1].getPixelStride(), image.getImageInfo().getRotationDegrees(),
                            image.getImageInfo().getTimestamp());
            } finally {
                image.close();
            }
        }
    }

    @SuppressWarnings("deprecation")
    private static int displayRotation() {
        Activity a = activity();
        if (a == null) return Surface.ROTATION_0;
        return ((WindowManager) a.getSystemService(Context.WINDOW_SERVICE)).getDefaultDisplay().getRotation();
    }

    static void open(long id, String device, int width, int height, double fps) {
        main.post(() -> {
            Activity a = activity();
            if (a == null) { nativeFailed(id, OPEN_FAILED, "the game's activity is gone"); return; }
            Session s = new Session(id, device, width, height, fps);
            sessions.add(s);
            ListenableFuture<ProcessCameraProvider> f = ProcessCameraProvider.getInstance(a.getApplicationContext());
            f.addListener(() -> {
                try {
                    provider = f.get();
                    if (s.closed) return;
                    if (owner == null) {
                        owner = new Owner();
                        owner.registry.setCurrentState(resumed ? Lifecycle.State.RESUMED : Lifecycle.State.CREATED);
                    }
                    bindAll(s);
                } catch (Exception e) {
                    fail(s, OPEN_FAILED, words(e));
                }
            }, main::post);
        });
    }

    static void close(long id) {
        main.post(() -> {
            Session s = find(id);
            if (s == null) return;
            release(s);
            if (!sessions.isEmpty() && provider != null) bindAll(null); // the other one of a pair goes on alone
        });
    }

    private static String words(Throwable e) {
        Throwable t = e.getCause() != null ? e.getCause() : e;
        return t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
    }
    private static Session find(long id) {
        for (Session s : sessions) if (s.id == id) return s;
        return null;
    }
    private static void fail(Session s, int error, String message) {
        release(s);
        nativeFailed(s.id, error, message);
    }
    private static void release(Session s) {
        s.closed = true;
        sessions.remove(s);
        unobserve(s);
        if (provider != null) {
            try {
                if (sessions.isEmpty()) provider.unbindAll();
                else unbind(s);
            } catch (Exception e) {
                provider.unbindAll();
            }
        }
        if (s.analysis != null) s.analysis.clearAnalyzer();
        s.executor.shutdown();
    }
    private static void unbind(Session s) {
        if (s.analysis != null) provider.unbind(s.analysis);
        if (s.capture != null) provider.unbind(s.capture);
    }
    private static void unobserve(Session s) {
        if (s.observer != null && s.observed != null) s.observed.getCameraState().removeObserver(s.observer);
        s.observer = null;
        s.observed = null;
    }

    @OptIn(markerClass = ExperimentalCamera2Interop.class)
    private static String cameraId(CameraInfo info) { return Camera2CameraInfo.from(info).getCameraId(); }

    private static CameraSelector selector(String device) {
        return new CameraSelector.Builder().addCameraFilter(infos -> {
            List<CameraInfo> r = new ArrayList<>();
            for (CameraInfo i : infos) if (device.equals(cameraId(i))) r.add(i);
            return r;
        }).build();
    }

    private static void makeUseCases(Session s, boolean photos) {
        if (s.analysis != null) s.analysis.clearAnalyzer();
        ResolutionSelector size = new ResolutionSelector.Builder()
            .setResolutionStrategy(new ResolutionStrategy(new Size(s.width, s.height), ResolutionStrategy.FALLBACK_RULE_CLOSEST_HIGHER_THEN_LOWER))
            .build();
        s.rotation = displayRotation();
        s.analysis = new ImageAnalysis.Builder()
            .setBackpressureStrategy(ImageAnalysis.STRATEGY_KEEP_ONLY_LATEST)
            .setOutputImageFormat(ImageAnalysis.OUTPUT_IMAGE_FORMAT_YUV_420_888)
            .setResolutionSelector(size)
            .setTargetRotation(s.rotation)
            .build();
        s.analysis.setAnalyzer(s.executor, s::analyze);
        s.capture = photos ? new ImageCapture.Builder().setCaptureMode(ImageCapture.CAPTURE_MODE_MINIMIZE_LATENCY).setTargetRotation(s.rotation).build() : null;
    }

    /** Binds what is in sessions. added: the new one, the only one that may fail. */
    private static void bindAll(Session added) {
        if (sessions.size() > 2) { fail(added, IN_USE, "Android runs two cameras at once at most"); return; }
        if (sessions.size() == 2) {
            if (!bindPair(sessions.get(0), sessions.get(1))) {
                if (added != null) fail(added, IN_USE, "this device can't run these two cameras at once");
                if (!sessions.isEmpty()) bindAll(null);
            }
            return;
        }
        Session s = sessions.get(0);
        try {
            provider.unbindAll();
            CameraSelector sel = selector(s.device);
            if (!provider.hasCamera(sel)) { fail(s, NOT_FOUND, "the camera is gone"); return; }
            try {
                makeUseCases(s, true);
                bindOne(s, sel);
            } catch (IllegalArgumentException e) { // a weak camera that can't do both: no photos
                provider.unbindAll();
                makeUseCases(s, false);
                bindOne(s, sel);
            }
            started(s);
        } catch (Exception e) {
            fail(s, OPEN_FAILED, words(e));
        }
    }

    private static void bindOne(Session s, CameraSelector sel) {
        SessionConfig.Builder b = s.capture != null ? new SessionConfig.Builder(s.analysis, s.capture) : new SessionConfig.Builder(s.analysis);
        Range<Integer> fps = null;
        try {
            fps = pickFps(provider.getCameraInfo(sel), b.build(), s.fps);
            if (fps != null) {
                b.setFrameRateRange(fps);
                s.camera = provider.bindToLifecycle(owner, sel, b.build());
                return;
            }
        } catch (IllegalArgumentException | IllegalStateException e) {
            provider.unbindAll(); // the sizes don't go with that rate: let CameraX choose it
        }
        s.camera = s.capture != null ? provider.bindToLifecycle(owner, sel, s.analysis, s.capture) : provider.bindToLifecycle(owner, sel, s.analysis);
    }

    /** The range whose top is nearest to the wish; among those, the one that may slow down in the dark (to half at most). */
    private static Range<Integer> pickFps(CameraInfo info, SessionConfig config, double want) {
        Range<Integer> best = null;
        double bestCost = 1e9;
        for (Range<Integer> r : info.getSupportedFrameRateRanges(config)) {
            double cost = Math.abs(r.getUpper() - want) * 100;
            if (r.getUpper() < want) cost += 50;
            cost += r.getLower() < want * 0.5 - 0.01 ? 40 : r.getLower() * 0.1;
            if (cost < bestCost) { bestCost = cost; best = r; }
        }
        return best;
    }

    private static boolean bindPair(Session a, Session b) {
        for (List<CameraInfo> pair : provider.getAvailableConcurrentCameraInfos()) {
            CameraInfo ia = null, ib = null;
            for (CameraInfo i : pair) {
                if (a.device.equals(cameraId(i))) ia = i;
                if (b.device.equals(cameraId(i))) ib = i;
            }
            if (ia == null || ib == null) continue;
            try {
                unobserve(a);
                provider.unbindAll();
                makeUseCases(a, false);
                makeUseCases(b, false);
                List<ConcurrentCamera.SingleCameraConfig> l = new ArrayList<>();
                l.add(new ConcurrentCamera.SingleCameraConfig(ia.getCameraSelector(), new UseCaseGroup.Builder().addUseCase(a.analysis).build(), owner));
                l.add(new ConcurrentCamera.SingleCameraConfig(ib.getCameraSelector(), new UseCaseGroup.Builder().addUseCase(b.analysis).build(), owner));
                ConcurrentCamera both = provider.bindToLifecycle(l);
                for (Camera c : both.getCameras()) {
                    if (a.device.equals(cameraId(c.getCameraInfo()))) a.camera = c;
                    if (b.device.equals(cameraId(c.getCameraInfo()))) b.camera = c;
                }
                started(a);
                started(b);
                return true;
            } catch (Exception e) {
                return false;
            }
        }
        return false;
    }

    private static void started(Session s) {
        CameraInfo info = s.camera.getCameraInfo();
        ZoomState z = info.getZoomState().getValue();
        ExposureState ev = info.getExposureState();
        double step = ev.isExposureCompensationSupported() ? ev.getExposureCompensationStep().doubleValue() : 0;
        boolean focus;
        try {
            focus = info.isFocusMeteringSupported(focusAction(s, 0.5, 0.5, true));
        } catch (Exception e) {
            focus = false;
        }
        nativeReady(s.id, info.hasFlashUnit(), z == null ? 1 : z.getMinZoomRatio(), z == null ? 1 : z.getMaxZoomRatio(), z == null ? 1 : z.getZoomRatio(),
                    ev.getExposureCompensationRange().getLower() * step, ev.getExposureCompensationRange().getUpper() * step, focus,
                    info.hasFlashUnit() && s.capture != null, s.fps);
        unobserve(s);
        s.observed = info;
        s.observer = state -> {
            CameraState.StateError e = state.getError();
            if (s.closed || e == null) return;
            switch (e.getCode()) {
                case CameraState.ERROR_CAMERA_IN_USE:
                case CameraState.ERROR_MAX_CAMERAS_IN_USE:
                case CameraState.ERROR_OTHER_RECOVERABLE_ERROR:
                    nativeInterrupted(s.id, true, "another app is using the camera");
                    break;
                case CameraState.ERROR_CAMERA_DISABLED:
                    fail(s, PERMISSION_DENIED, "the device's policy does not allow the camera");
                    break;
                case CameraState.ERROR_STREAM_CONFIG:
                    fail(s, OPEN_FAILED, "the camera can't give this size");
                    break;
                case CameraState.ERROR_DO_NOT_DISTURB_MODE_ENABLED:
                    fail(s, OPEN_FAILED, "Do Not Disturb stops the camera on this device");
                    break;
                default: // removed, fatal
                    fail(s, DISCONNECTED, "the camera was unplugged or stopped working");
                    break;
            }
        };
        info.getCameraState().observeForever(s.observer);
    }

    static void setPaused(long id, boolean on) {
        main.post(() -> { Session s = find(id); if (s != null) s.paused = on; });
    }

    // -----------------------------------------------------------------------------------------------------------------
    // Controls. x, y: 0-1 in the picture as it is stored (not turned)
    // -----------------------------------------------------------------------------------------------------------------

    private static FocusMeteringAction focusAction(Session s, double x, double y, boolean keep) {
        SurfaceOrientedMeteringPointFactory f = new SurfaceOrientedMeteringPointFactory(1f, 1f, s.analysis);
        FocusMeteringAction.Builder b = new FocusMeteringAction.Builder(f.createPoint((float) x, (float) y));
        if (keep) b.disableAutoCancel(); else b.setAutoCancelDuration(5, TimeUnit.SECONDS);
        return b.build();
    }

    /** what: 0 torch, 1 zoom, 2 exposure (EV), 3 focus point, 4 focus mode (1 = locked) */
    static void control(long id, int what, double a, double b) {
        main.post(() -> {
            Session s = find(id);
            if (s == null || s.camera == null) return;
            try {
                switch (what) {
                    case 0: s.camera.getCameraControl().enableTorch(a != 0); break;
                    case 1: s.camera.getCameraControl().setZoomRatio((float) a); break;
                    case 2: {
                        double step = s.camera.getCameraInfo().getExposureState().getExposureCompensationStep().doubleValue();
                        if (step > 0) s.camera.getCameraControl().setExposureCompensationIndex((int) Math.round(a / step));
                        break;
                    }
                    case 3: s.camera.getCameraControl().startFocusAndMetering(focusAction(s, a, b, s.focusLocked)); break;
                    case 4:
                        s.focusLocked = a != 0;
                        if (s.focusLocked) s.camera.getCameraControl().startFocusAndMetering(focusAction(s, 0.5, 0.5, true));
                        else s.camera.getCameraControl().cancelFocusAndMetering();
                        break;
                    default: break;
                }
            } catch (Exception e) {
                // the camera just closed
            }
        });
    }

    // -----------------------------------------------------------------------------------------------------------------
    // Photos: a full-size JPEG, turned upright and saved
    // -----------------------------------------------------------------------------------------------------------------

    static void takePhoto(long id, long photo, String path, int quality, int flash, boolean mirrored) {
        main.post(() -> {
            Session s = find(id);
            if (s == null || s.capture == null) { nativePhoto(photo, 1, "", 0, 0, 0); return; } // 1: save the live picture instead
            s.capture.setFlashMode(flash == 2 ? ImageCapture.FLASH_MODE_ON : flash == 1 ? ImageCapture.FLASH_MODE_AUTO : ImageCapture.FLASH_MODE_OFF);
            ExecutorService io = Executors.newSingleThreadExecutor();
            s.capture.takePicture(io, new ImageCapture.OnImageCapturedCallback() {
                @Override public void onCaptureSuccess(@NonNull ImageProxy image) {
                    try {
                        ByteBuffer b = image.getPlanes()[0].getBuffer();
                        byte[] jpeg = new byte[b.remaining()];
                        b.get(jpeg);
                        int turn = image.getImageInfo().getRotationDegrees();
                        image.close();
                        save(photo, jpeg, turn, path, quality, mirrored);
                    } catch (Throwable e) { // also OutOfMemoryError
                        nativePhoto(photo, FAILED, words(e), 0, 0, 0);
                    }
                    io.shutdown();
                }
                @Override public void onError(@NonNull ImageCaptureException e) {
                    nativePhoto(photo, FAILED, words(e), 0, 0, 0);
                    io.shutdown();
                }
            });
        });
    }

    private static void save(long photo, byte[] jpeg, int turn, String path, int quality, boolean mirrored) {
        Bitmap bmp = BitmapFactory.decodeByteArray(jpeg, 0, jpeg.length);
        if (bmp == null) { nativePhoto(photo, FAILED, "the photo could not be read", 0, 0, 0); return; }
        if (turn != 0 || mirrored) {
            Matrix m = new Matrix();
            m.postRotate(turn);
            if (mirrored) m.postScale(-1, 1);
            Bitmap up = Bitmap.createBitmap(bmp, 0, 0, bmp.getWidth(), bmp.getHeight(), m, true);
            if (up != bmp) bmp.recycle();
            bmp = up;
        }
        File file = new File(path), folder = file.getParentFile();
        if (folder != null && !folder.exists()) folder.mkdirs();
        boolean ok = false;
        String why = "can't write " + path;
        try (FileOutputStream o = new FileOutputStream(file)) {
            ok = bmp.compress(path.toLowerCase(Locale.ROOT).endsWith(".png") ? Bitmap.CompressFormat.PNG : Bitmap.CompressFormat.JPEG, quality, o);
        } catch (java.io.IOException e) {
            why = words(e);
        }
        if (ok) nativePhoto(photo, 0, "", bmp.getWidth(), bmp.getHeight(), file.length());
        else nativePhoto(photo, IO_FAILED, why, 0, 0, 0);
        bmp.recycle();
    }
}
