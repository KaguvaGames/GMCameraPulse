if (person != undefined)
{
    if (person.stage == "open")
    {
        open_page(1);
        person.stage = "measure"; // the pulse page opens the back camera and its light; its Ended message ends the run
    }
    if (scene != undefined) { scene.step(); if (scene.pulse.error != "" && person.ended == "") person.ended = scene.pulse.error; }
    if (person.step() && person.stage == "done")
    {
        if (scene != undefined) scene.clean();
        scene = undefined;
        person.stage = "over";
        game_end();
    }
    exit;
}
if (page == 2) gp_step();
else if (turn < 0 && autotest) { frames++; if (frames > 30) { turn = 0; frames = 0; open_page(order[0]); } exit; } // let the window appear
else if (scene != undefined) scene.step();

if (!autotest)
{
    if (mouse_check_button_pressed(mb_left) && device_mouse_y_to_gui(0) < 60) open_page(clamp(device_mouse_x_to_gui(0) div (DEMO_W / 3), 0, 2));
    exit;
}

// the autotest: each page for a while, and a picture of it
frames++;
if (page == 2 && !global.gp_state.done) { frames = 0; exit; }
if (page == 0 && frames == 1) scene.auto = true;
// the drum is played to its end, and some of the wave is drawn, before the picture
if (frames == 61 && waited < 2400 && (page == 0 ? scene.state != "result" : page == 1 && (camera_pulse_get_bpm() == 0 || waited < 600))) { waited++; frames = 60; }
if (frames == 70 && page == 0) { gp_log($"  the drum: {scene.state}, {scene.together} of 100"); gp_ok(scene.state == "result" && scene.together > 80, "the drum was played"); }
if (frames == 70 && page == 1) gp_ok(camera_pulse_get_bpm() > 0, "the pulse page beats");
if (frames == 75) shot = ["drum", "pulse", "tests"][page];
if (frames < 78 + (os_browser == browser_not_a_browser ? 0 : 90)) exit; // in a browser the picture is taken from outside, a little later
frames = 0;
waited = 0;
turn++;
if (turn < array_length(order)) { open_page(order[turn]); exit; }
var _t = global.gp_state, _text = $"GMCameraPulse {camera_pulse_get_version()}, on os {os_type}, browser {os_browser}\n", _result = _t.failed == 0 && _t.passed > 100 ? "PASS" : "FAIL";
for (var _i = 0; _i < array_length(_t.lines); _i++) _text += _t.lines[_i] + "\n";
write_log(_text + $"{_t.passed} passed, {_t.failed} failed\nRESULT={_result}\n");
show_debug_message($"GCP: {_t.passed} passed, {_t.failed} failed RESULT={_result}");
turn = 0;
autotest = false;
open_page(1);
if (os_browser == browser_not_a_browser) game_end();
