package ${YYAndroidPackageName};
import static com.gamemaker.ExtensionCore.ExtBridge.GMCameraPulseBridge.*;
import java.lang.String;
import java.nio.ByteBuffer;

public class GMCameraPulseInternal extends RunnerSocial {
    public double __EXT_NATIVE__GMCameraPulse_invocation_handler(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__GMCameraPulse_invocation_handler(__ret_buffer, __ret_buffer_length);
    }
    public String __EXT_NATIVE__camera_pulse_get_version()
    {
        return __EXT_JNI__camera_pulse_get_version();
    }
    public double __EXT_NATIVE__camera_pulse_is_supported()
    {
        return __EXT_JNI__camera_pulse_is_supported();
    }
    public String __EXT_NATIVE__camera_pulse_last_error()
    {
        return __EXT_JNI__camera_pulse_last_error();
    }
    public double __EXT_NATIVE__camera_pulse_set_callback(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__camera_pulse_set_callback(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__camera_pulse_clear_callback()
    {
        return __EXT_JNI__camera_pulse_clear_callback();
    }
    public double __EXT_NATIVE__camera_pulse_start(double camera)
    {
        return __EXT_JNI__camera_pulse_start(camera);
    }
    public double __EXT_NATIVE__camera_pulse_stop()
    {
        return __EXT_JNI__camera_pulse_stop();
    }
    public double __EXT_NATIVE__camera_pulse_get_state()
    {
        return __EXT_JNI__camera_pulse_get_state();
    }
    public double __EXT_NATIVE__camera_pulse_get_bpm()
    {
        return __EXT_JNI__camera_pulse_get_bpm();
    }
    public double __EXT_NATIVE__camera_pulse_get_phase()
    {
        return __EXT_JNI__camera_pulse_get_phase();
    }
    public double __EXT_NATIVE__camera_pulse_get_wave()
    {
        return __EXT_JNI__camera_pulse_get_wave();
    }
    public double __EXT_NATIVE__camera_pulse_get_info(ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__camera_pulse_get_info(__ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__camera_pulse_shutdown()
    {
        return __EXT_JNI__camera_pulse_shutdown();
    }
    public double __EXT_NATIVE__camera_pulse_test_camera(double on)
    {
        return __EXT_JNI__camera_pulse_test_camera(on);
    }
    public double __EXT_NATIVE__camera_pulse_test_finger(double kind, double bpm, double noise)
    {
        return __EXT_JNI__camera_pulse_test_finger(kind, bpm, noise);
    }
    public double __EXT_NATIVE__camera_pulse_test_series(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__camera_pulse_test_series(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
    }
}