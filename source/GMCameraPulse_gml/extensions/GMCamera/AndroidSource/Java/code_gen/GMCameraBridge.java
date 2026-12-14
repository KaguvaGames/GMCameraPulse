package com.gamemaker.ExtensionCore.ExtBridge;
import java.lang.String;
import java.nio.ByteBuffer;
import ${YYAndroidPackageName}.GMExtUtils;

public final class GMCameraBridge {
    static {
        // this is the extension lib name
        System.loadLibrary("GMCamera");
        nativeRegister();
    }
    // this registers the native functions on the C++ layer
    private static native void nativeRegister();

    public static String __EXT_JAVA__GetExtensionOption(String extName, String optName)
    {
        return GMExtUtils.GetExtensionOption(extName, optName);
    }

    public static native double __EXT_JNI__GMCamera_invocation_handler(ByteBuffer __ret_buffer, double __ret_buffer_length);
    public static native double __EXT_JNI__GMCamera_queue_buffer(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native String __EXT_JNI__device_camera_get_version();
    public static native String __EXT_JNI__device_camera_last_error();
    public static native double __EXT_JNI__device_camera_is_supported();
    public static native double __EXT_JNI__device_camera_shutdown();
    public static native double __EXT_JNI__device_camera_get_open_count();
    public static native double __EXT_JNI__device_camera_set_test_devices(double count);
    public static native double __EXT_JNI__device_camera_test_set_plugged(double index, double plugged);
    public static native double __EXT_JNI__device_camera_get_permission();
    public static native double __EXT_JNI__device_camera_request_permission(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__device_camera_get_devices(ByteBuffer __ret_buffer, double __ret_buffer_length);
    public static native double __EXT_JNI__device_camera_watch(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__device_camera_unwatch();
    public static native double __EXT_JNI__device_camera_open(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__device_camera_close(double camera);
    public static native double __EXT_JNI__device_camera_get_state(double camera);
    public static native double __EXT_JNI__device_camera_get_device(double camera, ByteBuffer __ret_buffer, double __ret_buffer_length);
    public static native double __EXT_JNI__device_camera_set_paused(double camera, double paused);
    public static native double __EXT_JNI__device_camera_get_stats(double camera, ByteBuffer __ret_buffer, double __ret_buffer_length);
    public static native double __EXT_JNI__device_camera_get_frame_id(double camera);
    public static native double __EXT_JNI__device_camera_get_width(double camera);
    public static native double __EXT_JNI__device_camera_get_height(double camera);
    public static native double __EXT_JNI__device_camera_set_mirror(double camera, double mode);
    public static native double __EXT_JNI__device_camera_is_mirrored(double camera);
    public static native double __EXT_JNI__device_camera_set_rotation(double camera, double degrees);
    public static native double __EXT_JNI__device_camera_read_rgba(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI____device_camera_fetch(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI____device_camera_web(double camera, double what);
    public static native double __EXT_JNI__device_camera_get_controls(double camera, ByteBuffer __ret_buffer, double __ret_buffer_length);
    public static native double __EXT_JNI__device_camera_set_torch(double camera, double on);
    public static native double __EXT_JNI__device_camera_set_zoom(double camera, double zoom);
    public static native double __EXT_JNI__device_camera_set_exposure(double camera, double ev);
    public static native double __EXT_JNI__device_camera_set_focus_point(double camera, double x, double y);
    public static native double __EXT_JNI__device_camera_set_focus_mode(double camera, double mode);
    public static native double __EXT_JNI____device_camera_take_photo(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI____device_camera_photo_read(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__device_camera_scan_start(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__device_camera_scan_stop(double camera);
    public static native double __EXT_JNI__device_camera_scan_buffer(ByteBuffer __arg_buffer, double __arg_buffer_length);
}