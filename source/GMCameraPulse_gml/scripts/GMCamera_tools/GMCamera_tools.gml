/// GMCamera_tools: shows a camera opened with device_camera_open, and takes photos.
///
///     cam = device_camera_open("", undefined, function(_e) { show_debug_message(_e.message); });   // Create
///     device_camera_update(cam);                                                                   // Step
///     device_camera_draw(cam, 0, 0, room_width, room_height);                                      // Draw
///     device_camera_free(cam);                                                                     // Clean Up
///
/// Nothing is uploaded when the camera has no new frame. The picture stays on the graphics card as the camera sent it
/// (NV12), and shd_device_camera turns it into RGB while drawing; where the graphics card has no one and two byte
/// surfaces, and for cameras that send RGB, it is a normal surface.

/// How device_camera_draw fits the picture into the rectangle
enum DeviceCameraFit
{
    Contain,     // all of it, with empty borders when the shapes differ
    Cover,       // fills the rectangle, the sides that don't fit are cut off
    Stretch      // fills it exactly, distorted
}

/// @ignore Everything this script remembers: one struct per camera
function __device_camera_views()
{
    static _views = {};
    return _views;
}

/// @ignore
function __device_camera_view(_camera)
{
    var _views = __device_camera_views();
    var _v = _views[$ string(_camera)];
    if (is_undefined(_v) && _camera > 0 && device_camera_get_state(_camera) != DeviceCameraState.Closed)
    {
        _v = {
            frame: 0, w: 0, h: 0, rotation: 0, mirrored: false, nv12: false, matrix: 0, full_range: false, timestamp: 0,
            buf: -1, pixels: -1, chroma: -1,   // the stored picture: Y (or RGBA), and U V
            upright: -1, upright_key: "",      // device_camera_get_surface
            web: true, web_found: false,       // HTML5: the direct upload works; GMCamera.js knows the surface
            dx: 0, dy: 0, dw: 0, dh: 0         // where it was drawn last
        };
        _views[$ string(_camera)] = _v;
    }
    return _v;
}

/// @ignore
function __device_camera_surface(_surface, _w, _h, _format)
{
    if (surface_exists(_surface))
    {
        if (surface_get_width(_surface) == _w && surface_get_height(_surface) == _h) return _surface;
        surface_free(_surface);
    }
    return surface_create(_w, _h, _format);
}

/// @ignore Can this graphics card take the camera's own format?
function __device_camera_can_nv12()
{
    static _can = os_browser == browser_not_a_browser && surface_format_is_supported(surface_r8unorm) && surface_format_is_supported(surface_rg8unorm)
        && shader_is_compiled(shd_device_camera);
    return _can;
}

/// Takes the newest frame, if there is a new one. Call it once a step (or in a draw event).
/// @param {Real} camera  the handle from device_camera_open
/// @returns {Bool} true: the picture changed
function device_camera_update(_camera)
{
    var _v = __device_camera_view(_camera);
    if (is_undefined(_v)) return false;
    var _lost = _v.frame > 0 && (!surface_exists(_v.pixels) || (_v.nv12 && !surface_exists(_v.chroma)));

    if (os_browser != browser_not_a_browser && _v.web)
    {
        var _id = device_camera_get_frame_id(_camera);
        if (_id <= 0) return false;
        var _turn = __device_camera_web(_camera, 2), _flip = bool(device_camera_is_mirrored(_camera));
        var _moved = _turn != _v.rotation || _flip != _v.mirrored;
        _v.rotation = _turn;
        _v.mirrored = _flip;
        if (_id <= _v.frame && !_lost) return _moved;
        _v.w = __device_camera_web(_camera, 0);
        _v.h = __device_camera_web(_camera, 1);
        _v.nv12 = false;
        var _before = _v.pixels;
        _v.pixels = __device_camera_surface(_v.pixels, _v.w, _v.h, surface_rgba8unorm);
        var _got = _v.web_found && _before == _v.pixels && !_lost ? __device_camera_web(_camera, 4) : 0;
        if (_got <= 0)
        {
            // Shows GMCamera.js which surface it is. The runner only queues surface_set_target; freeing a surface makes
            // it carry the queue out
            var _flush = surface_create(1, 1);
            surface_set_target(_v.pixels);
            surface_free(_flush);
            _got = __device_camera_web(_camera, 3);
            surface_reset_target();
            _v.web_found = _got > 0;
        }
        if (_got > 0)
        {
            _v.frame = _got;
            return true;
        }
        _v.web = false;   // take the pixels through a buffer from now on
    }

    if (!buffer_exists(_v.buf)) _v.buf = buffer_create(64, buffer_fixed, 1);
    var _after = _lost ? 0 : _v.frame, _rgba = !__device_camera_can_nv12();
    var _bytes = __device_camera_fetch(_camera, _v.buf, _after, _rgba);
    if (_bytes < 0)   // the picture is bigger than the last one
    {
        buffer_delete(_v.buf);
        _v.buf = buffer_create(-_bytes, buffer_fixed, 1);
        buffer_fill(_v.buf, 0, buffer_u8, 0, -_bytes);   // marks all of it as used
        _bytes = __device_camera_fetch(_camera, _v.buf, _after, _rgba);
    }
    if (_bytes <= 0) return false;

    var _b = _v.buf;
    _v.frame = buffer_peek(_b, 0, buffer_f64);
    _v.w = buffer_peek(_b, 8, buffer_s32);
    _v.h = buffer_peek(_b, 12, buffer_s32);
    _v.nv12 = buffer_peek(_b, 16, buffer_s32) == 1;
    _v.rotation = buffer_peek(_b, 20, buffer_s32);
    _v.mirrored = buffer_peek(_b, 24, buffer_s32) != 0;
    _v.matrix = buffer_peek(_b, 28, buffer_s32);
    _v.full_range = buffer_peek(_b, 32, buffer_s32) != 0;
    _v.timestamp = buffer_peek(_b, 48, buffer_f64);
    var _format = _v.nv12 ? surface_r8unorm : surface_rgba8unorm;
    if (surface_exists(_v.pixels) && surface_get_format(_v.pixels) != _format) surface_free(_v.pixels);
    _v.pixels = __device_camera_surface(_v.pixels, _v.w, _v.h, _format);
    buffer_set_surface(_b, _v.pixels, buffer_peek(_b, 36, buffer_s32));
    if (_v.nv12)
    {
        _v.chroma = __device_camera_surface(_v.chroma, _v.w div 2, _v.h div 2, surface_rg8unorm);
        buffer_set_surface(_b, _v.chroma, buffer_peek(_b, 40, buffer_s32));
    }
    return true;
}

/// @ignore Draws the part (_u0, _v0)-(_u1, _v1) of the upright picture as a rectangle
function __device_camera_quad(_v, _x, _y, _w, _h, _u0, _v0, _u1, _v1)
{
    static _u_chroma = shader_get_sampler_index(shd_device_camera, "u_chroma");
    static _u_range = shader_get_uniform(shd_device_camera, "u_range");
    static _u_matrix = shader_get_uniform(shd_device_camera, "u_matrix");
    var _filter = gpu_get_texfilter();
    gpu_set_texfilter(true);
    if (_v.nv12)
    {
        shader_set(shd_device_camera);
        texture_set_stage(_u_chroma, surface_get_texture(_v.chroma));
        gpu_set_texfilter_ext(_u_chroma, true);
        if (_v.full_range) shader_set_uniform_f(_u_range, 0, 1, 1);
        else shader_set_uniform_f(_u_range, 16 / 255, 255 / 219, 255 / 224);
        if (_v.matrix == 1) shader_set_uniform_f(_u_matrix, 1.5748, 0.187324, 0.468124, 1.8556);
        else shader_set_uniform_f(_u_matrix, 1.402, 0.344136, 0.714136, 1.772);
    }
    var _alpha = draw_get_alpha();
    draw_primitive_begin_texture(pr_trianglestrip, surface_get_texture(_v.pixels));
    for (var _i = 0; _i < 4; _i++)
    {
        var _right = _i & 1, _down = _i >> 1;
        var _a = _right ? _u1 : _u0, _b = _down ? _v1 : _v0;
        if (_v.mirrored) _a = 1 - _a;
        // from the picture as shown to the one the camera stored
        var _s = _a, _t = _b;
        switch (_v.rotation)
        {
            case 90: _s = _b; _t = 1 - _a; break;
            case 180: _s = 1 - _a; _t = 1 - _b; break;
            case 270: _s = 1 - _b; _t = _a; break;
        }
        draw_vertex_texture_colour(_x + _right * _w, _y + _down * _h, _s, _t, c_white, _alpha);
    }
    draw_primitive_end();
    if (_v.nv12) shader_reset();
    gpu_set_texfilter(_filter);
}

/// Draws the picture upright (and mirrored, for a front camera) into a rectangle. Uses draw_get_alpha().
/// @param {Real} camera
/// @param {Real} x
/// @param {Real} y
/// @param {Real} w
/// @param {Real} h
/// @param {Real} [fit]  a DeviceCameraFit, Contain by default
/// @returns {Bool} false: there is no picture yet
function device_camera_draw(_camera, _x, _y, _w, _h, _fit = DeviceCameraFit.Contain)
{
    var _v = __device_camera_view(_camera);
    if (is_undefined(_v) || _v.frame <= 0 || _w <= 0 || _h <= 0) return false;
    if (!surface_exists(_v.pixels) || (_v.nv12 && !surface_exists(_v.chroma)))
    {
        if (!device_camera_update(_camera)) return false;   // the surface was lost (minimised window): load it again
    }
    var _turned = (_v.rotation mod 180) != 0;
    var _pw = _turned ? _v.h : _v.w, _ph = _turned ? _v.w : _v.h;
    _v.dx = _x; _v.dy = _y; _v.dw = _w; _v.dh = _h;
    if (_fit != DeviceCameraFit.Stretch)
    {
        var _scale = _fit == DeviceCameraFit.Cover ? max(_w / _pw, _h / _ph) : min(_w / _pw, _h / _ph);
        _v.dw = _pw * _scale;
        _v.dh = _ph * _scale;
        _v.dx = _x + (_w - _v.dw) / 2;
        _v.dy = _y + (_h - _v.dh) / 2;
    }
    if (_fit == DeviceCameraFit.Cover)
    {
        __device_camera_quad(_v, _x, _y, _w, _h, (_x - _v.dx) / _v.dw, (_y - _v.dy) / _v.dh, (_x + _w - _v.dx) / _v.dw, (_y + _h - _v.dy) / _v.dh);
    }
    else __device_camera_quad(_v, _v.dx, _v.dy, _v.dw, _v.dh, 0, 0, 1, 1);
    return true;
}

/// The picture as a normal surface: upright, mirrored like the game shows it, RGBA, device_camera_get_width x _height.
/// For your own shaders, 3D textures or buffer_get_surface. GMCamera keeps it: don't free it, ask again every time.
/// @param {Real} camera
/// @returns {Id.Surface} -1: there is no picture yet
function device_camera_get_surface(_camera)
{
    var _v = __device_camera_view(_camera);
    if (is_undefined(_v) || _v.frame <= 0) return -1;
    if (!surface_exists(_v.pixels) || (_v.nv12 && !surface_exists(_v.chroma)))
    {
        if (!device_camera_update(_camera)) return -1;
    }
    var _turned = (_v.rotation mod 180) != 0;
    var _w = _turned ? _v.h : _v.w, _h = _turned ? _v.w : _v.h;
    var _key = string(_v.frame) + "," + string(_v.rotation) + "," + string(_v.mirrored);
    if (surface_exists(_v.upright) && _v.upright_key == _key) return _v.upright;
    _v.upright = __device_camera_surface(_v.upright, _w, _h, surface_rgba8unorm);
    _v.upright_key = _key;
    var _blend = gpu_get_blendenable(), _alpha = draw_get_alpha(), _cull = gpu_get_cullmode(), _ztest = gpu_get_ztestenable();
    surface_set_target(_v.upright);
    gpu_set_blendenable(false);
    gpu_set_cullmode(cull_noculling);
    gpu_set_ztestenable(false);
    draw_set_alpha(1);
    __device_camera_quad(_v, 0, 0, _w, _h, 0, 0, 1, 1);
    draw_set_alpha(_alpha);
    gpu_set_ztestenable(_ztest);
    gpu_set_cullmode(_cull);
    gpu_set_blendenable(_blend);
    surface_reset_target();
    return _v.upright;
}

/// Where a point of the picture (0-1, as in DeviceCameraCodeInfo.corners) is on the screen, after device_camera_draw
/// @param {Real} camera
/// @param {Real} u
/// @returns {Real}
function device_camera_point_x(_camera, _u)
{
    var _v = __device_camera_view(_camera);
    return is_undefined(_v) ? 0 : _v.dx + _u * _v.dw;
}
/// @param {Real} camera
/// @param {Real} v
/// @returns {Real}
function device_camera_point_y(_camera, _u)
{
    var _v = __device_camera_view(_camera);
    return is_undefined(_v) ? 0 : _v.dy + _u * _v.dh;
}

/// Closes the camera and frees its surfaces and buffer.
/// @param {Real} camera
/// @returns {Real} a DeviceCameraError
function device_camera_free(_camera)
{
    var _views = __device_camera_views(), _v = _views[$ string(_camera)];
    if (!is_undefined(_v))
    {
        if (surface_exists(_v.pixels)) surface_free(_v.pixels);
        if (surface_exists(_v.chroma)) surface_free(_v.chroma);
        if (surface_exists(_v.upright)) surface_free(_v.upright);
        if (buffer_exists(_v.buf)) buffer_delete(_v.buf);
        variable_struct_remove(_views, string(_camera));
    }
    return device_camera_close(_camera);
}

/// Takes a photo and saves it. HTML5: the file goes to the browser's storage for this page (about 5 MB in all): load it
/// with buffer_load and delete it when you are done.
/// @param {Real} camera
/// @param {String} path  .jpg or .png; a relative one goes to the game's save folder
/// @param {Struct.DeviceCameraPhotoOptions} options  or undefined
/// @param {Function} callback  callback(DeviceCameraPhoto), called exactly once
/// @returns {Real} a DeviceCameraError
function device_camera_take_photo(_camera, _path, _options, _callback)
{
    if (os_browser != browser_not_a_browser)
    {
        return __device_camera_take_photo(_camera, _path, _path, _options, method({ callback: _callback }, function(_photo)
        {
            if (_photo.success)
            {
                var _file = buffer_create(_photo.size, buffer_fixed, 1);
                buffer_fill(_file, 0, buffer_u8, 0, _photo.size);
                if (__device_camera_photo_read(_file) == _photo.size) buffer_save(_file, _photo.path);
                buffer_delete(_file);
                if (!file_exists(_photo.path))
                {
                    _photo.success = false;
                    _photo.error = DeviceCameraError.IoFailed;
                    _photo.message = "the browser's storage for this page is full or blocked";
                }
            }
            callback(_photo);
        }));
    }
    var _c = string_char_at(_path, 1);
    var _full = (_c == "/" || _c == "\\" || string_char_at(_path, 2) == ":") ? _path : game_save_id + _path;
    return __device_camera_take_photo(_camera, _path, _full, _options, _callback);
}
