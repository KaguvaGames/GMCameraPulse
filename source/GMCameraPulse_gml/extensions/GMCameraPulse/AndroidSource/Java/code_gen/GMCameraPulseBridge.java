package com.gamemaker.ExtensionCore.ExtBridge;
import java.lang.String;
import java.nio.ByteBuffer;
import ${YYAndroidPackageName}.GMExtUtils;

public final class GMCameraPulseBridge {
    static {
        // this is the extension lib name
        System.loadLibrary("GMCameraPulse");
        nativeRegister();
    }
    // this registers the native functions on the C++ layer
    private static native void nativeRegister();

    public static String __EXT_JAVA__GetExtensionOption(String extName, String optName)
    {
        return GMExtUtils.GetExtensionOption(extName, optName);
    }

    public static native double __EXT_JNI__GMCameraPulse_invocation_handler(ByteBuffer __ret_buffer, double __ret_buffer_length);
    public static native String __EXT_JNI__camera_pulse_get_version();
    public static native double __EXT_JNI__camera_pulse_is_supported();
    public static native String __EXT_JNI__camera_pulse_last_error();
    public static native double __EXT_JNI__camera_pulse_set_callback(ByteBuffer __arg_buffer, double __arg_buffer_length);
    public static native double __EXT_JNI__camera_pulse_clear_callback();
    public static native double __EXT_JNI__camera_pulse_start(double camera);
    public static native double __EXT_JNI__camera_pulse_stop();
    public static native double __EXT_JNI__camera_pulse_get_state();
    public static native double __EXT_JNI__camera_pulse_get_bpm();
    public static native double __EXT_JNI__camera_pulse_get_phase();
    public static native double __EXT_JNI__camera_pulse_get_wave();
    public static native double __EXT_JNI__camera_pulse_get_info(ByteBuffer __ret_buffer, double __ret_buffer_length);
    public static native double __EXT_JNI__camera_pulse_shutdown();
    public static native double __EXT_JNI__camera_pulse_test_camera(double on);
    public static native double __EXT_JNI__camera_pulse_test_finger(double kind, double bpm, double noise);
    public static native double __EXT_JNI__camera_pulse_test_series(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length);
}