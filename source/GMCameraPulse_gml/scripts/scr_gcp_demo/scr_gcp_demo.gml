// The demo's pages: Inner drum, a tiny game with the player's heartbeat, and the pulse as it comes in. obj_gcp_app shows one at a time.

#macro DEMO_W 1280
#macro DEMO_H 720
#macro DEMO_AUTOTEST false // the build scripts turn it on for phones, which have no environment variables
#macro DEMO_REAL false     // the same for the run with a person and the real camera (gcp_apk.ps1 -Real)
#macro DEMO_BACK #101821
#macro DEMO_PANEL #1f2833
#macro DEMO_TEXT #dce6f0
#macro DEMO_SOFT #8fa3b8
#macro DEMO_HOT #ff6b6b
#macro DEMO_GOOD #81c995

function demo_text(_x, _y, _text, _color = DEMO_TEXT, _scale = 1, _align = fa_left)
{
    draw_set_halign(_align);
    draw_text_transformed_color(_x, _y, _text, _scale, _scale, 0, _color, _color, _color, _color, 1);
    draw_set_halign(fa_left);
}
function demo_box(_x, _y, _w, _h, _color)
{
    draw_set_color(_color);
    draw_roundrect_ext(_x, _y, _x + _w, _y + _h, 14, 14, false);
    draw_set_color(c_white);
}
/// A button on the screen: true when it was clicked or touched just now
function demo_click(_x, _y, _w, _h, _text, _on = true)
{
    var _over = _on && point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _x, _y, _x + _w, _y + _h);
    demo_box(_x, _y, _w, _h, _over && mouse_check_button(mb_left) ? #3f5f80 : #2b3b4d);
    demo_text(_x + _w / 2, _y + _h / 2 - 13, _text, _on ? DEMO_TEXT : #566577, 1.6, fa_center);
    return _over && mouse_check_button_pressed(mb_left);
}
/// A heart, size 1 = about 200 wide
function demo_heart(_x, _y, _size, _color)
{
    draw_set_color(_color);
    draw_primitive_begin(pr_trianglefan);
    draw_vertex(_x, _y);
    for (var _i = 0; _i <= 48; _i++)
    {
        var _a = _i / 48 * 2 * pi, _s = sin(_a);
        draw_vertex(_x + 6.2 * _size * 16 * _s * _s * _s, _y - 6.2 * _size * (13 * cos(_a) - 5 * cos(2 * _a) - 2 * cos(3 * _a) - cos(4 * _a)));
    }
    draw_primitive_end();
    draw_set_color(c_white);
}
/// What the player should do now
function demo_advice(_state, _seconds)
{
    switch (_state)
    {
        case CameraPulseState.NoFinger: return "Put a fingertip softly over the back camera and its light";
        case CameraPulseState.HoldStill: return "Hold still";
        case CameraPulseState.Searching: return _seconds < 10 ? "Looking for your pulse..." : "Press more softly, and keep the hand on a table";
        case CameraPulseState.Beating: return "";
    }
    return "";
}
/// The pulse for a page: the phone's camera, or a made-up fingertip on computers, so that the pages work there too
function DemoPulse() constructor
{
    beat = 0; // 1 at a beat, then fading
    beats = 0;
    error = "";
    phone = (os_type == os_android || os_type == os_ios) && !global.gcp_made_up;
    if (!phone)
    {
        camera_pulse_test_finger(CameraPulseTestKind.Finger, 72, 1);
        camera_pulse_test_camera(true);
    }
    static open = function()
    {
        error = "";
        camera_pulse_open(function(_event)
        {
            if (_event.type == CameraPulseEventType.Beat) { beat = 1; beats++; }
            else if (_event.type == CameraPulseEventType.Ended) error = _event.message;
        }, phone ? "" : "ext:camera_pulse_test");
    };
    static step = function() { beat *= 0.88; };
    static clean = function() { camera_pulse_close(); camera_pulse_test_camera(false); };
    static hint = function()
    {
        if (error != "") return error;
        var _i = camera_pulse_get_info();
        return demo_advice(_i.state, _i.state_seconds);
    };
    open();
}

// ------------------------------------------------------------------------------------------------ Inner drum

#macro DRUM_FEEL 8  // beats to feel
#macro DRUM_TAPS 10 // beats to drum

/// Feel your heart for a few beats, then it hides: drum on in its time. The taps are compared with the beats that really came
function DemoDrum() constructor
{
    pulse = new DemoPulse();
    state = "feel"; // feel, drum, result
    first = 0;
    taps = [];
    together = -1;
    best = 0;
    ring = 0;
    auto = false; // the autotest drums by itself

    static again = function() { state = "feel"; first = pulse.beats; taps = []; };
    /// How steadily the taps stay at one place of the beat, 0 to 100. Where that place is doesn't matter: cameras are a little late
    static judge = function()
    {
        var _c = 0, _s = 0, _n = array_length(taps);
        for (var _i = 0; _i < _n; _i++) { _c += cos(taps[_i] * 2 * pi); _s += sin(taps[_i] * 2 * pi); }
        return round(100 * point_distance(0, 0, _c, _s) / _n);
    };
    static step = function()
    {
        pulse.step();
        ring *= 0.9;
        if (camera_pulse_get_state() != CameraPulseState.Beating)
        {
            if (state != "result") { state = "feel"; first = pulse.beats; taps = []; } // nothing is lost: it begins again
            return;
        }
        var _tap = auto ? pulse.beat == 1 * 0.88 : mouse_check_button_pressed(mb_left) && device_mouse_y_to_gui(0) > 60;
        switch (state)
        {
            case "feel":
                if (pulse.beats - first >= DRUM_FEEL) state = "drum";
                break;
            case "drum":
                if (!_tap) break;
                array_push(taps, camera_pulse_get_phase());
                ring = 1;
                if (array_length(taps) < DRUM_TAPS) break;
                together = judge();
                best = max(best, together);
                state = "result";
                break;
            case "result":
                if (_tap && !auto) again();
                break;
        }
    };
    static draw = function()
    {
        var _x = DEMO_W / 2, _hint = state == "result" ? "" : pulse.hint();
        if (_hint != "")
        {
            demo_heart(_x, 280, 0.8, #3a2a35);
            demo_text(_x, 480, _hint, DEMO_TEXT, 2, fa_center);
        }
        else switch (state)
        {
            case "feel":
                demo_heart(_x, 280, 0.9 + 0.25 * pulse.beat, merge_color(#8a3b48, DEMO_HOT, pulse.beat));
                demo_text(_x, 480, "This is your heart. Feel its time...", DEMO_TEXT, 2, fa_center);
                break;
            case "drum":
                demo_box(_x - 130, 180, 260, 200, merge_color(#4a3424, #d9a066, ring));
                demo_text(_x, 480, "Now it hides. Tap the drum in its time", DEMO_TEXT, 2, fa_center);
                for (var _i = 0; _i < DRUM_TAPS; _i++) draw_circle_color(_x + (_i - (DRUM_TAPS - 1) / 2) * 40, 560, 9, _i < array_length(taps) ? DEMO_HOT : #33414f, _i < array_length(taps) ? DEMO_HOT : #33414f, false);
                break;
            case "result":
                demo_heart(_x, 260, 0.9 + 0.25 * pulse.beat, DEMO_HOT);
                demo_text(_x, 420, $"{together} of 100 together with your heart", DEMO_TEXT, 2.4, fa_center);
                demo_text(_x, 490, together >= 90 ? "One and the same!" : (together >= 60 ? "Close. Once more?" : "Two drummers, two songs. Once more?"), DEMO_GOOD, 2, fa_center);
                demo_text(_x, 550, $"Best {best}. Tap to play again", DEMO_SOFT, 1.6, fa_center);
                break;
        }
        demo_text(_x, 650, "Only a game, not a medical device. Nothing is kept or sent.", DEMO_SOFT, 1.4, fa_center);
    };
    static clean = function() { pulse.clean(); };
}

// ------------------------------------------------------------------------------------------------ The pulse

/// The wave, the numbers, and buttons for what the made-up camera sees
function DemoWave() constructor
{
    pulse = new DemoPulse();
    wave = array_create(240, 0);
    marks = array_create(240, 0);
    static step = function()
    {
        array_delete(wave, 0, 1);
        array_push(wave, camera_pulse_get_wave());
        array_delete(marks, 0, 1);
        array_push(marks, pulse.beat == 1);
        pulse.step();
    };
    static draw = function()
    {
        var _i = camera_pulse_get_info(), _names = ["off", "no finger", "hold still", "searching", "beating"];
        demo_box(40, 80, 800, 260, DEMO_PANEL);
        for (var _k = 1; _k < 240; _k++)
        {
            if (marks[_k]) { draw_set_color(#5a3340); draw_line_width(60 + _k * 3.2, 90, 60 + _k * 3.2, 330, 3); }
            draw_set_color(DEMO_HOT);
            draw_line_width(60 + (_k - 1) * 3.2, 210 - wave[_k - 1] * 100, 60 + _k * 3.2, 210 - wave[_k] * 100, 3);
        }
        draw_set_color(c_white);
        demo_heart(1050, 190, 0.6 + 0.2 * pulse.beat, merge_color(#8a3b48, DEMO_HOT, pulse.beat));
        demo_text(1050, 300, _i.bpm > 0 ? string(round(_i.bpm)) : "--", DEMO_TEXT, 3, fa_center);
        demo_text(40, 365, pulse.hint(), DEMO_TEXT, 1.8);
        demo_text(40, 420, $"{_names[_i.state]} for {floor(_i.state_seconds)} s   quality {round(_i.quality * 100)}%   beats {_i.beats}   pictures {_i.pictures}, {round(_i.fps)} a second   colour {round(_i.red)} {round(_i.green)} {round(_i.blue)}", DEMO_SOFT, 1.3);
        demo_text(40, 650, "Beats per minute for play, not for health. Nothing is kept or sent.", DEMO_SOFT, 1.4);
        if (pulse.phone) return;
        demo_text(40, 470, "No finger on this camera: a made-up one stands in.", DEMO_SOFT, 1.4);
        if (demo_click(40, 520, 180, 70, "Calm, 60")) camera_pulse_test_finger(CameraPulseTestKind.Finger, 60, 1);
        if (demo_click(240, 520, 180, 70, "Fast, 140")) camera_pulse_test_finger(CameraPulseTestKind.Finger, 140, 1);
        if (demo_click(440, 520, 180, 70, "Moving")) camera_pulse_test_finger(CameraPulseTestKind.Moving, 72, 1);
        if (demo_click(640, 520, 180, 70, "No finger")) camera_pulse_test_finger(CameraPulseTestKind.Room, 72, 1);
        if (demo_click(840, 520, 180, 70, "Red thing")) camera_pulse_test_finger(CameraPulseTestKind.RedThing, 72, 1);
    };
    static clean = function() { pulse.clean(); };
}
