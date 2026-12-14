// The maths alone, on made-up series: g++ -std=c++17 -O2 -I<src/core> test_detector.cpp gcp_detector.cpp && ./a.out
#include "gcp_detector.h"
#include <cstdio>
#include <cmath>
using namespace gcp;
int main() {
    int bad = 0, n = 0, hard = 0; // hard: twice the noise of a phone, where missing some series is all right
    double late = 0, slowest = 0;
    auto show = [&](const char* w, double bpm, double noise, double fps, unsigned seed, const SeriesResult& r) {
        printf("%-9s bpm %3.0f noise %.1f fps %2.0f seed %u: state %d bpm %6.1f q %.2f err %5.1f beats %d/%d matched %d first %.1f late %.0f share %.2f\n", w, bpm, noise, fps, seed, r.state, r.bpm, r.quality,
               r.worst_bpm_error, r.beats, r.real_beats, r.matched, r.first_beat, r.worst_late_ms, r.beating_share);
    };
    for (double fps : {30.0, 24.0, 15.0, 60.0}) for (double noise : {0.3, 1.0, 2.0}) for (double bpm = 45; bpm <= 180; bpm += 9) for (unsigned seed = 1; seed <= 5; ++seed) {
        const SeriesResult r = run_series(Finger, bpm, noise, 40, fps, seed);
        const bool ok = r.state == Beating && r.worst_bpm_error < 3 + bpm * 0.06 && r.matched >= r.real_beats * 0.95 && r.beats <= r.real_beats * 1.05 && r.first_beat < 14;
        ++n;
        if (!ok && noise > 1.5) ++hard;
        else if (!ok && ++bad < 40) show("FINGER", bpm, noise, fps, seed, r);
        if (ok) { late = std::fmax(late, r.worst_late_ms); slowest = std::fmax(slowest, r.first_beat); }
    }
    printf("finger: %d series, %d bad and %d with double noise not good, beats at most %.0f ms off, first beat after at most %.1f s\n", n, bad, hard, late, slowest);
    int wrong = 0; n = 0;
    for (int kind : {Room, RedThing}) for (double noise : {0.0, 0.3, 1.0, 3.0, 8.0}) for (unsigned seed = 1; seed <= 40; ++seed) {
        const SeriesResult r = run_series(kind, 70, noise, 60, 30, seed);
        ++n;
        if (r.beats > 0 && ++wrong < 25) show(kind == Room ? "ROOM" : "RED", 0, noise, 30, seed, r);
    }
    printf("no pulse: %d minutes, %d with false beats\n", n, wrong);
    double share = 0; int extra = 0, beats = 0;
    for (unsigned seed = 1; seed <= 40; ++seed) { const SeriesResult r = run_series(Moving, 75, 1, 60, 30, seed); share += r.beating_share / 40; extra += r.beats - r.matched; beats += r.beats; if (seed < 4) show("MOVING", 75, 1, 30, seed, r); }
    printf("moving: beating %.2f of the time, %d beats, %d not real\n", share, beats, extra);
    return bad || wrong;
}
