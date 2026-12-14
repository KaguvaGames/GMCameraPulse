package ${YYAndroidPackageName};
import static com.gamemaker.ExtensionCore.ExtBridge.GMCameraBridge.*;
import java.lang.String;
import java.nio.ByteBuffer;

public class GMCameraInternal extends RunnerSocial {
    public double __EXT_NATIVE__GMCamera_invocation_handler(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__GMCamera_invocation_handler(__ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__GMCamera_queue_buffer(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__GMCamera_queue_buffer(__arg_buffer, __arg_buffer_length);
    }
    public String __EXT_NATIVE__device_camera_get_version()
    {
        return __EXT_JNI__device_camera_get_version();
    }
    public String __EXT_NATIVE__device_camera_last_error()
    {
        return __EXT_JNI__device_camera_last_error();
    }
    public double __EXT_NATIVE__device_camera_is_supported()
    {
        return __EXT_JNI__device_camera_is_supported();
    }
    public double __EXT_NATIVE__device_camera_shutdown()
    {
        return __EXT_JNI__device_camera_shutdown();
    }
    public double __EXT_NATIVE__device_camera_get_open_count()
    {
        return __EXT_JNI__device_camera_get_open_count();
    }
    public double __EXT_NATIVE__device_camera_set_test_devices(double count)
    {
        return __EXT_JNI__device_camera_set_test_devices(count);
    }
    public double __EXT_NATIVE__device_camera_test_set_plugged(double index, double plugged)
    {
        return __EXT_JNI__device_camera_test_set_plugged(index, plugged);
    }
    public double __EXT_NATIVE__device_camera_get_permission()
    {
        return __EXT_JNI__device_camera_get_permission();
    }
    public double __EXT_NATIVE__device_camera_request_permission(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__device_camera_request_permission(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__device_camera_get_devices(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__device_camera_get_devices(__ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__device_camera_watch(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__device_camera_watch(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__device_camera_unwatch()
    {
        return __EXT_JNI__device_camera_unwatch();
    }
    public double __EXT_NATIVE__device_camera_open(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__device_camera_open(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__device_camera_close(double camera)
    {
        return __EXT_JNI__device_camera_close(camera);
    }
    public double __EXT_NATIVE__device_camera_get_state(double camera)
    {
        return __EXT_JNI__device_camera_get_state(camera);
    }
    public double __EXT_NATIVE__device_camera_get_device(double camera, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__device_camera_get_device(camera, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__device_camera_set_paused(double camera, double paused)
    {
        return __EXT_JNI__device_camera_set_paused(camera, paused);
    }
    public double __EXT_NATIVE__device_camera_get_stats(double camera, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__device_camera_get_stats(camera, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__device_camera_get_frame_id(double camera)
    {
        return __EXT_JNI__device_camera_get_frame_id(camera);
    }
    public double __EXT_NATIVE__device_camera_get_width(double camera)
    {
        return __EXT_JNI__device_camera_get_width(camera);
    }
    public double __EXT_NATIVE__device_camera_get_height(double camera)
    {
        return __EXT_JNI__device_camera_get_height(camera);
    }
    public double __EXT_NATIVE__device_camera_set_mirror(double camera, double mode)
    {
        return __EXT_JNI__device_camera_set_mirror(camera, mode);
    }
    public double __EXT_NATIVE__device_camera_is_mirrored(double camera)
    {
        return __EXT_JNI__device_camera_is_mirrored(camera);
    }
    public double __EXT_NATIVE__device_camera_set_rotation(double camera, double degrees)
    {
        return __EXT_JNI__device_camera_set_rotation(camera, degrees);
    }
    public double __EXT_NATIVE__device_camera_read_rgba(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__device_camera_read_rgba(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE____device_camera_fetch(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI____device_camera_fetch(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE____device_camera_web(double camera, double what)
    {
        return __EXT_JNI____device_camera_web(camera, what);
    }
    public double __EXT_NATIVE__device_camera_get_controls(double camera, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__device_camera_get_controls(camera, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__device_camera_set_torch(double camera, double on)
    {
        return __EXT_JNI__device_camera_set_torch(camera, on);
    }
    public double __EXT_NATIVE__device_camera_set_zoom(double camera, double zoom)
    {
        return __EXT_JNI__device_camera_set_zoom(camera, zoom);
    }
    public double __EXT_NATIVE__device_camera_set_exposure(double camera, double ev)
    {
        return __EXT_JNI__device_camera_set_exposure(camera, ev);
    }
    public double __EXT_NATIVE__device_camera_set_focus_point(double camera, double x, double y)
    {
        return __EXT_JNI__device_camera_set_focus_point(camera, x, y);
    }
    public double __EXT_NATIVE__device_camera_set_focus_mode(double camera, double mode)
    {
        return __EXT_JNI__device_camera_set_focus_mode(camera, mode);
    }
    public double __EXT_NATIVE____device_camera_take_photo(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI____device_camera_take_photo(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE____device_camera_photo_read(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI____device_camera_photo_read(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__device_camera_scan_start(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__device_camera_scan_start(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__device_camera_scan_stop(double camera)
    {
        return __EXT_JNI__device_camera_scan_stop(camera);
    }
    public double __EXT_NATIVE__device_camera_scan_buffer(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__device_camera_scan_buffer(__arg_buffer, __arg_buffer_length);
    }
}