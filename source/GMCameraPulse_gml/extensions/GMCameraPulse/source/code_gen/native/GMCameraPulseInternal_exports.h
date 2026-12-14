// ##### extgen :: Auto-generated file do not edit!! #####

#pragma once
#include "core/GMExtUtils.h"

// Internal function used for fetching dispatched function calls to GML
GMEXPORT double __EXT_NATIVE__GMCameraPulse_invocation_handler(char* __ret_buffer, double __ret_buffer_length);

GMEXPORT char* __EXT_NATIVE__camera_pulse_get_version();
GMEXPORT double __EXT_NATIVE__camera_pulse_is_supported();
GMEXPORT char* __EXT_NATIVE__camera_pulse_last_error();
GMEXPORT double __EXT_NATIVE__camera_pulse_set_callback(char* __arg_buffer, double __arg_buffer_length);
GMEXPORT double __EXT_NATIVE__camera_pulse_clear_callback();
GMEXPORT double __EXT_NATIVE__camera_pulse_start(double camera);
GMEXPORT double __EXT_NATIVE__camera_pulse_stop();
GMEXPORT double __EXT_NATIVE__camera_pulse_get_state();
GMEXPORT double __EXT_NATIVE__camera_pulse_get_bpm();
GMEXPORT double __EXT_NATIVE__camera_pulse_get_phase();
GMEXPORT double __EXT_NATIVE__camera_pulse_get_wave();
GMEXPORT double __EXT_NATIVE__camera_pulse_get_info(char* __ret_buffer, double __ret_buffer_length);
GMEXPORT double __EXT_NATIVE__camera_pulse_shutdown();
GMEXPORT double __EXT_NATIVE__camera_pulse_test_camera(double on);
GMEXPORT double __EXT_NATIVE__camera_pulse_test_finger(double kind, double bpm, double noise);
GMEXPORT double __EXT_NATIVE__camera_pulse_test_series(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length);

