// ##### extgen :: Auto-generated file do not edit!! #####

// #####################################################################
// # Macros
// #####################################################################

// #####################################################################
// # Enums
// #####################################################################

enum CameraPulseError
{
    Ok = 0,
    NotSupported = -1,
    InvalidArgument = -2,
    NoCamera = -3,
    Failed = -4
}

enum CameraPulseState
{
    Off = 0,
    NoFinger = 1,
    HoldStill = 2,
    Searching = 3,
    Beating = 4
}

enum CameraPulseEventType
{
    StateChanged = 0,
    Beat = 1,
    Ended = 2
}

enum CameraPulseTestKind
{
    Room = 0,
    Finger = 1,
    RedThing = 2,
    Moving = 3
}

// #####################################################################
// # Constructors
// #####################################################################

/**
 * @returns {Struct.CameraPulseEvent}
 */
function CameraPulseEvent() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 1430655885;

    self.type = undefined;
    self.state = undefined;
    self.bpm = undefined;
    self.interval_ms = undefined;
    self.age_ms = undefined;
    self.message = undefined;

}

/**
 * @returns {Struct.CameraPulseInfo}
 */
function CameraPulseInfo() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3087592123;

    self.state = undefined;
    self.camera = undefined;
    self.bpm = undefined;
    self.quality = undefined;
    self.state_seconds = undefined;
    self.beats = undefined;
    self.pictures = undefined;
    self.fps = undefined;
    self.red = undefined;
    self.green = undefined;
    self.blue = undefined;

}

/**
 * @returns {Struct.CameraPulseTestResult}
 */
function CameraPulseTestResult() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 962983058;

    self.state = undefined;
    self.bpm = undefined;
    self.quality = undefined;
    self.beats = undefined;
    self.real_beats = undefined;
    self.matched = undefined;
    self.worst_bpm_error = undefined;
    self.first_beat = undefined;
    self.beating_share = undefined;

}

// #####################################################################
// # Codecs
// #####################################################################

/**
 * @func __CameraPulseEvent_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.CameraPulseEvent} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __CameraPulseEvent_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: type, type: enum CameraPulseEventType

        if (!is_numeric(self.type)) show_error($"{_where} :: self.type expected number", true);
        buffer_write(_buffer, buffer_s32, self.type);

        // field: state, type: enum CameraPulseState

        if (!is_numeric(self.state)) show_error($"{_where} :: self.state expected number", true);
        buffer_write(_buffer, buffer_s32, self.state);

        // field: bpm, type: Float64
        if (!is_numeric(self.bpm)) show_error($"{_where} :: self.bpm expected number", true);
        buffer_write(_buffer, buffer_f64, self.bpm);

        // field: interval_ms, type: Float64
        if (!is_numeric(self.interval_ms)) show_error($"{_where} :: self.interval_ms expected number", true);
        buffer_write(_buffer, buffer_f64, self.interval_ms);

        // field: age_ms, type: Float64
        if (!is_numeric(self.age_ms)) show_error($"{_where} :: self.age_ms expected number", true);
        buffer_write(_buffer, buffer_f64, self.age_ms);

        // field: message, type: String
        if (!is_string(self.message)) show_error($"{_where} :: self.message expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.message));
        buffer_write(_buffer, buffer_string, self.message);

    }
}

/**
 * @func __CameraPulseEvent_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.CameraPulseEvent}
 * @ignore
 */
function __CameraPulseEvent_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new CameraPulseEvent();
    with (_inst)
    {
        // field: type, type: enum CameraPulseEventType
        self.type = buffer_read(_buffer, buffer_s32);

        // field: state, type: enum CameraPulseState
        self.state = buffer_read(_buffer, buffer_s32);

        // field: bpm, type: Float64
        self.bpm = buffer_read(_buffer, buffer_f64);

        // field: interval_ms, type: Float64
        self.interval_ms = buffer_read(_buffer, buffer_f64);

        // field: age_ms, type: Float64
        self.age_ms = buffer_read(_buffer, buffer_f64);

        // field: message, type: String
        buffer_read(_buffer, buffer_u32);
        self.message = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

/**
 * @func __CameraPulseInfo_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.CameraPulseInfo} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __CameraPulseInfo_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: state, type: enum CameraPulseState

        if (!is_numeric(self.state)) show_error($"{_where} :: self.state expected number", true);
        buffer_write(_buffer, buffer_s32, self.state);

        // field: camera, type: Int32
        if (!is_numeric(self.camera)) show_error($"{_where} :: self.camera expected number", true);
        buffer_write(_buffer, buffer_s32, self.camera);

        // field: bpm, type: Float64
        if (!is_numeric(self.bpm)) show_error($"{_where} :: self.bpm expected number", true);
        buffer_write(_buffer, buffer_f64, self.bpm);

        // field: quality, type: Float64
        if (!is_numeric(self.quality)) show_error($"{_where} :: self.quality expected number", true);
        buffer_write(_buffer, buffer_f64, self.quality);

        // field: state_seconds, type: Float64
        if (!is_numeric(self.state_seconds)) show_error($"{_where} :: self.state_seconds expected number", true);
        buffer_write(_buffer, buffer_f64, self.state_seconds);

        // field: beats, type: Int32
        if (!is_numeric(self.beats)) show_error($"{_where} :: self.beats expected number", true);
        buffer_write(_buffer, buffer_s32, self.beats);

        // field: pictures, type: Int32
        if (!is_numeric(self.pictures)) show_error($"{_where} :: self.pictures expected number", true);
        buffer_write(_buffer, buffer_s32, self.pictures);

        // field: fps, type: Float64
        if (!is_numeric(self.fps)) show_error($"{_where} :: self.fps expected number", true);
        buffer_write(_buffer, buffer_f64, self.fps);

        // field: red, type: Float64
        if (!is_numeric(self.red)) show_error($"{_where} :: self.red expected number", true);
        buffer_write(_buffer, buffer_f64, self.red);

        // field: green, type: Float64
        if (!is_numeric(self.green)) show_error($"{_where} :: self.green expected number", true);
        buffer_write(_buffer, buffer_f64, self.green);

        // field: blue, type: Float64
        if (!is_numeric(self.blue)) show_error($"{_where} :: self.blue expected number", true);
        buffer_write(_buffer, buffer_f64, self.blue);

    }
}

/**
 * @func __CameraPulseInfo_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.CameraPulseInfo}
 * @ignore
 */
function __CameraPulseInfo_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new CameraPulseInfo();
    with (_inst)
    {
        // field: state, type: enum CameraPulseState
        self.state = buffer_read(_buffer, buffer_s32);

        // field: camera, type: Int32
        self.camera = buffer_read(_buffer, buffer_s32);

        // field: bpm, type: Float64
        self.bpm = buffer_read(_buffer, buffer_f64);

        // field: quality, type: Float64
        self.quality = buffer_read(_buffer, buffer_f64);

        // field: state_seconds, type: Float64
        self.state_seconds = buffer_read(_buffer, buffer_f64);

        // field: beats, type: Int32
        self.beats = buffer_read(_buffer, buffer_s32);

        // field: pictures, type: Int32
        self.pictures = buffer_read(_buffer, buffer_s32);

        // field: fps, type: Float64
        self.fps = buffer_read(_buffer, buffer_f64);

        // field: red, type: Float64
        self.red = buffer_read(_buffer, buffer_f64);

        // field: green, type: Float64
        self.green = buffer_read(_buffer, buffer_f64);

        // field: blue, type: Float64
        self.blue = buffer_read(_buffer, buffer_f64);

    }

    return _inst;
}

/**
 * @func __CameraPulseTestResult_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.CameraPulseTestResult} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __CameraPulseTestResult_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: state, type: enum CameraPulseState

        if (!is_numeric(self.state)) show_error($"{_where} :: self.state expected number", true);
        buffer_write(_buffer, buffer_s32, self.state);

        // field: bpm, type: Float64
        if (!is_numeric(self.bpm)) show_error($"{_where} :: self.bpm expected number", true);
        buffer_write(_buffer, buffer_f64, self.bpm);

        // field: quality, type: Float64
        if (!is_numeric(self.quality)) show_error($"{_where} :: self.quality expected number", true);
        buffer_write(_buffer, buffer_f64, self.quality);

        // field: beats, type: Int32
        if (!is_numeric(self.beats)) show_error($"{_where} :: self.beats expected number", true);
        buffer_write(_buffer, buffer_s32, self.beats);

        // field: real_beats, type: Int32
        if (!is_numeric(self.real_beats)) show_error($"{_where} :: self.real_beats expected number", true);
        buffer_write(_buffer, buffer_s32, self.real_beats);

        // field: matched, type: Int32
        if (!is_numeric(self.matched)) show_error($"{_where} :: self.matched expected number", true);
        buffer_write(_buffer, buffer_s32, self.matched);

        // field: worst_bpm_error, type: Float64
        if (!is_numeric(self.worst_bpm_error)) show_error($"{_where} :: self.worst_bpm_error expected number", true);
        buffer_write(_buffer, buffer_f64, self.worst_bpm_error);

        // field: first_beat, type: Float64
        if (!is_numeric(self.first_beat)) show_error($"{_where} :: self.first_beat expected number", true);
        buffer_write(_buffer, buffer_f64, self.first_beat);

        // field: beating_share, type: Float64
        if (!is_numeric(self.beating_share)) show_error($"{_where} :: self.beating_share expected number", true);
        buffer_write(_buffer, buffer_f64, self.beating_share);

    }
}

/**
 * @func __CameraPulseTestResult_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.CameraPulseTestResult}
 * @ignore
 */
function __CameraPulseTestResult_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new CameraPulseTestResult();
    with (_inst)
    {
        // field: state, type: enum CameraPulseState
        self.state = buffer_read(_buffer, buffer_s32);

        // field: bpm, type: Float64
        self.bpm = buffer_read(_buffer, buffer_f64);

        // field: quality, type: Float64
        self.quality = buffer_read(_buffer, buffer_f64);

        // field: beats, type: Int32
        self.beats = buffer_read(_buffer, buffer_s32);

        // field: real_beats, type: Int32
        self.real_beats = buffer_read(_buffer, buffer_s32);

        // field: matched, type: Int32
        self.matched = buffer_read(_buffer, buffer_s32);

        // field: worst_bpm_error, type: Float64
        self.worst_bpm_error = buffer_read(_buffer, buffer_f64);

        // field: first_beat, type: Float64
        self.first_beat = buffer_read(_buffer, buffer_f64);

        // field: beating_share, type: Float64
        self.beating_share = buffer_read(_buffer, buffer_f64);

    }

    return _inst;
}

// #####################################################################
// # Functions
// #####################################################################

// Skipping function camera_pulse_get_version (no wrapper is required)


// Skipping function camera_pulse_is_supported (no wrapper is required)


// Skipping function camera_pulse_last_error (no wrapper is required)


/**
 * @param {Function} _callback
 */
function camera_pulse_set_callback(_callback)
{
    var __available__ = __GMCameraPulse_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMCameraPulse_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __camera_pulse_set_callback(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function camera_pulse_clear_callback (no wrapper is required)


// Skipping function camera_pulse_start (no wrapper is required)


// Skipping function camera_pulse_stop (no wrapper is required)


// Skipping function camera_pulse_get_state (no wrapper is required)


// Skipping function camera_pulse_get_bpm (no wrapper is required)


// Skipping function camera_pulse_get_phase (no wrapper is required)


// Skipping function camera_pulse_get_wave (no wrapper is required)


/**
 * @returns {Struct.CameraPulseInfo}
 */
function camera_pulse_get_info()
{
    var __available__ = __GMCameraPulse_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __camera_pulse_get_info(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __CameraPulseInfo_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

// Skipping function camera_pulse_shutdown (no wrapper is required)


// Skipping function camera_pulse_test_camera (no wrapper is required)


// Skipping function camera_pulse_test_finger (no wrapper is required)


/**
 * @param {Real} _kind
 * @param {Real} _bpm
 * @param {Real} _noise
 * @param {Real} _seconds
 * @param {Real} _fps
 * @param {Real} _seed
 * @returns {Struct.CameraPulseTestResult}
 */
function camera_pulse_test_series(_kind, _bpm, _noise, _seconds, _fps, _seed)
{
    var __available__ = __GMCameraPulse_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _kind, type: Int32
    if (!is_numeric(_kind)) show_error($"{_GMFUNCTION_} :: _kind expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _kind);

    // param: _bpm, type: Float64
    if (!is_numeric(_bpm)) show_error($"{_GMFUNCTION_} :: _bpm expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _bpm);

    // param: _noise, type: Float64
    if (!is_numeric(_noise)) show_error($"{_GMFUNCTION_} :: _noise expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _noise);

    // param: _seconds, type: Float64
    if (!is_numeric(_seconds)) show_error($"{_GMFUNCTION_} :: _seconds expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _seconds);

    // param: _fps, type: Float64
    if (!is_numeric(_fps)) show_error($"{_GMFUNCTION_} :: _fps expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _fps);

    // param: _seed, type: Int32
    if (!is_numeric(_seed)) show_error($"{_GMFUNCTION_} :: _seed expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _seed);

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __camera_pulse_test_series(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__), buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    __result__ = __CameraPulseTestResult_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    return __result__;
}

/// @ignore
function __GMCameraPulse_get_decoders()
{
    static __decoders__ = [
        __CameraPulseEvent_decode,
        __CameraPulseInfo_decode,
        __CameraPulseTestResult_decode
    ];
    return __decoders__;
}
/// @ignore
function __GMCameraPulse_get_dispatcher()
{
    static __dispatcher__ = new __GMNativeFunctionDispatcher(function(_buffer, _size) {
        // tools/patch_callbacks_web.py
        var _n = __GMCameraPulse_invocation_handler(_buffer, _size);
        if (_n > 0 && os_browser != browser_not_a_browser)
        {
            var _b = __ext_core_get_async_buffer(); // writes "undefined" over the first byte
            buffer_set_used_size(_b, _n);
            buffer_poke(_b, 0, buffer_u8, EXT_CORE_GM_TYPE_ARRAY);
        }
        return _n;
    }, __GMCameraPulse_get_decoders());
    return __dispatcher__;
}
/// @ignore
function __GMCameraPulse_is_available()
{
    static __available__ = extension_exists("GMCameraPulse");
    return __available__;
}
// #####################################################################
// # Exports
// #####################################################################

#export CameraPulseError, CameraPulseState, CameraPulseEventType, CameraPulseTestKind, CameraPulseEvent, CameraPulseInfo, CameraPulseTestResult, camera_pulse_set_callback, camera_pulse_get_info, camera_pulse_test_series
