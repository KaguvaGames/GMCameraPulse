/**
 * @function_partial camera_pulse_get_version
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial camera_pulse_is_supported
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial camera_pulse_last_error
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial camera_pulse_set_callback
 * @param {Function} callback
 * @function_end
 */

/**
 * @function_partial camera_pulse_clear_callback
 * @function_end
 */

/**
 * @function_partial camera_pulse_start
 * @param {Real} camera
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial camera_pulse_stop
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial camera_pulse_get_state
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial camera_pulse_get_bpm
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial camera_pulse_get_phase
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial camera_pulse_get_wave
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial camera_pulse_get_info
 * @returns {Struct.CameraPulseInfo}
 * @function_end
 */

/**
 * @function_partial camera_pulse_shutdown
 * @function_end
 */

/**
 * @function_partial camera_pulse_test_camera
 * @param {Bool} on
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial camera_pulse_test_finger
 * @param {Real} kind
 * @param {Real} bpm
 * @param {Real} noise
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial camera_pulse_test_series
 * @param {Real} kind
 * @param {Real} bpm
 * @param {Real} noise
 * @param {Real} seconds
 * @param {Real} fps
 * @param {Real} seed
 * @returns {Struct.CameraPulseTestResult}
 * @function_end
 */

/**
 * @struct_partial CameraPulseEvent
 * @member {Enum.CameraPulseEventType} type
 * @member {Enum.CameraPulseState} state
 * @member {Real} bpm
 * @member {Real} interval_ms
 * @member {Real} age_ms
 * @member {String} message
 * @struct_end
 */

/**
 * @struct_partial CameraPulseInfo
 * @member {Enum.CameraPulseState} state
 * @member {Real} camera
 * @member {Real} bpm
 * @member {Real} quality
 * @member {Real} state_seconds
 * @member {Real} beats
 * @member {Real} pictures
 * @member {Real} fps
 * @member {Real} red
 * @member {Real} green
 * @member {Real} blue
 * @struct_end
 */

/**
 * @struct_partial CameraPulseTestResult
 * @member {Enum.CameraPulseState} state
 * @member {Real} bpm
 * @member {Real} quality
 * @member {Real} beats
 * @member {Real} real_beats
 * @member {Real} matched
 * @member {Real} worst_bpm_error
 * @member {Real} first_beat
 * @member {Real} beating_share
 * @struct_end
 */

/**
 * @enum_partial CameraPulseError
 * @member Ok
 * @member NotSupported
 * @member InvalidArgument
 * @member NoCamera
 * @member Failed
 * @enum_end
 */

/**
 * @enum_partial CameraPulseState
 * @member Off
 * @member NoFinger
 * @member HoldStill
 * @member Searching
 * @member Beating
 * @enum_end
 */

/**
 * @enum_partial CameraPulseEventType
 * @member StateChanged
 * @member Beat
 * @member Ended
 * @enum_end
 */

/**
 * @enum_partial CameraPulseTestKind
 * @member Room
 * @member Finger
 * @member RedThing
 * @member Moving
 * @enum_end
 */

