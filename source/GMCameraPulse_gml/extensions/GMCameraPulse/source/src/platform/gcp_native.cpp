// Windows, macOS, Linux, Android, iOS: a thread that takes GMCamera's newest picture, without copying it.
#include "../../include/gmcamera_frame.h"
#include "../core/gcp_engine.h"
#include <algorithm>
#include <atomic>
#include <chrono>
#include <thread>

namespace gcp {
namespace {
const GMCameraFrameAPI* api() {
    static const GMCameraFrameAPI* a = nullptr;
    if (!a) a = gmcamera_find_frame_api(); // asked again until it is there: GMCamera may load later
    return a;
}
std::thread g_reader, g_fake;
std::atomic<bool> g_reading{false}, g_faking{false};
int g_source = 0;

void read(int camera, int turn) {
    std::uint64_t last = 0;
    int quiet = 0;
    while (g_reading) {
        GMCameraFrame f{};
        f.struct_size = sizeof f;
        const int code = api()->wait_frame(camera, last, 100, &f);
        if (code == GMCAMERA_OK) {
            quiet = 0;
            last = f.id;
            Picture p{};
            p.width = f.width; p.height = f.height;
            p.nv12 = f.format == GMCAMERA_FORMAT_NV12;
            p.bt709 = f.matrix == GMCAMERA_MATRIX_BT709;
            p.full_range = f.full_range != 0;
            for (int i = 0; i < 2; ++i) { p.planes[i] = f.planes[i]; p.strides[i] = f.strides[i]; }
            Sample s = measure(p);
            s.t = f.timestamp_ns * 1e-9;
            api()->release(&f);
            Engine::get().picture(turn, s);
        } else if (code == GMCAMERA_INVALID_CAMERA) {
            Engine::get().lost(turn);
            return;
        } else {
            if (++quiet == 10) Engine::get().silence(turn);
            if (code != GMCAMERA_TIMEOUT) std::this_thread::sleep_for(std::chrono::milliseconds(20)); // it did not wait by itself
        }
    }
}
void show() {
    using clock = std::chrono::steady_clock;
    std::vector<std::uint8_t> px(kFakeW * kFakeH * 3 / 2);
    const auto begin = clock::now();
    for (long n = 0; g_faking; ++n) {
        std::this_thread::sleep_until(begin + std::chrono::microseconds(n * 33333LL));
        const auto now = clock::now();
        paint_nv12(Engine::get().test_sample(std::chrono::duration<double>(now - begin).count()), px.data());
        GMCameraSourceFrame f{};
        f.struct_size = sizeof f;
        f.width = kFakeW; f.height = kFakeH;
        f.format = GMCAMERA_FORMAT_NV12;
        f.matrix = GMCAMERA_MATRIX_BT709;
        f.timestamp_ns = std::chrono::duration_cast<std::chrono::nanoseconds>(now.time_since_epoch()).count();
        f.planes[0] = px.data();
        f.planes[1] = px.data() + kFakeW * kFakeH;
        f.strides[0] = f.strides[1] = kFakeW;
        api()->source_push(g_source, &f);
    }
}
} // namespace

bool reader_supported() { return api() != nullptr; }
int reader_start(int camera, int turn, std::string& why) {
    std::int32_t open[32];
    const int n = std::min(32, static_cast<int>(api()->open_cameras(open, 32)));
    if (std::find(open, open + std::max(n, 0), camera) == open + std::max(n, 0)) { why = "not an open camera: device_camera_open first"; return NoCamera; }
    g_reading = true;
    g_reader = std::thread(read, camera, turn);
    return Ok;
}
void reader_stop() {
    g_reading = false;
    if (g_reader.joinable()) g_reader.join(); // at most a tenth of a second
}
int fake_camera_start(std::string& why) {
    g_source = api()->source_create("camera_pulse_test", "Made-up fingertip", GMCAMERA_FACING_BACK, kFakeW, kFakeH, 30);
    if (g_source <= 0) { why = "GMCamera did not take the made-up camera: " + std::to_string(g_source); return Failed; }
    g_faking = true;
    g_fake = std::thread(show);
    return Ok;
}
void fake_camera_stop() {
    g_faking = false;
    if (g_fake.joinable()) g_fake.join();
    api()->source_destroy(g_source);
}
} // namespace gcp
