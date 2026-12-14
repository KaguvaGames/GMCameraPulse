// The maths of GMCameraPulse: colours of a camera picture over time in, finger / hold still / beats out. No platform code, no threads.
#pragma once
#include <cstdint>
#include <vector>

namespace gcp {

// What one picture says
struct Sample {
    double t = 0;              // seconds, any clock that only goes forward
    double r = 0, g = 0, b = 0; // mean colour, 0-255
    double spread = 0;         // how differently red the parts of the picture are, 0-1: a finger covers all of it
};

enum State { Off = 0, NoFinger = 1, HoldStill = 2, Searching = 3, Beating = 4 };

struct Beat {
    double t;        // when the pulse rose fastest, in the samples' clock
    double interval; // seconds since the beat before, 0 for the first
};

class Detector {
public:
    void reset();
    void add(const Sample& s);
    void silence(); // no pictures come any more

    State state() const { return st; }
    double bpm() const { return st == Beating ? 60 / period : 0; }
    double quality() const { return st == Beating ? good : 0; }
    double wave() const { return st >= Searching ? level : 0; }
    double last_beat() const { return beat_at; }
    double beat_period() const { return period; }
    double in_state() const { return now - since; }
    std::vector<Beat> take_beats() { std::vector<Beat> b; b.swap(beats); return b; }

private:
    static constexpr int kRate = 50, kKeep = 8 * kRate; // the series is kept at 50 values a second, 8 seconds long
    struct Channel {
        std::vector<double> x; // how much light is swallowed: -log(brightness)
        double last = 0;
        bool usable = false;
    };
    void enter(State s);
    void restart(double t); // the series begins again
    void step();            // one more value in every channel
    void analyse();
    void beat(double t, double height);
    bool moved(const Channel& c) const;
    double estimate(const Channel& c, double& match) const;
    static bool finger(const Sample& s);

    State st = NoFinger;
    Channel ch[2]; // green, red
    int use = 0;
    double now = 0, since = 0, last_t = -1, finger_since = -1, finger_lost = -1, moved_at = -1, grid = 0;
    double period = 0, good = 0, level = 0, guess = 0, weak_since = -1;
    int agree = 0, until_analysis = 0;
    // beats: the steepest rise of the wave
    double slope_peak = 0, slope_peak_t = 0, usual = 0, beat_at = -1, slope1 = 0, small = 0, small_t = 0;
    bool rising = false;
    std::vector<Beat> beats;
};

// A made-up series, to test with: always the same for the same numbers
enum Kind { Room = 0, Finger = 1, RedThing = 2, Moving = 3 };
class FakeFinger {
public:
    FakeFinger(int kind, double bpm, double noise, unsigned seed = 1) : kind(kind), bpm(bpm), noise(noise), state(seed * 2654435761u + 1) {}
    Sample at(double t); // when t goes back the series begins again
    void change(int k, double b, double n) { kind = k; bpm = b; noise = n; }
    const std::vector<double>& truth() const { return beats; } // when its pulse rose fastest

private:
    double random();  // 0-1
    double bell();    // mean 0, deviation 1
    int kind;
    double bpm, noise;
    std::uint32_t state;
    double beat0 = -1, length = 1, shove = 0, shove_to = 0, next_shove = 3, last = 0;
    std::vector<double> beats;
};

// The mean colour and the spread of a picture. rows of NV12 or RGBA8
struct Picture {
    int width, height;
    bool nv12, bt709, full_range;
    const std::uint8_t* planes[2];
    int strides[2];
};
Sample measure(const Picture& p);

struct SeriesResult {
    int state = 0, beats = 0, real_beats = 0, matched = 0;
    double bpm = 0, quality = 0, worst_bpm_error = 0, first_beat = -1, worst_late_ms = 0, beating_share = 0;
};
SeriesResult run_series(int kind, double bpm, double noise, double seconds, double fps, unsigned seed = 1);

} // namespace gcp
