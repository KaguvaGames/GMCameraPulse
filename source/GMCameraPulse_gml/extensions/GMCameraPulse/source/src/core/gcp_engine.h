// What runs in the game: the detector, fed by the platform's picture reader, and the news for GML.
#pragma once
#include "gcp_detector.h"
#include <functional>
#include <mutex>
#include <string>

namespace gcp {
enum Error { Ok = 0, NotSupported = -1, InvalidArgument = -2, NoCamera = -3, Failed = -4 };
enum EventType { StateChanged = 0, BeatEvent = 1, Ended = 2 };
struct Event { int type; int state; double bpm, interval_ms, age_ms; };
struct Info { int state = 0, camera = 0, beats = 0, pictures = 0; double bpm = 0, quality = 0, state_seconds = 0, fps = 0, r = 0, g = 0, b = 0; };

class Engine {
public:
    static Engine& get();
    int start(int camera);
    int stop();
    void shutdown();
    void listen(std::function<void(const Event&)> f);
    Info info();
    double phase();
    double wave();
    std::string last_error();
    int fail(int code, const std::string& why);
    int test_camera(bool on);
    int test_finger(int kind, double bpm, double noise);

    // from the reader. turn: what reader_start got; pictures of an older one are dropped
    void picture(int turn, const Sample& s);
    void silence(int turn);     // none for a second
    void lost(int turn);        // the camera is closed
    // from the test camera: the colour to show now
    Sample test_sample(double t);

private:
    void news(State before);
    void tell(const Event& e);
    std::mutex m;         // everything below
    std::mutex starting;  // start, stop and the test camera, one at a time
    Detector d;
    FakeFinger fake{Finger, 72, 1};
    std::function<void(const Event&)> callback;
    std::string error;
    Info i;
    bool on = false, fake_on = false;
    int turn = 0;
    double offset = 0, last_t = 0, fps_t = 0; // our clock minus the pictures'
    int fps_n = 0;
};

double clock_seconds(); // only goes forward

// The platform's side: gcp_native.cpp (all but browsers) or gcp_web.cpp
int reader_start(int camera, int turn, std::string& why);
void reader_stop();             // returns when no picture comes any more
bool reader_supported();
int fake_camera_start(std::string& why);
void fake_camera_stop();

// The made-up fingertip as a picture of 64 x 48, with the fractions of the colour spread over the pixels
constexpr int kFakeW = 64, kFakeH = 48;
void paint_rgba(const Sample& s, std::uint8_t* out);
void paint_nv12(const Sample& s, std::uint8_t* out); // video range, BT.709
} // namespace gcp
