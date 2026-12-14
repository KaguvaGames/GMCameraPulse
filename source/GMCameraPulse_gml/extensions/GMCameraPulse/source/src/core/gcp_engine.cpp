#include "gcp_engine.h"
#include <algorithm>
#include <chrono>
#include <cmath>

namespace gcp {
double clock_seconds() { return std::chrono::duration<double>(std::chrono::steady_clock::now().time_since_epoch()).count(); }

Engine& Engine::get() {
    static Engine* e = new Engine(); // never destroyed: a reader thread may outlive the game's last frame
    return *e;
}
int Engine::fail(int code, const std::string& why) { std::lock_guard<std::mutex> g(m); error = why; return code; }
std::string Engine::last_error() { std::lock_guard<std::mutex> g(m); return error; }
void Engine::listen(std::function<void(const Event&)> f) { std::lock_guard<std::mutex> g(m); callback = std::move(f); }
void Engine::tell(const Event& e) { if (callback) callback(e); }

int Engine::start(int camera) {
    std::lock_guard<std::mutex> s(starting);
    if (!reader_supported()) return fail(NotSupported, "GMCamera is not in this game");
    reader_stop();
    int mine;
    {
        std::lock_guard<std::mutex> g(m);
        mine = ++turn;
        d.reset();
        i = Info();
        i.camera = camera;
        offset = 1e18;
        fps_n = 0;
        error.clear();
    }
    std::string why;
    const int code = reader_start(camera, mine, why);
    std::lock_guard<std::mutex> g(m);
    if (code) {
        error = why;
        if (on) { on = false; tell({Ended, Off, 0, 0, 0}); } // the one that ran before is over
        i = Info();
        return code;
    }
    on = true;
    tell({StateChanged, NoFinger, 0, 0, 0});
    return Ok;
}

int Engine::stop() {
    std::lock_guard<std::mutex> s(starting);
    reader_stop();
    std::lock_guard<std::mutex> g(m);
    error.clear();
    if (on) tell({StateChanged, Off, 0, 0, 0});
    on = false;
    ++turn;
    i = Info();
    return Ok;
}

void Engine::shutdown() {
    listen(nullptr);
    stop();
    test_camera(false);
}

void Engine::news(State before) {
    const double age = std::max(0.0, clock_seconds() - offset);
    for (const Beat& b : d.take_beats()) {
        ++i.beats;
        tell({BeatEvent, Beating, d.bpm(), b.interval * 1000, (age - b.t) * 1000});
    }
    if (d.state() != before) tell({StateChanged, d.state(), d.bpm(), 0, 0});
}

void Engine::picture(int t, const Sample& s) {
    std::lock_guard<std::mutex> g(m);
    if (t != turn) return;
    // the quickest picture so far tells how the camera's clock stands to ours
    const double o = clock_seconds() - s.t;
    if (o < offset || s.t < last_t) offset = o;
    last_t = s.t;
    ++i.pictures;
    i.r = s.r; i.g = s.g; i.b = s.b;
    if (fps_n++ == 0) fps_t = s.t;
    else if (s.t - fps_t >= 1) { i.fps = (fps_n - 1) / (s.t - fps_t); fps_n = 1; fps_t = s.t; }
    const State before = d.state();
    d.add(s);
    news(before);
}
void Engine::silence(int t) {
    std::lock_guard<std::mutex> g(m);
    if (t != turn) return;
    const State before = d.state();
    d.silence();
    i.fps = 0;
    fps_n = 0;
    news(before);
}
void Engine::lost(int t) {
    std::lock_guard<std::mutex> g(m);
    if (t != turn || !on) return;
    on = false;
    i = Info();
    tell({Ended, Off, 0, 0, 0});
}

Info Engine::info() {
    std::lock_guard<std::mutex> g(m);
    Info r = i;
    if (!on) return r;
    r.state = d.state();
    r.bpm = d.bpm();
    r.quality = d.quality();
    r.state_seconds = d.in_state();
    return r;
}
double Engine::wave() { std::lock_guard<std::mutex> g(m); return on ? d.wave() : 0; }
double Engine::phase() {
    std::lock_guard<std::mutex> g(m);
    if (!on || d.state() != Beating || d.last_beat() < 0) return 0;
    const double p = (clock_seconds() - offset - d.last_beat()) / d.beat_period();
    return p - std::floor(p);
}

int Engine::test_camera(bool want) {
    std::lock_guard<std::mutex> s(starting);
    if (!want) { if (fake_on) fake_camera_stop(); fake_on = false; return fail(Ok, ""); }
    if (fake_on) return fail(Ok, "");
    if (!reader_supported()) return fail(NotSupported, "GMCamera is not in this game");
    std::string why;
    const int code = fake_camera_start(why);
    fake_on = code == Ok;
    return fail(code, why);
}
int Engine::test_finger(int kind, double bpm, double noise) {
    if (kind < 0 || kind > 3) return fail(InvalidArgument, "kind is a CameraPulseTestKind");
    if (!(bpm >= 30 && bpm <= 220)) return fail(InvalidArgument, "bpm goes from 30 to 220");
    if (!(noise >= 0 && noise <= 20)) return fail(InvalidArgument, "noise goes from 0 to 20");
    std::lock_guard<std::mutex> g(m);
    fake.change(kind, bpm, noise);
    error.clear();
    return Ok;
}
Sample Engine::test_sample(double t) { std::lock_guard<std::mutex> g(m); return fake.at(t); }

namespace {
// Pixels are whole numbers: v becomes a mix of the two nearest ones, in the right shares
struct Dither {
    unsigned n = 0;
    std::uint8_t operator()(double v) {
        n = (n + 1597) % 2584; // steps through all shares evenly
        return static_cast<std::uint8_t>(std::clamp(std::floor(v + n / 2584.0), 0.0, 255.0));
    }
};
} // namespace
void paint_rgba(const Sample& s, std::uint8_t* out) {
    Dither r, g, b;
    for (int k = 0; k < kFakeW * kFakeH; ++k, out += 4) { out[0] = r(s.r); out[1] = g(s.g); out[2] = b(s.b); out[3] = 255; }
}
void paint_nv12(const Sample& s, std::uint8_t* out) {
    const double y = 0.2126 * s.r + 0.7152 * s.g + 0.0722 * s.b, u = (s.b - y) / 1.8556, v = (s.r - y) / 1.5748;
    Dither a, b, c;
    for (int k = 0; k < kFakeW * kFakeH; ++k) *out++ = a(16 + y * 219 / 255);
    for (int k = 0; k < kFakeW * kFakeH / 4; ++k) { *out++ = b(128 + u * 224 / 255); *out++ = c(128 + v * 224 / 255); }
}
} // namespace gcp
