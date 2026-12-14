// GMCameraPulse extension: the GML functions (declarations generated from spec.gmidl in code_gen/native). The work is in src/core.
#include "GMCameraPulse_native.h"
#include "gcp_engine.h"

using gcp::Engine;
using State = gm_enums::CameraPulseState;

std::string camera_pulse_get_version() { return "1.0.0"; }
bool camera_pulse_is_supported() { return gcp::reader_supported(); }
std::string camera_pulse_last_error() { return Engine::get().last_error(); }

void camera_pulse_set_callback(const gm::wire::GMFunction& callback) {
    Engine::get().listen([cb = callback](const gcp::Event& e) {
        gm_structs::CameraPulseEvent g{};
        g.type = static_cast<gm_enums::CameraPulseEventType>(e.type);
        g.state = static_cast<State>(e.state);
        g.bpm = e.bpm;
        g.interval_ms = e.interval_ms;
        g.age_ms = e.age_ms;
        if (e.type == gcp::Ended) g.message = "the camera was closed";
        cb.call(g);
    });
}
void camera_pulse_clear_callback() { Engine::get().listen(nullptr); }

std::int32_t camera_pulse_start(std::int32_t camera) { return Engine::get().start(camera); }
std::int32_t camera_pulse_stop() { return Engine::get().stop(); }
std::int32_t camera_pulse_get_state() { return Engine::get().info().state; }
double camera_pulse_get_bpm() { return Engine::get().info().bpm; }
double camera_pulse_get_phase() { return Engine::get().phase(); }
double camera_pulse_get_wave() { return Engine::get().wave(); }
gm_structs::CameraPulseInfo camera_pulse_get_info() {
    const gcp::Info i = Engine::get().info();
    gm_structs::CameraPulseInfo g{};
    g.state = static_cast<State>(i.state);
    g.camera = i.camera;
    g.bpm = i.bpm;
    g.quality = i.quality;
    g.state_seconds = i.state_seconds;
    g.beats = i.beats;
    g.pictures = i.pictures;
    g.fps = i.fps;
    g.red = i.r;
    g.green = i.g;
    g.blue = i.b;
    return g;
}
void camera_pulse_shutdown() { Engine::get().shutdown(); }

std::int32_t camera_pulse_test_camera(bool on) { return Engine::get().test_camera(on); }
std::int32_t camera_pulse_test_finger(std::int32_t kind, double bpm, double noise) { return Engine::get().test_finger(kind, bpm, noise); }
gm_structs::CameraPulseTestResult camera_pulse_test_series(std::int32_t kind, double bpm, double noise, double seconds, double fps, std::int32_t seed) {
    gm_structs::CameraPulseTestResult g{};
    g.state = State::Off;
    g.first_beat = -1;
    if (kind < 0 || kind > 3 || !(bpm >= 30 && bpm <= 220) || !(noise >= 0 && noise <= 20) || !(seconds >= 1 && seconds <= 120) || !(fps >= 10 && fps <= 120)) {
        Engine::get().fail(gcp::InvalidArgument, "kind 0 to 3, bpm 30 to 220, noise 0 to 20, seconds 1 to 120, fps 10 to 120");
        return g;
    }
    Engine::get().fail(gcp::Ok, "");
    const gcp::SeriesResult r = gcp::run_series(kind, bpm, noise, seconds, fps, static_cast<unsigned>(seed));
    g.state = static_cast<State>(r.state);
    g.bpm = r.bpm;
    g.quality = r.quality;
    g.beats = r.beats;
    g.real_beats = r.real_beats;
    g.matched = r.matched;
    g.worst_bpm_error = r.worst_bpm_error;
    g.first_beat = r.first_beat;
    g.beating_share = r.beating_share;
    return g;
}
