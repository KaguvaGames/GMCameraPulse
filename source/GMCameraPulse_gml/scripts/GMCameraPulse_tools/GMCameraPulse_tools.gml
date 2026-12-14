// The short way: the back camera, its light and the measuring in one go. Change it as you like.
//
//   camera_pulse_open(function(_event) { if (_event.type == CameraPulseEventType.Beat) heart_scale = 1.3; });
//   ...
//   camera_pulse_close();

/// Opens the camera (the player is asked for it the first time), switches its light on and starts measuring. callback gets the
/// CameraPulseEvents; Ended with a message when the camera can't be had or is gone. Returns a CameraPulseError
/// @param {Function} _callback
/// @param {String} _device A camera from device_camera_get_devices(), "" for the one at the back
/// @returns {Real}
function camera_pulse_open(_callback, _device = "")
{
    camera_pulse_close();
    if (!camera_pulse_is_supported()) return CameraPulseError.NotSupported;
    camera_pulse_set_callback(_callback);
    var _options = new DeviceCameraOptions();
    _options.width = 640; // a small picture is enough, and keeps the phone cooler
    _options.height = 480;
    _options.fps = 30;
    _options.facing = DeviceCameraFacing.Back;
    var _run = { camera: -1, callback: _callback };
    global.__camera_pulse_run = _run;
    _run.camera = device_camera_open(_device, _options, method(_run, function(_event)
    {
        if (!variable_global_exists("__camera_pulse_run") || global.__camera_pulse_run != self) return; // closed meanwhile
        switch (_event.type)
        {
            case DeviceCameraEventType.Opened:
                device_camera_set_torch(camera, true);
                device_camera_set_focus_mode(camera, DeviceCameraFocusMode.Locked); // a finger can't be in focus: don't let it search
                camera_pulse_start(camera);
                break;
            case DeviceCameraEventType.Resumed: // the light went out while the player was away
                device_camera_set_torch(camera, true);
                break;
            case DeviceCameraEventType.Failed: case DeviceCameraEventType.Disconnected:
                var _ended = new CameraPulseEvent(), _callback = callback;
                _ended.type = CameraPulseEventType.Ended;
                _ended.state = CameraPulseState.Off;
                _ended.bpm = 0;
                _ended.interval_ms = 0;
                _ended.age_ms = 0;
                _ended.message = _event.message;
                camera_pulse_close();
                _callback(_ended);
                break;
        }
    }));
    return CameraPulseError.Ok;
}

/// Ends the measuring and closes the camera that camera_pulse_open opened; its light goes out
function camera_pulse_close()
{
    if (!variable_global_exists("__camera_pulse_run") || !is_struct(global.__camera_pulse_run)) return;
    var _camera = global.__camera_pulse_run.camera;
    global.__camera_pulse_run = undefined;
    camera_pulse_clear_callback();
    camera_pulse_stop();
    if (_camera > 0) device_camera_close(_camera);
}

/// The camera of camera_pulse_open, -1 when it is closed
function camera_pulse_get_camera()
{
    return variable_global_exists("__camera_pulse_run") && is_struct(global.__camera_pulse_run) ? global.__camera_pulse_run.camera : -1;
}
