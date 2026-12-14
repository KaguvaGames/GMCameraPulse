// Browsers: tools/web/browser.js gets GMCamera's pictures from the page and hands their pixels over here.
#include "../core/gcp_engine.h"
#include <emscripten/emscripten.h>

// from tools/web/browser.js, by tools/web/bridge.js
#define FROM_PAGE(name) __attribute__((import_module("env"), import_name(#name))) int name
extern "C" {
FROM_PAGE(gcp_js_supported)();
FROM_PAGE(gcp_js_open)(int camera);
FROM_PAGE(gcp_js_fake)(int on);
}
namespace gcp {
namespace {
int g_camera = 0, g_turn = 0;
bool g_reading = false;
constexpr int kMost = 96 * 96;
std::uint8_t g_pixels[kMost * 4];
} // namespace
bool reader_supported() { return gcp_js_supported() != 0; }
int reader_start(int camera, int turn, std::string& why) {
    if (!gcp_js_open(camera)) { why = "not an open camera: device_camera_open first"; return NoCamera; }
    g_camera = camera;
    g_turn = turn;
    g_reading = true;
    return Ok;
}
void reader_stop() { g_reading = false; }
int fake_camera_start(std::string& why) {
    if (gcp_js_fake(1)) return Ok;
    why = "GMCamera did not take the made-up camera";
    return Failed;
}
void fake_camera_stop() { gcp_js_fake(0); }
} // namespace gcp

using namespace gcp;
extern "C" {
// The camera to read, 0 = none
EMSCRIPTEN_KEEPALIVE int gcp_web_camera() { return g_reading ? g_camera : 0; }
// RGBA pixels: a picture on its way in (at most 96 x 96), or the made-up one on its way out (64 x 48)
EMSCRIPTEN_KEEPALIVE std::uint8_t* gcp_web_pixels() { return g_pixels; }
EMSCRIPTEN_KEEPALIVE void gcp_web_picture(int width, int height, double seconds) {
    if (width < 8 || height < 8 || width * height > kMost) return;
    Picture p{};
    p.width = width; p.height = height;
    p.planes[0] = g_pixels;
    p.strides[0] = width * 4;
    Sample s = measure(p);
    s.t = seconds;
    Engine::get().picture(g_turn, s);
}
EMSCRIPTEN_KEEPALIVE void gcp_web_silence() { Engine::get().silence(g_turn); }
EMSCRIPTEN_KEEPALIVE void gcp_web_lost() { g_reading = false; Engine::get().lost(g_turn); }
EMSCRIPTEN_KEEPALIVE void gcp_web_paint(double seconds) { paint_rgba(Engine::get().test_sample(seconds), g_pixels); }
}
