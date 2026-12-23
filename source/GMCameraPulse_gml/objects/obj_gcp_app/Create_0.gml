/// The demo's controller: shows one page at a time, and runs the autotest
names = ["Inner drum", "The pulse", "Tests"];
page = -1;
scene = undefined;
draw_set_font(-1);
draw_set_circle_precision(48);
display_set_gui_size(DEMO_W, DEMO_H);
if (os_browser == browser_not_a_browser && os_type != os_android && os_type != os_ios) window_set_size(DEMO_W, DEMO_H);

// Unattended run: GMCAMERAPULSE_AUTOTEST=1, the argument -autotest, or ?autotest=1 in a browser. Tests, then pictures of every page,
// then the log file, and the game ends
autotest = DEMO_AUTOTEST || (os_browser == browser_not_a_browser && environment_get_variable("GMCAMERAPULSE_AUTOTEST") != "");
for (var _i = 0; _i <= parameter_count(); _i++) if (string_pos("autotest", parameter_string(_i)) > 0) autotest = true;
// With a person and the real camera (see GcpReal): DEMO_REAL in a phone build, or GMCAMERAPULSE_REAL=1
person = undefined;
if (!autotest && os_browser == browser_not_a_browser && (DEMO_REAL || environment_get_variable("GMCAMERAPULSE_REAL") != "")) person = new GcpReal();
global.gcp_made_up = autotest; // an autotest never opens a real camera
order = [2, 0, 1];
turn = -1;
frames = 0;
shot = "";
waited = 0;

open_page = function(_page)
{
    if (scene != undefined) scene.clean();
    scene = undefined;
    page = _page;
    switch (_page)
    {
        case 0: scene = new DemoDrum(); break;
        case 1: scene = new DemoWave(); break;
        case 2: gp_start(); break;
    }
};

write_log = function(_text)
{
    if (os_browser != browser_not_a_browser) return;
    var _f = file_text_open_write("gmcamerapulse_autotest_log.txt");
    file_text_write_string(_f, _text);
    file_text_close(_f);
};
if (autotest) exception_unhandled_handler(function(_e)
{
    show_debug_message($"GCP: exception {_e.longMessage}");
    var _text = "";
    if (variable_global_exists("gp_state")) for (var _i = 0; _i < array_length(global.gp_state.lines); _i++) _text += global.gp_state.lines[_i] + "\n";
    write_log($"{_text}{_e.longMessage}\nRESULT=FAIL\n");
    return 1;
});
else if (person == undefined) open_page(0);
