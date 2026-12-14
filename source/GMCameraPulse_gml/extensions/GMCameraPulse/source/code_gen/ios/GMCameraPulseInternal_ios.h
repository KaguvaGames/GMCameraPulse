// ##### extgen :: Auto-generated file do not edit!! #####

#import <Foundation/Foundation.h>

@interface GMCameraPulseInternal : NSObject
- (char*)__EXT_NATIVE__camera_pulse_get_version;
- (double)__EXT_NATIVE__camera_pulse_is_supported;
- (char*)__EXT_NATIVE__camera_pulse_last_error;
- (double)__EXT_NATIVE__camera_pulse_set_callback:(char*)__arg_buffer arg1:(double)__arg_buffer_length;
- (double)__EXT_NATIVE__camera_pulse_clear_callback;
- (double)__EXT_NATIVE__camera_pulse_start:(double)camera;
- (double)__EXT_NATIVE__camera_pulse_stop;
- (double)__EXT_NATIVE__camera_pulse_get_state;
- (double)__EXT_NATIVE__camera_pulse_get_bpm;
- (double)__EXT_NATIVE__camera_pulse_get_phase;
- (double)__EXT_NATIVE__camera_pulse_get_wave;
- (double)__EXT_NATIVE__camera_pulse_get_info:(char*)__ret_buffer arg1:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__camera_pulse_shutdown;
- (double)__EXT_NATIVE__camera_pulse_test_camera:(double)on;
- (double)__EXT_NATIVE__camera_pulse_test_finger:(double)kind arg1:(double)bpm arg2:(double)noise;
- (double)__EXT_NATIVE__camera_pulse_test_series:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length;
- (double)__EXT_NATIVE__GMCameraPulse_invocation_handler:(char*)__ret_buffer arg1:(double)__ret_buffer_length;
@end

