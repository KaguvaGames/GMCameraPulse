// The autotest: the maths on made-up series, and the whole way from a made-up camera of GMCamera to the events. No real camera is
// ever opened here.

function gp_start()
{
    global.gp_state = { passed: 0, failed: 0, lines: [], part: "", index: -1, frames: 0, done: false, before: 0, bad: 0, time: 0, wait: undefined, parts: [], s: {}, events: [], camera: -1 };
    array_push(global.gp_state.parts, ["at the start", gp_first], ["wrong arguments", gp_arguments], ["fingers", gp_fingers], ["no pulse", gp_nothing], ["slipping", gp_slipping],
        ["test camera", gp_camera], ["no finger yet", gp_room], ["finger on", gp_finger], ["beats", gp_beats], ["faster", gp_faster], ["finger off", gp_lifted], ["a red thing", gp_red], ["moving", gp_moving],
        ["stop and start", gp_restart], ["camera closed", gp_closed], ["the short way", gp_short], ["no such camera", gp_missing], ["shutdown", gp_shutdown]);
}

/// Call every frame until global.gp_state.done
function gp_step()
{
    var _t = global.gp_state;
    if (_t.done) return;
    _t.frames++;
    if (_t.wait != undefined)
    {
        var _w = _t.wait;
        if (!_w())
        {
            if (get_timer() - _t.time < 60000000) return;
            gp_ok(false, "this never ended");
        }
        _t.wait = undefined;
    }
    if (_t.index >= 0) gp_log($"{_t.part}: {_t.passed + _t.failed - _t.before} checks, {_t.failed - _t.bad} failed, {(get_timer() - _t.time) div 1000} ms");
    _t.index++;
    _t.frames = 0;
    if (_t.index >= array_length(_t.parts)) { _t.part = ""; _t.done = true; return; }
    _t.part = _t.parts[_t.index][0];
    _t.before = _t.passed + _t.failed;
    _t.bad = _t.failed;
    _t.time = get_timer();
    _t.s = {};
    var _f = _t.parts[_t.index][1];
    _t.wait = _f();
}

function gp_log(_line) { array_push(global.gp_state.lines, _line); show_debug_message("GCP: " + _line); }
function gp_ok(_good, _what)
{
    if (_good) { global.gp_state.passed++; return true; }
    global.gp_state.failed++;
    if (global.gp_state.failed - global.gp_state.bad <= 12) gp_log($"  FAILED {global.gp_state.part}: {_what}   [{camera_pulse_last_error()}]");
    return false;
}
function gp_same(_value, _expected, _what) { return gp_ok(_value == _expected, $"{_what}: \"{_value}\", expected \"{_expected}\""); }
/// A CameraPulseError, with words in camera_pulse_last_error when it isn't Ok
function gp_code(_code, _expected, _what) { return gp_ok(_code == _expected && (camera_pulse_last_error() != "") == (_expected != 0), $"{_what}: {_code}, expected {_expected}"); }
/// The events go into a new list: late ones of the part before don't get in
function gp_listen()
{
    global.gp_state.events = [];
    camera_pulse_set_callback(method({ list: global.gp_state.events }, function(_e) { array_push(list, _e); }));
}
function gp_ms() { return (get_timer() - global.gp_state.time) / 1000; }
/// The states that the events told, without repeats, and how many beats
function gp_told()
{
    var _r = { states: "", beats: 0, ended: 0 }, _e = global.gp_state.events;
    for (var _i = 0; _i < array_length(_e); _i++)
    {
        if (_e[_i].type == CameraPulseEventType.StateChanged) _r.states += string(real(_e[_i].state));
        else if (_e[_i].type == CameraPulseEventType.Beat) _r.beats++;
        else _r.ended++;
    }
    return _r;
}

// ------------------------------------------------------------------------------------------------ the parts

function gp_first()
{
    gp_log($"  GMCameraPulse {camera_pulse_get_version()}, GMCamera {device_camera_get_version()}");
    gp_ok(camera_pulse_is_supported(), "GMCamera is here");
    gp_same(camera_pulse_get_state(), CameraPulseState.Off, "state");
    gp_same(camera_pulse_get_bpm(), 0, "bpm");
    gp_same(camera_pulse_get_phase(), 0, "phase");
    gp_same(camera_pulse_get_wave(), 0, "wave");
    var _i = camera_pulse_get_info();
    gp_ok(_i.state == CameraPulseState.Off && _i.camera == 0 && _i.bpm == 0 && _i.quality == 0 && _i.beats == 0 && _i.pictures == 0 && _i.fps == 0, "info");
    gp_same(device_camera_get_open_count(), 0, "cameras open");
}
function gp_arguments()
{
    gp_code(camera_pulse_start(0), CameraPulseError.NoCamera, "start 0");
    gp_code(camera_pulse_start(12345), CameraPulseError.NoCamera, "start 12345");
    gp_code(camera_pulse_start(-1), CameraPulseError.NoCamera, "start -1");
    gp_same(camera_pulse_get_state(), CameraPulseState.Off, "still off");
    gp_code(camera_pulse_stop(), CameraPulseError.Ok, "stop without start");
    gp_code(camera_pulse_test_finger(-1, 70, 1), CameraPulseError.InvalidArgument, "kind -1");
    gp_code(camera_pulse_test_finger(4, 70, 1), CameraPulseError.InvalidArgument, "kind 4");
    gp_code(camera_pulse_test_finger(1, 29, 1), CameraPulseError.InvalidArgument, "bpm 29");
    gp_code(camera_pulse_test_finger(1, 221, 1), CameraPulseError.InvalidArgument, "bpm 221");
    gp_code(camera_pulse_test_finger(1, NaN, 1), CameraPulseError.InvalidArgument, "bpm NaN");
    gp_code(camera_pulse_test_finger(1, 70, -1), CameraPulseError.InvalidArgument, "noise -1");
    gp_code(camera_pulse_test_finger(1, 70, 1), CameraPulseError.Ok, "a finger");
    var _wrong = [[4, 70, 1, 10, 30], [1, 10, 1, 10, 30], [1, 70, 50, 10, 30], [1, 70, 1, 0, 30], [1, 70, 1, 121, 30], [1, 70, 1, 10, 5], [1, 70, 1, 10, 500]];
    for (var _i = 0; _i < array_length(_wrong); _i++)
    {
        var _w = _wrong[_i], _r = camera_pulse_test_series(_w[0], _w[1], _w[2], _w[3], _w[4], 1);
        gp_ok(_r.beats == 0 && _r.state == CameraPulseState.Off && camera_pulse_last_error() != "", $"series {_w}");
    }
    camera_pulse_stop(); // clears last_error
}
function gp_fingers()
{
    global.gp_state.s = { rates: [45, 52, 60, 72, 85, 100, 120, 140, 160, 180], i: 0, found: 0, real: 0, worst: 0, slowest: 0 };
    return function() // one rate a frame
    {
        var _s = global.gp_state.s, _bpm = _s.rates[_s.i];
        for (var _f = 0; _f < 3; _f++)
        {
            var _fps = [30, 24, 60][_f], _noise = [1, 0.3, 1][_f], _r = camera_pulse_test_series(CameraPulseTestKind.Finger, _bpm, _noise, 40, _fps, _s.i * 3 + _f + 1), _what = $"{_bpm} beats a minute at {_fps} fps";
            gp_same(_r.state, CameraPulseState.Beating, $"{_what}: state");
            gp_ok(_r.worst_bpm_error < 3 + _bpm * 0.06, $"{_what}: {_r.bpm}, at worst {_r.worst_bpm_error} off");
            gp_ok(_r.matched >= _r.real_beats * 0.95 && _r.real_beats > 15, $"{_what}: {_r.matched} of {_r.real_beats} beats");
            gp_ok(_r.beats <= _r.real_beats * 1.05, $"{_what}: {_r.beats} found, {_r.real_beats} real");
            gp_ok(_r.first_beat > 2 && _r.first_beat < 14, $"{_what}: first beat after {_r.first_beat} s");
            _s.found += _r.matched;
            _s.real += _r.real_beats;
            _s.worst = max(_s.worst, _r.worst_bpm_error);
            _s.slowest = max(_s.slowest, _r.first_beat);
        }
        if (++_s.i < array_length(_s.rates)) return false;
        gp_log($"  found {_s.found} of {_s.real} beats, at worst {_s.worst} beats a minute off, the slowest start took {_s.slowest} s");
        return true;
    };
}
function gp_nothing()
{
    var _false = 0, _minutes = 0;
    for (var _seed = 1; _seed <= 6; _seed++) for (var _n = 0; _n < 3; _n++)
    {
        var _noise = [0.3, 1, 3][_n], _room = camera_pulse_test_series(CameraPulseTestKind.Room, 70, _noise, 60, 30, _seed), _red = camera_pulse_test_series(CameraPulseTestKind.RedThing, 70, _noise, 60, 30, _seed);
        gp_ok(_room.state == CameraPulseState.NoFinger && _room.beats == 0, $"room, noise {_noise}: state {_room.state}, {_room.beats} beats");
        gp_ok(_red.state != CameraPulseState.Beating && _red.beats == 0, $"red thing, noise {_noise}: state {_red.state}, {_red.beats} beats");
        _false += _room.beats + _red.beats;
        _minutes += 2;
    }
    gp_log($"  {_false} false beats in {_minutes} minutes");
}
function gp_slipping()
{
    for (var _seed = 1; _seed <= 5; _seed++)
    {
        var _r = camera_pulse_test_series(CameraPulseTestKind.Moving, 75, 1, 60, 30, _seed);
        gp_ok(_r.beats - _r.matched <= 1 && _r.beating_share < 0.3, $"{_r.beats} beats, {_r.matched} real, beating {_r.beating_share} of the time");
    }
}
function gp_camera()
{
    camera_pulse_test_finger(CameraPulseTestKind.Room, 72, 1);
    gp_code(camera_pulse_test_camera(true), CameraPulseError.Ok, "test camera");
    gp_code(camera_pulse_test_camera(true), CameraPulseError.Ok, "twice");
    var _list = device_camera_get_devices(), _found = false;
    for (var _i = 0; _i < array_length(_list); _i++) if (_list[_i].id == "ext:camera_pulse_test") _found = true;
    gp_ok(_found, "in GMCamera's list");
    global.gp_state.s.opened = false;
    global.gp_state.camera = device_camera_open("ext:camera_pulse_test", undefined, method(global.gp_state.s, function(_e) { if (_e.type == DeviceCameraEventType.Opened) opened = true; }));
    gp_ok(global.gp_state.camera > 0, "open");
    return function() { return global.gp_state.s.opened; };
}
function gp_room()
{
    gp_listen();
    gp_code(camera_pulse_start(global.gp_state.camera), CameraPulseError.Ok, "start");
    return function()
    {
        if (gp_ms() < 1500) return false;
        var _i = camera_pulse_get_info();
        gp_same(_i.state, CameraPulseState.NoFinger, "state");
        gp_same(_i.camera, global.gp_state.camera, "camera");
        gp_ok(_i.pictures > 10 && _i.red > 90 && _i.red < 150 && _i.green > 80 && _i.blue > 70, $"{_i.pictures} pictures, colour {_i.red} {_i.green} {_i.blue}");
        gp_same(gp_told().states, "1", "states told");
        gp_same(camera_pulse_get_wave(), 0, "wave");
        return true;
    };
}
function gp_finger()
{
    gp_listen();
    camera_pulse_test_finger(CameraPulseTestKind.Finger, 72, 0.5);
    return function()
    {
        if (camera_pulse_get_state() != CameraPulseState.Beating && gp_ms() < 25000) return false;
        gp_log($"  beating after {gp_ms() / 1000} s");
        gp_same(camera_pulse_get_state(), CameraPulseState.Beating, "state");
        return true;
    };
}
function gp_beats()
{
    var _s = global.gp_state.s;
    var _states = gp_told().states; // a machine that stands still for a second starts it anew
    gp_ok(string_pos("23", _states) > 0 && string_char_at(_states, 1) == "2", $"hold still, then searching: {_states}");
    _s.phase = camera_pulse_get_phase(); _s.turns = 0; _s.low = 1; _s.high = -1;
    gp_listen();
    return function()
    {
        var _s = global.gp_state.s, _p = camera_pulse_get_phase(), _w = camera_pulse_get_wave();
        if (_p < 0 || _p >= 1) gp_ok(false, $"phase {_p}");
        if (_p < _s.phase - 0.5) _s.turns++;
        _s.phase = _p;
        _s.low = min(_s.low, _w);
        _s.high = max(_s.high, _w);
        if (gp_ms() < 10000) return false;
        var _i = camera_pulse_get_info(), _t = gp_told(), _e = global.gp_state.events, _web = os_browser != browser_not_a_browser;
        gp_log($"  {_i.bpm} beats a minute, quality {_i.quality}, {_t.beats} beats in 10 s, {_s.turns} turns of the phase, {_i.fps} pictures a second");
        gp_same(_t.states, "", "stays beating");
        gp_ok(abs(_i.bpm - 72) < 6, $"bpm {_i.bpm}");
        gp_same(camera_pulse_get_bpm(), _i.bpm, "get_bpm");
        gp_ok(_i.quality > 0.4 && _i.quality <= 1, $"quality {_i.quality}");
        gp_ok(_t.beats >= 10 && _t.beats <= 14, $"{_t.beats} beats");
        gp_ok(_s.turns >= 10 && _s.turns <= 15, $"{_s.turns} turns of the phase");
        gp_ok(_s.low < -0.7 && _s.high > 0.7, $"wave from {_s.low} to {_s.high}");
        gp_ok(_i.red > 190 && _i.green > 30 && _i.green < 45 && _i.blue < 30, $"colour {_i.red} {_i.green} {_i.blue}");
        gp_ok(_i.fps > (_web ? 5 : 20) && _i.fps < 35, $"fps {_i.fps}");
        gp_ok(_i.beats >= _t.beats, "beats in info");
        for (var _k = 0; _k < array_length(_e); _k++)
        {
            gp_ok(_e[_k].interval_ms == 0 || abs(_e[_k].interval_ms - 833) < 250, $"interval {_e[_k].interval_ms}");
            gp_ok(_e[_k].age_ms > 0 && _e[_k].age_ms < (_web ? 900 : 500), $"age {_e[_k].age_ms}");
        }
        return true;
    };
}
function gp_faster()
{
    camera_pulse_test_finger(CameraPulseTestKind.Finger, 110, 0.5);
    return function()
    {
        if ((camera_pulse_get_state() != CameraPulseState.Beating || abs(camera_pulse_get_bpm() - 110) > 7) && gp_ms() < 30000) return false;
        gp_log($"  110 found after {gp_ms() / 1000} s");
        gp_ok(abs(camera_pulse_get_bpm() - 110) <= 7, $"bpm {camera_pulse_get_bpm()}");
        return true;
    };
}
function gp_lifted()
{
    camera_pulse_test_finger(CameraPulseTestKind.Room, 72, 1);
    return function()
    {
        if (gp_ms() < 1200) return false;
        gp_listen();
        gp_same(camera_pulse_get_state(), CameraPulseState.NoFinger, "state");
        gp_ok(camera_pulse_get_bpm() == 0 && camera_pulse_get_phase() == 0 && camera_pulse_get_wave() == 0, "nothing left");
        return true;
    };
}
function gp_red()
{
    camera_pulse_test_finger(CameraPulseTestKind.RedThing, 72, 1);
    return function()
    {
        if (gp_ms() < 10000) return false;
        gp_same(camera_pulse_get_state(), CameraPulseState.Searching, "keeps searching");
        gp_same(gp_told().beats, 0, "beats");
        gp_ok(camera_pulse_get_info().state_seconds > 5 && camera_pulse_get_info().state_seconds < 12, $"state_seconds {camera_pulse_get_info().state_seconds}");
        return true;
    };
}
function gp_moving()
{
    gp_listen();
    camera_pulse_test_finger(CameraPulseTestKind.Moving, 72, 1);
    return function()
    {
        if (gp_ms() < 8000) return false;
        var _t = gp_told();
        gp_ok(string_pos("2", _t.states) > 0, $"hold still among {_t.states}");
        gp_ok(_t.beats <= 1, $"{_t.beats} beats");
        return true;
    };
}
function gp_restart()
{
    gp_listen();
    gp_code(camera_pulse_stop(), CameraPulseError.Ok, "stop");
    gp_same(camera_pulse_get_state(), CameraPulseState.Off, "off");
    gp_same(device_camera_get_open_count(), 1, "the camera stays open");
    gp_code(camera_pulse_start(global.gp_state.camera), CameraPulseError.Ok, "start");
    gp_code(camera_pulse_start(global.gp_state.camera), CameraPulseError.Ok, "start again");
    gp_code(camera_pulse_start(999), CameraPulseError.NoCamera, "start another");
    gp_same(camera_pulse_get_state(), CameraPulseState.Off, "which ends the first");
    gp_code(camera_pulse_start(global.gp_state.camera), CameraPulseError.Ok, "and once more");
    return function()
    {
        if (gp_ms() < 600) return false;
        var _t = gp_told();
        gp_ok(string_copy(_t.states, 1, 4) == "0111" && _t.ended == 1, $"states {_t.states}, ended {_t.ended}");
        gp_ok(camera_pulse_get_info().pictures > 2, "pictures come");
        return true;
    };
}
function gp_closed()
{
    gp_listen();
    device_camera_close(global.gp_state.camera);
    return function()
    {
        if (gp_told().ended == 0 && gp_ms() < 3000) return false;
        gp_same(gp_told().ended, 1, "ended");
        gp_ok(array_length(global.gp_state.events) > 0 && array_last(global.gp_state.events).message != "", "says why");
        gp_same(camera_pulse_get_state(), CameraPulseState.Off, "off");
        gp_code(camera_pulse_start(global.gp_state.camera), CameraPulseError.NoCamera, "a closed camera");
        camera_pulse_stop();
        return true;
    };
}
function gp_short()
{
    global.gp_state.events = [];
    camera_pulse_test_finger(CameraPulseTestKind.Finger, 90, 0.5);
    gp_same(camera_pulse_open(method({ list: global.gp_state.events }, function(_e) { array_push(list, _e); }), "ext:camera_pulse_test"), CameraPulseError.Ok, "open");
    gp_ok(camera_pulse_get_camera() > 0, "its camera");
    return function()
    {
        if (gp_told().beats < 3 && gp_ms() < 25000) return false;
        gp_ok(gp_told().beats >= 3, "beats");
        gp_ok(abs(camera_pulse_get_bpm() - 90) < 9, $"bpm {camera_pulse_get_bpm()}");
        camera_pulse_close();
        camera_pulse_close();
        gp_same(camera_pulse_get_camera(), -1, "no camera");
        gp_same(camera_pulse_get_state(), CameraPulseState.Off, "off");
        gp_same(device_camera_get_open_count(), 0, "cameras open");
        return true;
    };
}
function gp_missing()
{
    global.gp_state.events = [];
    camera_pulse_open(method({ list: global.gp_state.events }, function(_e) { array_push(list, _e); }), "ext:nobody");
    return function()
    {
        if (array_length(global.gp_state.events) == 0 && gp_ms() < 3000) return false;
        gp_same(gp_told().ended, 1, "ended");
        gp_ok(array_length(global.gp_state.events) == 1 && global.gp_state.events[0].message != "", "says why");
        gp_same(camera_pulse_get_camera(), -1, "no camera");
        gp_same(device_camera_get_open_count(), 0, "cameras open");
        return true;
    };
}
function gp_shutdown()
{
    camera_pulse_shutdown();
    camera_pulse_shutdown();
    gp_same(camera_pulse_get_state(), CameraPulseState.Off, "off");
    var _list = device_camera_get_devices(), _found = false;
    for (var _i = 0; _i < array_length(_list); _i++) if (_list[_i].id == "ext:camera_pulse_test") _found = true;
    gp_ok(!_found, "the test camera is gone");
    // and everything once more from the beginning
    global.gp_state.events = [];
    camera_pulse_test_finger(CameraPulseTestKind.Finger, 80, 0.5);
    gp_code(camera_pulse_test_camera(true), CameraPulseError.Ok, "test camera");
    camera_pulse_open(method({ list: global.gp_state.events }, function(_e) { array_push(list, _e); }), "ext:camera_pulse_test");
    return function()
    {
        if (gp_told().beats < 2 && gp_ms() < 20000) return false;
        var _i = camera_pulse_get_info();
        gp_ok(_i.red > 190 && _i.state == CameraPulseState.Beating && abs(_i.bpm - 80) < 9, $"again: state {_i.state}, {_i.bpm} beats a minute, red {_i.red}");
        gp_ok(_i.state_seconds < 5, $"state_seconds {_i.state_seconds}");
        camera_pulse_close();
        camera_pulse_shutdown();
        gp_same(device_camera_get_open_count(), 0, "cameras open");
        return true;
    };
}

// ------------------------------------------------------------------------------------------------ with a person

#macro GCP_REAL_SECONDS 90 // how long the real camera measures
#macro GCP_REAL_ASK 180    // how long to wait for the answer to the camera question

/// The run on a real phone with a person (DEMO_REAL, or GMCAMERAPULSE_REAL=1): asks for the camera, then measures and writes
/// every 2 seconds only the BPM and the quality to gmcamerapulse_real_log.txt. Nothing of the picture is kept or sent.
/// "Don't allow" or no answer ends it cleanly with RESULT=DENIED or RESULT=NOANSWER.
function GcpReal() constructor
{
    lines = [];
    stage = "ask"; // ask, open (obj_gcp_app opens the pulse page), measure, done
    answer = undefined;
    since = current_time;
    next = 0;
    bpms = [];
    ended = "";
    static say = function(_text, _result = "")
    {
        array_push(lines, _text);
        show_debug_message("GCP: real " + _text + (_result == "" ? "" : " RESULT=" + _result));
        var _all = "";
        for (var _i = 0; _i < array_length(lines); _i++) _all += lines[_i] + "\n";
        var _f = file_text_open_write("gmcamerapulse_real_log.txt");
        file_text_write_string(_f, _all + (_result == "" ? "" : "RESULT=" + _result + "\n"));
        file_text_close(_f);
    };
    static finish = function(_result)
    {
        stage = "done";
        camera_pulse_close();
        var _n = array_length(bpms), _median = 0;
        if (_n > 0) { array_sort(bpms, true); _median = bpms[_n div 2]; }
        say($"{_n} readings with a BPM, median {_median}", _result);
    };
    /// @returns {Bool} true when it has ended
    static step = function()
    {
        var _s = (current_time - since) / 1000;
        switch (stage)
        {
            case "ask":
                if (is_undefined(answer)) { if (_s > GCP_REAL_ASK) finish("NOANSWER"); return stage == "done"; }
                var _names = ["not determined", "denied", "restricted", "granted"], _p = answer.permission;
                say($"camera permission: {is_numeric(_p) && _p >= 0 && _p < 4 ? _names[_p] : string(_p)} {answer.message}");
                if (!answer.success || _p != DeviceCameraPermission.Granted) { finish("DENIED"); return true; }
                stage = "open";
                since = current_time;
                return false;
            case "measure":
                if (ended != "") { say("the camera ended: " + ended); finish("FAIL"); return true; }
                if (_s < next) return false;
                next += 2;
                var _i = camera_pulse_get_info(), _bpm = _i.state == CameraPulseState.Beating ? round(_i.bpm) : 0;
                if (_bpm > 0) array_push(bpms, _bpm);
                say($"t={round(_s)}s bpm={_bpm} quality={string_format(_i.quality, 1, 2)}");
                if (_s >= GCP_REAL_SECONDS) { finish(array_length(bpms) >= 5 ? "PASS" : "NOREADING"); return true; }
                return false;
        }
        return stage == "done";
    };
    say($"GMCameraPulse {camera_pulse_get_version()} on os {os_type}: asking for the camera");
    if (device_camera_request_permission(method(self, function(_r) { answer = _r; })) != DeviceCameraError.Ok) { say("could not ask: " + device_camera_last_error()); finish("FAIL"); }
}
