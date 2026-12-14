// ##### extgen :: Auto-generated file do not edit!! #####

// #####################################################################
// # Macros
// #####################################################################

// #####################################################################
// # Enums
// #####################################################################

enum DeviceCameraError
{
    Ok = 0,
    InvalidHandle = -1,
    InvalidArgument = -2,
    NotFound = -3,
    PermissionDenied = -4,
    InUse = -5,
    OpenFailed = -6,
    Disconnected = -7,
    Unsupported = -8,
    Busy = -9,
    NotReady = -10,
    IoFailed = -11,
    Cancelled = -12,
    Failed = -13
}

enum DeviceCameraPermission
{
    NotDetermined = 0,
    Denied = 1,
    Restricted = 2,
    Granted = 3
}

enum DeviceCameraFacing
{
    Unknown = 0,
    Front = 1,
    Back = 2,
    External = 3
}

enum DeviceCameraState
{
    Closed = 0,
    Opening = 1,
    Running = 2,
    Paused = 3,
    Interrupted = 4,
    Failed = 5
}

enum DeviceCameraEventType
{
    Opened = 0,
    Failed = 1,
    Disconnected = 2,
    Interrupted = 3,
    Resumed = 4,
    DeviceAdded = 5,
    DeviceRemoved = 6
}

enum DeviceCameraMirror
{
    Auto = 0,
    Off = 1,
    On = 2
}

enum DeviceCameraFocusMode
{
    Continuous = 0,
    Locked = 1
}

enum DeviceCameraFlash
{
    Off = 0,
    Auto = 1,
    On = 2
}

enum DeviceCameraCode
{
    Any = 0,
    QR = 1,
    MicroQR = 2,
    DataMatrix = 4,
    Aztec = 8,
    PDF417 = 16,
    EAN13 = 32,
    EAN8 = 64,
    UPCA = 128,
    UPCE = 256,
    Code128 = 512,
    Code39 = 1024,
    Code93 = 2048,
    Codabar = 4096,
    ITF = 8192
}

// #####################################################################
// # Constructors
// #####################################################################

/**
 * @returns {Struct.DeviceCameraFormat}
 */
function DeviceCameraFormat() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2782665383;

    self.width = undefined;
    self.height = undefined;
    self.fps_min = undefined;
    self.fps_max = undefined;
    self.pixel = undefined;

}

/**
 * @returns {Struct.DeviceCameraOptions}
 */
function DeviceCameraOptions() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 876722218;

    self.width = undefined;
    self.height = undefined;
    self.fps = undefined;
    self.facing = undefined;
    self.mirror = undefined;
    self.rgba = undefined;

}

/**
 * @returns {Struct.DeviceCameraControls}
 */
function DeviceCameraControls() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 1513396686;

    self.has_torch = undefined;
    self.torch = undefined;
    self.zoom_min = undefined;
    self.zoom_max = undefined;
    self.zoom = undefined;
    self.exposure_min = undefined;
    self.exposure_max = undefined;
    self.exposure = undefined;
    self.has_focus_point = undefined;
    self.has_focus_lock = undefined;
    self.focus_mode = undefined;
    self.has_flash = undefined;

}

/**
 * @returns {Struct.DeviceCameraStats}
 */
function DeviceCameraStats() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2180699135;

    self.captured = undefined;
    self.delivered = undefined;
    self.skipped = undefined;
    self.fps = undefined;

}

/**
 * @returns {Struct.DeviceCameraPermissionResult}
 */
function DeviceCameraPermissionResult() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 34087650;

    self.success = undefined;
    self.permission = undefined;
    self.error = undefined;
    self.message = undefined;

}

/**
 * @returns {Struct.DeviceCameraPhotoOptions}
 */
function DeviceCameraPhotoOptions() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 1550434742;

    self.quality = undefined;
    self.flash = undefined;
    self.from_video = undefined;
    self.mirrored = undefined;

}

/**
 * @returns {Struct.DeviceCameraPhoto}
 */
function DeviceCameraPhoto() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2434453960;

    self.success = undefined;
    self.error = undefined;
    self.message = undefined;
    self.camera = undefined;
    self.path = undefined;
    self.width = undefined;
    self.height = undefined;
    self.size = undefined;

}

/**
 * @returns {Struct.DeviceCameraScanOptions}
 */
function DeviceCameraScanOptions() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 775860453;

    self.formats = undefined;
    self.interval_ms = undefined;
    self.region_x = undefined;
    self.region_y = undefined;
    self.region_w = undefined;
    self.region_h = undefined;
    self.thorough = undefined;
    self.follow = undefined;

}

/**
 * @returns {Struct.DeviceCameraCodeInfo}
 */
function DeviceCameraCodeInfo() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 145751609;

    self.format = undefined;
    self.text = undefined;
    self.corners = undefined;

}

/**
 * @returns {Struct.DeviceCameraInfo}
 */
function DeviceCameraInfo() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 3921036104;

    self.id = undefined;
    self.name = undefined;
    self.facing = undefined;
    self.formats = undefined;
    self.has_torch = undefined;

}

/**
 * @returns {Struct.DeviceCameraScan}
 */
function DeviceCameraScan() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2575922469;

    self.success = undefined;
    self.error = undefined;
    self.message = undefined;
    self.camera = undefined;
    self.codes = undefined;

}

/**
 * @returns {Struct.DeviceCameraEvent}
 */
function DeviceCameraEvent() constructor
{
    /**
     * Internally generated hash for quick validation
     * @ignore
     */
    static __uid = 2089890124;

    self.type = undefined;
    self.camera = undefined;
    self.error = undefined;
    self.message = undefined;
    self.width = undefined;
    self.height = undefined;
    self.fps = undefined;
    self.device = undefined;

}

// #####################################################################
// # Codecs
// #####################################################################

/**
 * @func __DeviceCameraFormat_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.DeviceCameraFormat} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __DeviceCameraFormat_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: width, type: Int32
        if (!is_numeric(self.width)) show_error($"{_where} :: self.width expected number", true);
        buffer_write(_buffer, buffer_s32, self.width);

        // field: height, type: Int32
        if (!is_numeric(self.height)) show_error($"{_where} :: self.height expected number", true);
        buffer_write(_buffer, buffer_s32, self.height);

        // field: fps_min, type: Float64
        if (!is_numeric(self.fps_min)) show_error($"{_where} :: self.fps_min expected number", true);
        buffer_write(_buffer, buffer_f64, self.fps_min);

        // field: fps_max, type: Float64
        if (!is_numeric(self.fps_max)) show_error($"{_where} :: self.fps_max expected number", true);
        buffer_write(_buffer, buffer_f64, self.fps_max);

        // field: pixel, type: String
        if (!is_string(self.pixel)) show_error($"{_where} :: self.pixel expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.pixel));
        buffer_write(_buffer, buffer_string, self.pixel);

    }
}

/**
 * @func __DeviceCameraFormat_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.DeviceCameraFormat}
 * @ignore
 */
function __DeviceCameraFormat_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new DeviceCameraFormat();
    with (_inst)
    {
        // field: width, type: Int32
        self.width = buffer_read(_buffer, buffer_s32);

        // field: height, type: Int32
        self.height = buffer_read(_buffer, buffer_s32);

        // field: fps_min, type: Float64
        self.fps_min = buffer_read(_buffer, buffer_f64);

        // field: fps_max, type: Float64
        self.fps_max = buffer_read(_buffer, buffer_f64);

        // field: pixel, type: String
        buffer_read(_buffer, buffer_u32);
        self.pixel = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

/**
 * @func __DeviceCameraOptions_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.DeviceCameraOptions} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __DeviceCameraOptions_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: width, type: optional<Int32>
        if (is_undefined(self.width))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.width)) show_error($"{_where} :: self.width expected number", true);
            buffer_write(_buffer, buffer_s32, self.width);
        }

        // field: height, type: optional<Int32>
        if (is_undefined(self.height))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.height)) show_error($"{_where} :: self.height expected number", true);
            buffer_write(_buffer, buffer_s32, self.height);
        }

        // field: fps, type: optional<Float64>
        if (is_undefined(self.fps))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.fps)) show_error($"{_where} :: self.fps expected number", true);
            buffer_write(_buffer, buffer_f64, self.fps);
        }

        // field: facing, type: optional<enum DeviceCameraFacing>
        if (is_undefined(self.facing))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);

            if (!is_numeric(self.facing)) show_error($"{_where} :: self.facing expected number", true);
            buffer_write(_buffer, buffer_s32, self.facing);
        }

        // field: mirror, type: optional<enum DeviceCameraMirror>
        if (is_undefined(self.mirror))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);

            if (!is_numeric(self.mirror)) show_error($"{_where} :: self.mirror expected number", true);
            buffer_write(_buffer, buffer_s32, self.mirror);
        }

        // field: rgba, type: optional<Bool>
        if (is_undefined(self.rgba))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.rgba)) show_error($"{_where} :: self.rgba expected bool", true);
            buffer_write(_buffer, buffer_bool, self.rgba);
        }

    }
}

/**
 * @func __DeviceCameraOptions_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.DeviceCameraOptions}
 * @ignore
 */
function __DeviceCameraOptions_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new DeviceCameraOptions();
    with (_inst)
    {
        // field: width, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.width = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.width = undefined;
        }

        // field: height, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.height = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.height = undefined;
        }

        // field: fps, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.fps = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.fps = undefined;
        }

        // field: facing, type: optional<enum DeviceCameraFacing>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.facing = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.facing = undefined;
        }

        // field: mirror, type: optional<enum DeviceCameraMirror>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.mirror = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.mirror = undefined;
        }

        // field: rgba, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.rgba = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.rgba = undefined;
        }

    }

    return _inst;
}

/**
 * @func __DeviceCameraControls_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.DeviceCameraControls} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __DeviceCameraControls_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: has_torch, type: Bool
        if (!is_bool(self.has_torch)) show_error($"{_where} :: self.has_torch expected bool", true);
        buffer_write(_buffer, buffer_bool, self.has_torch);

        // field: torch, type: Bool
        if (!is_bool(self.torch)) show_error($"{_where} :: self.torch expected bool", true);
        buffer_write(_buffer, buffer_bool, self.torch);

        // field: zoom_min, type: Float64
        if (!is_numeric(self.zoom_min)) show_error($"{_where} :: self.zoom_min expected number", true);
        buffer_write(_buffer, buffer_f64, self.zoom_min);

        // field: zoom_max, type: Float64
        if (!is_numeric(self.zoom_max)) show_error($"{_where} :: self.zoom_max expected number", true);
        buffer_write(_buffer, buffer_f64, self.zoom_max);

        // field: zoom, type: Float64
        if (!is_numeric(self.zoom)) show_error($"{_where} :: self.zoom expected number", true);
        buffer_write(_buffer, buffer_f64, self.zoom);

        // field: exposure_min, type: Float64
        if (!is_numeric(self.exposure_min)) show_error($"{_where} :: self.exposure_min expected number", true);
        buffer_write(_buffer, buffer_f64, self.exposure_min);

        // field: exposure_max, type: Float64
        if (!is_numeric(self.exposure_max)) show_error($"{_where} :: self.exposure_max expected number", true);
        buffer_write(_buffer, buffer_f64, self.exposure_max);

        // field: exposure, type: Float64
        if (!is_numeric(self.exposure)) show_error($"{_where} :: self.exposure expected number", true);
        buffer_write(_buffer, buffer_f64, self.exposure);

        // field: has_focus_point, type: Bool
        if (!is_bool(self.has_focus_point)) show_error($"{_where} :: self.has_focus_point expected bool", true);
        buffer_write(_buffer, buffer_bool, self.has_focus_point);

        // field: has_focus_lock, type: Bool
        if (!is_bool(self.has_focus_lock)) show_error($"{_where} :: self.has_focus_lock expected bool", true);
        buffer_write(_buffer, buffer_bool, self.has_focus_lock);

        // field: focus_mode, type: enum DeviceCameraFocusMode

        if (!is_numeric(self.focus_mode)) show_error($"{_where} :: self.focus_mode expected number", true);
        buffer_write(_buffer, buffer_s32, self.focus_mode);

        // field: has_flash, type: Bool
        if (!is_bool(self.has_flash)) show_error($"{_where} :: self.has_flash expected bool", true);
        buffer_write(_buffer, buffer_bool, self.has_flash);

    }
}

/**
 * @func __DeviceCameraControls_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.DeviceCameraControls}
 * @ignore
 */
function __DeviceCameraControls_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new DeviceCameraControls();
    with (_inst)
    {
        // field: has_torch, type: Bool
        self.has_torch = bool(buffer_read(_buffer, buffer_bool));

        // field: torch, type: Bool
        self.torch = bool(buffer_read(_buffer, buffer_bool));

        // field: zoom_min, type: Float64
        self.zoom_min = buffer_read(_buffer, buffer_f64);

        // field: zoom_max, type: Float64
        self.zoom_max = buffer_read(_buffer, buffer_f64);

        // field: zoom, type: Float64
        self.zoom = buffer_read(_buffer, buffer_f64);

        // field: exposure_min, type: Float64
        self.exposure_min = buffer_read(_buffer, buffer_f64);

        // field: exposure_max, type: Float64
        self.exposure_max = buffer_read(_buffer, buffer_f64);

        // field: exposure, type: Float64
        self.exposure = buffer_read(_buffer, buffer_f64);

        // field: has_focus_point, type: Bool
        self.has_focus_point = bool(buffer_read(_buffer, buffer_bool));

        // field: has_focus_lock, type: Bool
        self.has_focus_lock = bool(buffer_read(_buffer, buffer_bool));

        // field: focus_mode, type: enum DeviceCameraFocusMode
        self.focus_mode = buffer_read(_buffer, buffer_s32);

        // field: has_flash, type: Bool
        self.has_flash = bool(buffer_read(_buffer, buffer_bool));

    }

    return _inst;
}

/**
 * @func __DeviceCameraStats_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.DeviceCameraStats} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __DeviceCameraStats_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: captured, type: Float64
        if (!is_numeric(self.captured)) show_error($"{_where} :: self.captured expected number", true);
        buffer_write(_buffer, buffer_f64, self.captured);

        // field: delivered, type: Float64
        if (!is_numeric(self.delivered)) show_error($"{_where} :: self.delivered expected number", true);
        buffer_write(_buffer, buffer_f64, self.delivered);

        // field: skipped, type: Float64
        if (!is_numeric(self.skipped)) show_error($"{_where} :: self.skipped expected number", true);
        buffer_write(_buffer, buffer_f64, self.skipped);

        // field: fps, type: Float64
        if (!is_numeric(self.fps)) show_error($"{_where} :: self.fps expected number", true);
        buffer_write(_buffer, buffer_f64, self.fps);

    }
}

/**
 * @func __DeviceCameraStats_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.DeviceCameraStats}
 * @ignore
 */
function __DeviceCameraStats_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new DeviceCameraStats();
    with (_inst)
    {
        // field: captured, type: Float64
        self.captured = buffer_read(_buffer, buffer_f64);

        // field: delivered, type: Float64
        self.delivered = buffer_read(_buffer, buffer_f64);

        // field: skipped, type: Float64
        self.skipped = buffer_read(_buffer, buffer_f64);

        // field: fps, type: Float64
        self.fps = buffer_read(_buffer, buffer_f64);

    }

    return _inst;
}

/**
 * @func __DeviceCameraPermissionResult_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.DeviceCameraPermissionResult} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __DeviceCameraPermissionResult_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: success, type: Bool
        if (!is_bool(self.success)) show_error($"{_where} :: self.success expected bool", true);
        buffer_write(_buffer, buffer_bool, self.success);

        // field: permission, type: enum DeviceCameraPermission

        if (!is_numeric(self.permission)) show_error($"{_where} :: self.permission expected number", true);
        buffer_write(_buffer, buffer_s32, self.permission);

        // field: error, type: Int32
        if (!is_numeric(self.error)) show_error($"{_where} :: self.error expected number", true);
        buffer_write(_buffer, buffer_s32, self.error);

        // field: message, type: String
        if (!is_string(self.message)) show_error($"{_where} :: self.message expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.message));
        buffer_write(_buffer, buffer_string, self.message);

    }
}

/**
 * @func __DeviceCameraPermissionResult_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.DeviceCameraPermissionResult}
 * @ignore
 */
function __DeviceCameraPermissionResult_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new DeviceCameraPermissionResult();
    with (_inst)
    {
        // field: success, type: Bool
        self.success = bool(buffer_read(_buffer, buffer_bool));

        // field: permission, type: enum DeviceCameraPermission
        self.permission = buffer_read(_buffer, buffer_s32);

        // field: error, type: Int32
        self.error = buffer_read(_buffer, buffer_s32);

        // field: message, type: String
        buffer_read(_buffer, buffer_u32);
        self.message = buffer_read(_buffer, buffer_string);

    }

    return _inst;
}

/**
 * @func __DeviceCameraPhotoOptions_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.DeviceCameraPhotoOptions} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __DeviceCameraPhotoOptions_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: quality, type: optional<Int32>
        if (is_undefined(self.quality))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.quality)) show_error($"{_where} :: self.quality expected number", true);
            buffer_write(_buffer, buffer_s32, self.quality);
        }

        // field: flash, type: optional<enum DeviceCameraFlash>
        if (is_undefined(self.flash))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);

            if (!is_numeric(self.flash)) show_error($"{_where} :: self.flash expected number", true);
            buffer_write(_buffer, buffer_s32, self.flash);
        }

        // field: from_video, type: optional<Bool>
        if (is_undefined(self.from_video))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.from_video)) show_error($"{_where} :: self.from_video expected bool", true);
            buffer_write(_buffer, buffer_bool, self.from_video);
        }

        // field: mirrored, type: optional<Bool>
        if (is_undefined(self.mirrored))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.mirrored)) show_error($"{_where} :: self.mirrored expected bool", true);
            buffer_write(_buffer, buffer_bool, self.mirrored);
        }

    }
}

/**
 * @func __DeviceCameraPhotoOptions_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.DeviceCameraPhotoOptions}
 * @ignore
 */
function __DeviceCameraPhotoOptions_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new DeviceCameraPhotoOptions();
    with (_inst)
    {
        // field: quality, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.quality = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.quality = undefined;
        }

        // field: flash, type: optional<enum DeviceCameraFlash>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.flash = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.flash = undefined;
        }

        // field: from_video, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.from_video = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.from_video = undefined;
        }

        // field: mirrored, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.mirrored = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.mirrored = undefined;
        }

    }

    return _inst;
}

/**
 * @func __DeviceCameraPhoto_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.DeviceCameraPhoto} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __DeviceCameraPhoto_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: success, type: Bool
        if (!is_bool(self.success)) show_error($"{_where} :: self.success expected bool", true);
        buffer_write(_buffer, buffer_bool, self.success);

        // field: error, type: Int32
        if (!is_numeric(self.error)) show_error($"{_where} :: self.error expected number", true);
        buffer_write(_buffer, buffer_s32, self.error);

        // field: message, type: String
        if (!is_string(self.message)) show_error($"{_where} :: self.message expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.message));
        buffer_write(_buffer, buffer_string, self.message);

        // field: camera, type: Int32
        if (!is_numeric(self.camera)) show_error($"{_where} :: self.camera expected number", true);
        buffer_write(_buffer, buffer_s32, self.camera);

        // field: path, type: String
        if (!is_string(self.path)) show_error($"{_where} :: self.path expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.path));
        buffer_write(_buffer, buffer_string, self.path);

        // field: width, type: Int32
        if (!is_numeric(self.width)) show_error($"{_where} :: self.width expected number", true);
        buffer_write(_buffer, buffer_s32, self.width);

        // field: height, type: Int32
        if (!is_numeric(self.height)) show_error($"{_where} :: self.height expected number", true);
        buffer_write(_buffer, buffer_s32, self.height);

        // field: size, type: Int32
        if (!is_numeric(self.size)) show_error($"{_where} :: self.size expected number", true);
        buffer_write(_buffer, buffer_s32, self.size);

    }
}

/**
 * @func __DeviceCameraPhoto_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.DeviceCameraPhoto}
 * @ignore
 */
function __DeviceCameraPhoto_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new DeviceCameraPhoto();
    with (_inst)
    {
        // field: success, type: Bool
        self.success = bool(buffer_read(_buffer, buffer_bool));

        // field: error, type: Int32
        self.error = buffer_read(_buffer, buffer_s32);

        // field: message, type: String
        buffer_read(_buffer, buffer_u32);
        self.message = buffer_read(_buffer, buffer_string);

        // field: camera, type: Int32
        self.camera = buffer_read(_buffer, buffer_s32);

        // field: path, type: String
        buffer_read(_buffer, buffer_u32);
        self.path = buffer_read(_buffer, buffer_string);

        // field: width, type: Int32
        self.width = buffer_read(_buffer, buffer_s32);

        // field: height, type: Int32
        self.height = buffer_read(_buffer, buffer_s32);

        // field: size, type: Int32
        self.size = buffer_read(_buffer, buffer_s32);

    }

    return _inst;
}

/**
 * @func __DeviceCameraScanOptions_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.DeviceCameraScanOptions} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __DeviceCameraScanOptions_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: formats, type: optional<Int32>
        if (is_undefined(self.formats))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.formats)) show_error($"{_where} :: self.formats expected number", true);
            buffer_write(_buffer, buffer_s32, self.formats);
        }

        // field: interval_ms, type: optional<Int32>
        if (is_undefined(self.interval_ms))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.interval_ms)) show_error($"{_where} :: self.interval_ms expected number", true);
            buffer_write(_buffer, buffer_s32, self.interval_ms);
        }

        // field: region_x, type: optional<Float64>
        if (is_undefined(self.region_x))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.region_x)) show_error($"{_where} :: self.region_x expected number", true);
            buffer_write(_buffer, buffer_f64, self.region_x);
        }

        // field: region_y, type: optional<Float64>
        if (is_undefined(self.region_y))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.region_y)) show_error($"{_where} :: self.region_y expected number", true);
            buffer_write(_buffer, buffer_f64, self.region_y);
        }

        // field: region_w, type: optional<Float64>
        if (is_undefined(self.region_w))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.region_w)) show_error($"{_where} :: self.region_w expected number", true);
            buffer_write(_buffer, buffer_f64, self.region_w);
        }

        // field: region_h, type: optional<Float64>
        if (is_undefined(self.region_h))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_numeric(self.region_h)) show_error($"{_where} :: self.region_h expected number", true);
            buffer_write(_buffer, buffer_f64, self.region_h);
        }

        // field: thorough, type: optional<Bool>
        if (is_undefined(self.thorough))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.thorough)) show_error($"{_where} :: self.thorough expected bool", true);
            buffer_write(_buffer, buffer_bool, self.thorough);
        }

        // field: follow, type: optional<Bool>
        if (is_undefined(self.follow))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (!is_bool(self.follow)) show_error($"{_where} :: self.follow expected bool", true);
            buffer_write(_buffer, buffer_bool, self.follow);
        }

    }
}

/**
 * @func __DeviceCameraScanOptions_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.DeviceCameraScanOptions}
 * @ignore
 */
function __DeviceCameraScanOptions_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new DeviceCameraScanOptions();
    with (_inst)
    {
        // field: formats, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.formats = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.formats = undefined;
        }

        // field: interval_ms, type: optional<Int32>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.interval_ms = buffer_read(_buffer, buffer_s32);
        }
        else
        {
            self.interval_ms = undefined;
        }

        // field: region_x, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.region_x = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.region_x = undefined;
        }

        // field: region_y, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.region_y = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.region_y = undefined;
        }

        // field: region_w, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.region_w = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.region_w = undefined;
        }

        // field: region_h, type: optional<Float64>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.region_h = buffer_read(_buffer, buffer_f64);
        }
        else
        {
            self.region_h = undefined;
        }

        // field: thorough, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.thorough = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.thorough = undefined;
        }

        // field: follow, type: optional<Bool>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.follow = bool(buffer_read(_buffer, buffer_bool));
        }
        else
        {
            self.follow = undefined;
        }

    }

    return _inst;
}

/**
 * @func __DeviceCameraCodeInfo_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.DeviceCameraCodeInfo} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __DeviceCameraCodeInfo_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: format, type: Int32
        if (!is_numeric(self.format)) show_error($"{_where} :: self.format expected number", true);
        buffer_write(_buffer, buffer_s32, self.format);

        // field: text, type: String
        if (!is_string(self.text)) show_error($"{_where} :: self.text expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.text));
        buffer_write(_buffer, buffer_string, self.text);

        // field: corners, type: Float64[]
        if (!is_array(self.corners)) show_error($"{_where} :: self.corners expected array", true);
        var __length__ = array_length(self.corners);
        buffer_write(_buffer, buffer_u32, __length__);
        for (var _i = 0; _i < __length__; ++_i)
        {
            if (!is_numeric(self.corners[_i])) show_error($"{_where} :: self.corners[_i] expected number", true);
            buffer_write(_buffer, buffer_f64, self.corners[_i]);
        }

    }
}

/**
 * @func __DeviceCameraCodeInfo_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.DeviceCameraCodeInfo}
 * @ignore
 */
function __DeviceCameraCodeInfo_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new DeviceCameraCodeInfo();
    with (_inst)
    {
        // field: format, type: Int32
        self.format = buffer_read(_buffer, buffer_s32);

        // field: text, type: String
        buffer_read(_buffer, buffer_u32);
        self.text = buffer_read(_buffer, buffer_string);

        // field: corners, type: Float64[]
        var __length__ = buffer_read(_buffer, buffer_u32);
        self.corners = array_create(__length__);
        for (var _i = 0; _i < __length__; ++_i)
        {
            self.corners[_i] = buffer_read(_buffer, buffer_f64);
        }

    }

    return _inst;
}

/**
 * @func __DeviceCameraInfo_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.DeviceCameraInfo} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __DeviceCameraInfo_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: id, type: String
        if (!is_string(self.id)) show_error($"{_where} :: self.id expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.id));
        buffer_write(_buffer, buffer_string, self.id);

        // field: name, type: String
        if (!is_string(self.name)) show_error($"{_where} :: self.name expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.name));
        buffer_write(_buffer, buffer_string, self.name);

        // field: facing, type: enum DeviceCameraFacing

        if (!is_numeric(self.facing)) show_error($"{_where} :: self.facing expected number", true);
        buffer_write(_buffer, buffer_s32, self.facing);

        // field: formats, type: struct DeviceCameraFormat[]
        if (!is_array(self.formats)) show_error($"{_where} :: self.formats expected array", true);
        var __length__ = array_length(self.formats);
        buffer_write(_buffer, buffer_u32, __length__);
        for (var _i = 0; _i < __length__; ++_i)
        {
            if (self.formats[_i].__uid != 2782665383) show_error($"{_where} :: self.formats[_i] expected DeviceCameraFormat", true);
            __DeviceCameraFormat_encode(self.formats[_i], _buffer, buffer_tell(_buffer), _where);
        }

        // field: has_torch, type: Bool
        if (!is_bool(self.has_torch)) show_error($"{_where} :: self.has_torch expected bool", true);
        buffer_write(_buffer, buffer_bool, self.has_torch);

    }
}

/**
 * @func __DeviceCameraInfo_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.DeviceCameraInfo}
 * @ignore
 */
function __DeviceCameraInfo_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new DeviceCameraInfo();
    with (_inst)
    {
        // field: id, type: String
        buffer_read(_buffer, buffer_u32);
        self.id = buffer_read(_buffer, buffer_string);

        // field: name, type: String
        buffer_read(_buffer, buffer_u32);
        self.name = buffer_read(_buffer, buffer_string);

        // field: facing, type: enum DeviceCameraFacing
        self.facing = buffer_read(_buffer, buffer_s32);

        // field: formats, type: struct DeviceCameraFormat[]
        var __length__ = buffer_read(_buffer, buffer_u32);
        self.formats = array_create(__length__);
        for (var _i = 0; _i < __length__; ++_i)
        {
            self.formats[_i] = __DeviceCameraFormat_decode(_buffer, buffer_tell(_buffer));
        }

        // field: has_torch, type: Bool
        self.has_torch = bool(buffer_read(_buffer, buffer_bool));

    }

    return _inst;
}

/**
 * @func __DeviceCameraScan_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.DeviceCameraScan} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __DeviceCameraScan_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: success, type: Bool
        if (!is_bool(self.success)) show_error($"{_where} :: self.success expected bool", true);
        buffer_write(_buffer, buffer_bool, self.success);

        // field: error, type: Int32
        if (!is_numeric(self.error)) show_error($"{_where} :: self.error expected number", true);
        buffer_write(_buffer, buffer_s32, self.error);

        // field: message, type: String
        if (!is_string(self.message)) show_error($"{_where} :: self.message expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.message));
        buffer_write(_buffer, buffer_string, self.message);

        // field: camera, type: Int32
        if (!is_numeric(self.camera)) show_error($"{_where} :: self.camera expected number", true);
        buffer_write(_buffer, buffer_s32, self.camera);

        // field: codes, type: struct DeviceCameraCodeInfo[]
        if (!is_array(self.codes)) show_error($"{_where} :: self.codes expected array", true);
        var __length__ = array_length(self.codes);
        buffer_write(_buffer, buffer_u32, __length__);
        for (var _i = 0; _i < __length__; ++_i)
        {
            if (self.codes[_i].__uid != 145751609) show_error($"{_where} :: self.codes[_i] expected DeviceCameraCodeInfo", true);
            __DeviceCameraCodeInfo_encode(self.codes[_i], _buffer, buffer_tell(_buffer), _where);
        }

    }
}

/**
 * @func __DeviceCameraScan_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.DeviceCameraScan}
 * @ignore
 */
function __DeviceCameraScan_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new DeviceCameraScan();
    with (_inst)
    {
        // field: success, type: Bool
        self.success = bool(buffer_read(_buffer, buffer_bool));

        // field: error, type: Int32
        self.error = buffer_read(_buffer, buffer_s32);

        // field: message, type: String
        buffer_read(_buffer, buffer_u32);
        self.message = buffer_read(_buffer, buffer_string);

        // field: camera, type: Int32
        self.camera = buffer_read(_buffer, buffer_s32);

        // field: codes, type: struct DeviceCameraCodeInfo[]
        var __length__ = buffer_read(_buffer, buffer_u32);
        self.codes = array_create(__length__);
        for (var _i = 0; _i < __length__; ++_i)
        {
            self.codes[_i] = __DeviceCameraCodeInfo_decode(_buffer, buffer_tell(_buffer));
        }

    }

    return _inst;
}

/**
 * @func __DeviceCameraEvent_encode(_inst, _buffer, _offset, _where)
 * @param {Struct.DeviceCameraEvent} _inst
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {String} _where
 * @ignore
 */
function __DeviceCameraEvent_encode(_inst, _buffer, _offset, _where = _GMFUNCTION_)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);
    with (_inst)
    {
        // field: type, type: enum DeviceCameraEventType

        if (!is_numeric(self.type)) show_error($"{_where} :: self.type expected number", true);
        buffer_write(_buffer, buffer_s32, self.type);

        // field: camera, type: Int32
        if (!is_numeric(self.camera)) show_error($"{_where} :: self.camera expected number", true);
        buffer_write(_buffer, buffer_s32, self.camera);

        // field: error, type: Int32
        if (!is_numeric(self.error)) show_error($"{_where} :: self.error expected number", true);
        buffer_write(_buffer, buffer_s32, self.error);

        // field: message, type: String
        if (!is_string(self.message)) show_error($"{_where} :: self.message expected string", true);
        buffer_write(_buffer, buffer_u32, string_byte_length(self.message));
        buffer_write(_buffer, buffer_string, self.message);

        // field: width, type: Int32
        if (!is_numeric(self.width)) show_error($"{_where} :: self.width expected number", true);
        buffer_write(_buffer, buffer_s32, self.width);

        // field: height, type: Int32
        if (!is_numeric(self.height)) show_error($"{_where} :: self.height expected number", true);
        buffer_write(_buffer, buffer_s32, self.height);

        // field: fps, type: Float64
        if (!is_numeric(self.fps)) show_error($"{_where} :: self.fps expected number", true);
        buffer_write(_buffer, buffer_f64, self.fps);

        // field: device, type: optional<struct DeviceCameraInfo>
        if (is_undefined(self.device))
        {
            buffer_write(_buffer, buffer_bool, false);
        }
        else
        {
            buffer_write(_buffer, buffer_bool, true);
            if (self.device.__uid != 3921036104) show_error($"{_where} :: self.device expected DeviceCameraInfo", true);
            __DeviceCameraInfo_encode(self.device, _buffer, buffer_tell(_buffer), _where);
        }

    }
}

/**
 * @func __DeviceCameraEvent_decode(_buffer, _offset)
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @returns {Struct.DeviceCameraEvent}
 * @ignore
 */
function __DeviceCameraEvent_decode(_buffer, _offset)
{
    buffer_seek(_buffer, buffer_seek_start, _offset);

    var _inst = new DeviceCameraEvent();
    with (_inst)
    {
        // field: type, type: enum DeviceCameraEventType
        self.type = buffer_read(_buffer, buffer_s32);

        // field: camera, type: Int32
        self.camera = buffer_read(_buffer, buffer_s32);

        // field: error, type: Int32
        self.error = buffer_read(_buffer, buffer_s32);

        // field: message, type: String
        buffer_read(_buffer, buffer_u32);
        self.message = buffer_read(_buffer, buffer_string);

        // field: width, type: Int32
        self.width = buffer_read(_buffer, buffer_s32);

        // field: height, type: Int32
        self.height = buffer_read(_buffer, buffer_s32);

        // field: fps, type: Float64
        self.fps = buffer_read(_buffer, buffer_f64);

        // field: device, type: optional<struct DeviceCameraInfo>
        if (buffer_read(_buffer, buffer_bool))
        {
            self.device = __DeviceCameraInfo_decode(_buffer, buffer_tell(_buffer));
        }
        else
        {
            self.device = undefined;
        }

    }

    return _inst;
}

// #####################################################################
// # Functions
// #####################################################################

// Skipping function device_camera_get_version (no wrapper is required)


// Skipping function device_camera_last_error (no wrapper is required)


// Skipping function device_camera_is_supported (no wrapper is required)


// Skipping function device_camera_shutdown (no wrapper is required)


// Skipping function device_camera_get_open_count (no wrapper is required)


// Skipping function device_camera_set_test_devices (no wrapper is required)


// Skipping function device_camera_test_set_plugged (no wrapper is required)


// Skipping function device_camera_get_permission (no wrapper is required)


/**
 * @param {Function} _callback
 * @returns {Real}
 */
function device_camera_request_permission(_callback)
{
    var __available__ = __GMCamera_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMCamera_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __device_camera_request_permission(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @returns {Array[Struct.DeviceCameraInfo]}
 */
function device_camera_get_devices()
{
    var __available__ = __GMCamera_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __device_camera_get_devices(buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    var __length__ = buffer_read(__ret_buffer__, buffer_u32);
    __result__ = array_create(__length__);
    for (var _i = 0; _i < __length__; ++_i)
    {
        __result__[_i] = __DeviceCameraInfo_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    return __result__;
}

/**
 * @param {Function} _callback
 * @returns {Real}
 */
function device_camera_watch(_callback)
{
    var __available__ = __GMCamera_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMCamera_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __device_camera_watch(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function device_camera_unwatch (no wrapper is required)


/**
 * @param {String} _device_id
 * @param {Struct.DeviceCameraOptions} _options
 * @param {Function} _callback
 * @returns {Real}
 */
function device_camera_open(_device_id, _options, _callback)
{
    var __available__ = __GMCamera_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMCamera_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _device_id, type: String
    if (!is_string(_device_id)) show_error($"{_GMFUNCTION_} :: _device_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_device_id));
    buffer_write(__args_buffer__, buffer_string, _device_id);

    // param: _options, type: optional<struct DeviceCameraOptions>
    if (is_undefined(_options))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (_options.__uid != 876722218) show_error($"{_GMFUNCTION_} :: _options expected DeviceCameraOptions", true);
        __DeviceCameraOptions_encode(_options, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);
    }

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __device_camera_open(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function device_camera_close (no wrapper is required)


// Skipping function device_camera_get_state (no wrapper is required)


/**
 * @param {Real} _camera
 * @returns {Struct.DeviceCameraInfo}
 */
function device_camera_get_device(_camera)
{
    var __available__ = __GMCamera_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __device_camera_get_device(_camera, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    if (buffer_read(__ret_buffer__, buffer_bool))
    {
        __result__ = __DeviceCameraInfo_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    else
    {
        __result__ = undefined;
    }
    return __result__;
}

// Skipping function device_camera_set_paused (no wrapper is required)


/**
 * @param {Real} _camera
 * @returns {Struct.DeviceCameraStats}
 */
function device_camera_get_stats(_camera)
{
    var __available__ = __GMCamera_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __device_camera_get_stats(_camera, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    if (buffer_read(__ret_buffer__, buffer_bool))
    {
        __result__ = __DeviceCameraStats_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    else
    {
        __result__ = undefined;
    }
    return __result__;
}

// Skipping function device_camera_get_frame_id (no wrapper is required)


// Skipping function device_camera_get_width (no wrapper is required)


// Skipping function device_camera_get_height (no wrapper is required)


// Skipping function device_camera_set_mirror (no wrapper is required)


// Skipping function device_camera_is_mirrored (no wrapper is required)


// Skipping function device_camera_set_rotation (no wrapper is required)


/**
 * @param {Real} _camera
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {Bool} _mirrored
 * @returns {Real}
 */
function device_camera_read_rgba(_camera, _buffer, _offset, _mirrored)
{
    var __available__ = __GMCamera_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _camera, type: Int32
    if (!is_numeric(_camera)) show_error($"{_GMFUNCTION_} :: _camera expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _camera);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMCamera_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    // param: _mirrored, type: Bool
    if (!is_bool(_mirrored)) show_error($"{_GMFUNCTION_} :: _mirrored expected bool", true);
    buffer_write(__args_buffer__, buffer_bool, _mirrored);

    var __return_value__ = __device_camera_read_rgba(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _camera
 * @param {Id.Buffer} _buffer
 * @param {Real} _after_id
 * @param {Bool} _as_rgba
 * @returns {Real}
 * @ignore
 */
function __device_camera_fetch(_camera, _buffer, _after_id, _as_rgba)
{
    var __available__ = __GMCamera_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _camera, type: Int32
    if (!is_numeric(_camera)) show_error($"{_GMFUNCTION_} :: _camera expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _camera);

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMCamera_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _after_id, type: Float64
    if (!is_numeric(_after_id)) show_error($"{_GMFUNCTION_} :: _after_id expected number", true);
    buffer_write(__args_buffer__, buffer_f64, _after_id);

    // param: _as_rgba, type: Bool
    if (!is_bool(_as_rgba)) show_error($"{_GMFUNCTION_} :: _as_rgba expected bool", true);
    buffer_write(__args_buffer__, buffer_bool, _as_rgba);

    var __return_value__ = ____device_camera_fetch(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function __device_camera_web (no wrapper is required)


/**
 * @param {Real} _camera
 * @returns {Struct.DeviceCameraControls}
 */
function device_camera_get_controls(_camera)
{
    var __available__ = __GMCamera_is_available();
    if (!__available__) return;

    var __ret_buffer__ = __ext_core_get_ret_buffer();

    var __return_value__ = __device_camera_get_controls(_camera, buffer_get_address(__ret_buffer__), buffer_get_size(__ret_buffer__));

    var __result__ = undefined;
    if (buffer_read(__ret_buffer__, buffer_bool))
    {
        __result__ = __DeviceCameraControls_decode(__ret_buffer__, buffer_tell(__ret_buffer__));
    }
    else
    {
        __result__ = undefined;
    }
    return __result__;
}

// Skipping function device_camera_set_torch (no wrapper is required)


// Skipping function device_camera_set_zoom (no wrapper is required)


// Skipping function device_camera_set_exposure (no wrapper is required)


// Skipping function device_camera_set_focus_point (no wrapper is required)


// Skipping function device_camera_set_focus_mode (no wrapper is required)


/**
 * @param {Real} _camera
 * @param {String} _name
 * @param {String} _full_path
 * @param {Struct.DeviceCameraPhotoOptions} _options
 * @param {Function} _callback
 * @returns {Real}
 * @ignore
 */
function __device_camera_take_photo(_camera, _name, _full_path, _options, _callback)
{
    var __available__ = __GMCamera_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMCamera_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _camera, type: Int32
    if (!is_numeric(_camera)) show_error($"{_GMFUNCTION_} :: _camera expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _camera);

    // param: _name, type: String
    if (!is_string(_name)) show_error($"{_GMFUNCTION_} :: _name expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_name));
    buffer_write(__args_buffer__, buffer_string, _name);

    // param: _full_path, type: String
    if (!is_string(_full_path)) show_error($"{_GMFUNCTION_} :: _full_path expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_full_path));
    buffer_write(__args_buffer__, buffer_string, _full_path);

    // param: _options, type: optional<struct DeviceCameraPhotoOptions>
    if (is_undefined(_options))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (_options.__uid != 1550434742) show_error($"{_GMFUNCTION_} :: _options expected DeviceCameraPhotoOptions", true);
        __DeviceCameraPhotoOptions_encode(_options, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);
    }

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = ____device_camera_take_photo(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Id.Buffer} _buffer
 * @returns {Real}
 * @ignore
 */
function __device_camera_photo_read(_buffer)
{
    var __available__ = __GMCamera_is_available();
    if (!__available__) return;

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMCamera_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    var __return_value__ = ____device_camera_photo_read(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Real} _camera
 * @param {Struct.DeviceCameraScanOptions} _options
 * @param {Function} _callback
 * @returns {Real}
 */
function device_camera_scan_start(_camera, _options, _callback)
{
    var __available__ = __GMCamera_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMCamera_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _camera, type: Int32
    if (!is_numeric(_camera)) show_error($"{_GMFUNCTION_} :: _camera expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _camera);

    // param: _options, type: optional<struct DeviceCameraScanOptions>
    if (is_undefined(_options))
    {
        buffer_write(__args_buffer__, buffer_bool, false);
    }
    else
    {
        buffer_write(__args_buffer__, buffer_bool, true);
        if (_options.__uid != 775860453) show_error($"{_GMFUNCTION_} :: _options expected DeviceCameraScanOptions", true);
        __DeviceCameraScanOptions_encode(_options, __args_buffer__, buffer_tell(__args_buffer__), _GMFUNCTION_);
    }

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __device_camera_scan_start(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function device_camera_scan_stop (no wrapper is required)


/**
 * @param {Id.Buffer} _buffer
 * @param {Real} _offset
 * @param {Real} _width
 * @param {Real} _height
 * @param {Real} _formats
 * @param {Function} _callback
 * @returns {Real}
 */
function device_camera_scan_buffer(_buffer, _offset, _width, _height, _formats, _callback)
{
    var __available__ = __GMCamera_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMCamera_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _buffer, type: Buffer
    if (!buffer_exists(_buffer)) show_error($"{_GMFUNCTION_} :: _buffer expected Id.Buffer", true);
    __GMCamera_queue_buffer(buffer_get_address(_buffer), buffer_get_size(_buffer));

    // param: _offset, type: Int32
    if (!is_numeric(_offset)) show_error($"{_GMFUNCTION_} :: _offset expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _offset);

    // param: _width, type: Int32
    if (!is_numeric(_width)) show_error($"{_GMFUNCTION_} :: _width expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _width);

    // param: _height, type: Int32
    if (!is_numeric(_height)) show_error($"{_GMFUNCTION_} :: _height expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _height);

    // param: _formats, type: Int32
    if (!is_numeric(_formats)) show_error($"{_GMFUNCTION_} :: _formats expected number", true);
    buffer_write(__args_buffer__, buffer_s32, _formats);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __device_camera_scan_buffer(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/// @ignore
function __GMCamera_get_decoders()
{
    static __decoders__ = [
        __DeviceCameraFormat_decode,
        __DeviceCameraOptions_decode,
        __DeviceCameraControls_decode,
        __DeviceCameraStats_decode,
        __DeviceCameraPermissionResult_decode,
        __DeviceCameraPhotoOptions_decode,
        __DeviceCameraPhoto_decode,
        __DeviceCameraScanOptions_decode,
        __DeviceCameraCodeInfo_decode,
        __DeviceCameraInfo_decode,
        __DeviceCameraScan_decode,
        __DeviceCameraEvent_decode
    ];
    return __decoders__;
}
/// @ignore
function __GMCamera_get_dispatcher()
{
    static __dispatcher__ = new __GMNativeFunctionDispatcher(function(_buffer, _size) {
        // GMCamera (tools/sync_yy.py): HTML5 can't pass an extension function as a value, and reads strings only
        // up to the buffer's used size, which the extension's bytes don't move.
        var _n = __GMCamera_invocation_handler(_buffer, _size);
        if (_n > 0 && os_browser != browser_not_a_browser)
        {
            var _async = __ext_core_get_async_buffer();
            buffer_poke(_async, 0, buffer_u8, 254);
            buffer_set_used_size(_async, _n);
        }
        return _n;
    }, __GMCamera_get_decoders());
    return __dispatcher__;
}
/// @ignore
function __GMCamera_is_available()
{
    static __available__ = extension_exists("GMCamera");
    return __available__;
}
// #####################################################################
// # Exports
// #####################################################################

#export DeviceCameraError, DeviceCameraPermission, DeviceCameraFacing, DeviceCameraState, DeviceCameraEventType, DeviceCameraMirror, DeviceCameraFocusMode, DeviceCameraFlash, DeviceCameraCode, DeviceCameraFormat, DeviceCameraOptions, DeviceCameraControls, DeviceCameraStats, DeviceCameraPermissionResult, DeviceCameraPhotoOptions, DeviceCameraPhoto, DeviceCameraScanOptions, DeviceCameraCodeInfo, DeviceCameraInfo, DeviceCameraScan, DeviceCameraEvent, device_camera_request_permission, device_camera_get_devices, device_camera_watch, device_camera_open, device_camera_get_device, device_camera_get_stats, device_camera_read_rgba, device_camera_get_controls, device_camera_scan_start, device_camera_scan_buffer
