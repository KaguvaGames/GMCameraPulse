#include "gcp_detector.h"
#include <algorithm>
#include <cmath>

namespace gcp {
namespace {
constexpr double kShortest = 60.0 / 200, kLongest = 60.0 / 40; // one beat, in seconds
constexpr double kFingerOn = 0.3, kFingerOff = 0.25;           // how long it must be there, or gone
constexpr double kCalm = 0.5;                                  // how long nothing may move before the search begins
constexpr double kFirstLook = 3.0;                             // seconds of pulse before the first answer
double mean(const std::vector<double>& x, int from, int to) {
    from = std::max(from, 0);
    to = std::min<int>(to, static_cast<int>(x.size()));
    double s = 0;
    for (int i = from; i < to; ++i) s += x[i];
    return to > from ? s / (to - from) : 0;
}
} // namespace

void Detector::reset() { *this = Detector(); }

void Detector::enter(State s) {
    if (st == s) return;
    st = s;
    since = now;
    if (s != Beating) {
        agree = 0;
        weak_since = -1;
        beat_at = -1;
        small = 0;
        good = 0;
    }
    if (s < Searching) level = 0;
}

void Detector::restart(double t) {
    for (auto& c : ch) c.x.clear();
    grid = t;
    until_analysis = 0;
    usual = slope_peak = slope1 = 0;
    rising = false;
    beat_at = -1;
    small = 0;
    agree = 0;
}

void Detector::silence() {
    finger_since = finger_lost = -1;
    restart(now);
    enter(NoFinger);
}

// Light that has gone through a finger is red all over
bool Detector::finger(const Sample& s) {
    const double sum = s.r + s.g + s.b;
    return s.r > 45 && s.r > 0.55 * sum && s.r > 1.6 * std::max(s.g, s.b) && s.spread < 0.3;
}

void Detector::add(const Sample& s) {
    if (last_t < 0) since = s.t;
    if (last_t >= 0 && (s.t <= last_t || s.t - last_t > 0.5)) { // another clock, or pictures were missing
        now = s.t;
        restart(s.t);
        if (st > NoFinger) { enter(HoldStill); since = moved_at = s.t; }
        last_t = s.t;
        finger_since = finger_lost = -1;
        return;
    }
    const double before = last_t < 0 ? s.t : last_t;
    now = last_t = s.t;

    if (finger(s)) {
        finger_lost = -1;
        if (finger_since < 0) finger_since = now;
    } else {
        finger_since = -1;
        if (finger_lost < 0) finger_lost = now;
        if (st != NoFinger && now - finger_lost >= kFingerOff) enter(NoFinger);
        return;
    }
    if (st == NoFinger) {
        if (now - finger_since < kFingerOn) return;
        enter(HoldStill);
        moved_at = now;
        restart(now);
    }
    const double v[2] = {s.g, s.r};
    for (int i = 0; i < 2; ++i) {
        Channel& c = ch[i];
        c.usable = v[i] > 3 && v[i] < 252; // too dark or too bright to show a pulse
        const double x = -std::log(std::max(v[i], 0.5));
        if (c.x.empty()) c.last = x;
    }
    // even steps between this picture and the one before
    while (grid <= now) {
        const double k = now > before ? std::clamp((grid - before) / (now - before), 0.0, 1.0) : 1;
        for (int i = 0; i < 2; ++i) {
            const double x = -std::log(std::max(v[i], 0.5));
            ch[i].x.push_back(ch[i].last + (x - ch[i].last) * k);
            if (static_cast<int>(ch[i].x.size()) > kKeep) ch[i].x.erase(ch[i].x.begin());
        }
        step();
        grid += 1.0 / kRate;
    }
    for (int i = 0; i < 2; ++i) ch[i].last = -std::log(std::max(v[i], 0.5));
}

// A pulse changes the light by a few percent, softly. A finger that slides or presses changes it more, or faster
bool Detector::moved(const Channel& c) const {
    const int n = static_cast<int>(c.x.size());
    if (n < 12) return false;
    const double jump = std::abs(mean(c.x, n - 3, n) - mean(c.x, n - 12, n - 9));
    const double limit = st == Beating && usual > 0 ? std::clamp(usual * 4, 0.06, 0.12) : 0.12;
    return jump > limit;
}

void Detector::step() {
    const double t = grid;
    if (moved(ch[use]) || (ch[1 - use].usable && moved(ch[1 - use]) && st != Beating)) {
        moved_at = t;
        enter(HoldStill);
        restart(t + 1.0 / kRate);
        grid = t; // the caller steps on
        return;
    }
    if (st == HoldStill) {
        if (t - moved_at < kCalm) return;
        enter(Searching);
        restart(t);
        return;
    }
    const std::vector<double>& x = ch[use].x;
    const int n = static_cast<int>(x.size());

    // the wave for the screen: around its own middle, as high as it usually gets
    if (n > 10) {
        const int w = std::min(n, static_cast<int>(1.4 * kRate));
        double lo = 1e9, hi = -1e9;
        for (int i = n - w; i < n; ++i) { lo = std::min(lo, x[i]); hi = std::max(hi, x[i]); }
        const double v = mean(x, n - 3, n);
        level = hi - lo > 1e-5 ? std::clamp((v - (hi + lo) / 2) / ((hi - lo) / 2), -1.0, 1.0) : 0;
    }

    // beats: the steepest place of each rise
    if (n >= 11) {
        const double slope = mean(x, n - 5, n) - mean(x, n - 11, n - 6);
        const double middle = t - 5.0 / kRate;
        if (slope > slope_peak) { slope_peak = slope; slope_peak_t = middle; rising = true; }
        const bool passed = rising && (slope < slope_peak * 0.7 || middle - slope_peak_t > 0.1);
        if (passed) {
            const double wait = beat_at >= 0 ? slope_peak_t - beat_at : 1e9;
            if (slope_peak > 0 && wait >= 0.6 * (period > 0 ? period : kShortest)) {
                const bool due = st != Beating || std::abs(wait - period) < 0.2 * period || wait > 1.2 * period;
                if (slope_peak > usual * (due ? 0.5 : 0.75)) beat(slope_peak_t, slope_peak);
                else if (period > 0 && std::abs(wait - period) < 0.2 * period && slope_peak > usual * 0.2 && slope_peak > small) { small = slope_peak; small_t = slope_peak_t; }
            }
            rising = false;
            slope_peak = 0;
        }
        // no strong rise came where one was due: the best small one was it
        if (small > 0 && middle > beat_at + 1.25 * period) beat(small_t, small);
        if (!rising) slope_peak = std::max(0.0, slope < slope1 ? slope : slope_peak);
        slope1 = slope;
        usual *= st == Beating ? 0.9985 : 0.997; // forgets a rise that was too high
    }
    if (++until_analysis >= kRate / 2) {
        until_analysis = 0;
        analyse();
    }
}

void Detector::beat(double t, double height) {
    if (st != Beating) usual = std::max(usual, height); // any rise may be noise still: the highest ones are the pulse
    else if (height > usual * 0.55) usual += (height - usual) * 0.25;
    if (st == Beating) {
        const double gap = beat_at >= 0 ? t - beat_at : 0;
        beats.push_back({t, gap < 1.8 * period ? gap : 0});
    }
    beat_at = t;
    small = 0;
}

// How long one beat is: the shift at which the series looks most like itself. match: how much, 0-1
double Detector::estimate(const Channel& c, double& match) const {
    match = 0;
    const int n = static_cast<int>(c.x.size());
    if (!c.usable || n < kFirstLook * kRate) return 0;
    // without the slow changes (pressure, breathing, the camera's exposure) and without the fastest noise
    std::vector<double> sum(n + 1, 0), y = c.x;
    const auto add_up = [&] { for (int i = 0; i < n; ++i) sum[i + 1] = sum[i] + y[i]; };
    const auto avg = [&](int i, int half) {
        half = std::min({half, i, n - 1 - i}); // even on both sides, also at the ends
        return (sum[i + half + 1] - sum[i - half]) / (2 * half + 1);
    };
    const int edge = kRate / 5, slow = static_cast<int>(0.7 * kRate);
    double power = 0;
    add_up();
    for (int i = 0; i < n; ++i) y[i] = avg(i, 2) - avg(i, slow);
    add_up();
    for (int i = 0; i < n; ++i) y[i] -= avg(i, slow); // what is left of breathing would look like a match at every shift
    const int from = edge, to = n - edge;
    for (int i = from; i < to; ++i) power += y[i] * y[i];
    if (std::sqrt(power / (to - from)) < 0.0002) return 0; // nothing but the camera's last digit

    const int shortest = static_cast<int>(kShortest * kRate), first = shortest * 3 / 10, longest = std::min(static_cast<int>(kLongest * kRate) + 1, static_cast<int>((to - from) / 1.9));
    const int twice = std::min(2 * longest + 2, static_cast<int>((to - from) * 0.7));
    std::vector<double> r(std::max(longest + 2, twice + 1), 0);
    double best = 0;
    for (int lag = first; lag < static_cast<int>(r.size()); ++lag) {
        double ab = 0, aa = 0, bb = 0;
        for (int i = from; i + lag < to; ++i) { ab += y[i] * y[i + lag]; aa += y[i] * y[i]; bb += y[i + lag] * y[i + lag]; }
        r[lag] = aa > 0 && bb > 0 ? ab / std::sqrt(aa * bb) : 0;
    }
    const auto top = [&](int l) { return r[l] >= r[l - 1] && r[l] >= r[l + 1]; };
    for (int lag = shortest; lag <= longest; ++lag) if (top(lag)) best = std::max(best, r[lag]);
    for (int lag = shortest; lag <= longest; ++lag) {
        if (!top(lag) || r[lag] < best * 0.75 || r[lag] <= 0) continue; // two beats match as well as one: the shortest counts
        const double a = r[lag - 1], b = r[lag], d = r[lag + 1], bend = a - 2 * b + d;
        // half a beat later a pulse looks different
        double low = 1;
        for (int l = std::max(1, lag * 3 / 10); l < lag; ++l) if (r[l] != 0) low = std::min(low, r[l]);
        if (low < 1 && b - low < 0.4) { match = 0; return 0; }
        // noise can look like itself once, but not again after two beats
        double again = 0;
        const int slack = std::max(2, lag / 6);
        if (2 * lag + slack <= twice) {
            for (int l = 2 * lag - slack; l <= 2 * lag + slack; ++l) again = std::max(again, r[l]);
            match = std::min(b, 0.35 + 0.8 * again);
            match = again < 0.35 * b ? 0 : match;
        } else match = b;
        return (lag + (bend < 0 ? std::clamp(0.5 * (a - d) / bend, -0.5, 0.5) : 0)) / kRate;
    }
    return 0;
}

void Detector::analyse() {
    double m[2], p[2];
    for (int i = 0; i < 2; ++i) p[i] = estimate(ch[i], m[i]);
    if (st != Beating) {
        const int better = m[1] > m[0] + 0.1 || !ch[0].usable ? 1 : 0;
        if (better != use) { use = better; usual = slope_peak = 0; rising = false; beat_at = -1; agree = 0; }
    }
    const double T = p[use], match = m[use], length = static_cast<double>(ch[use].x.size()) / kRate;
    // a short series looks like itself by chance more easily, so it must look more like itself
    const double need = std::clamp(0.92 - 0.07 * (length - kFirstLook), 0.62, 0.92);
    if (st != Beating) {
        if (T > 0 && match >= need) {
            agree = guess > 0 && std::abs(T - guess) < 0.08 * guess ? agree + 1 : 1;
            guess = T;
            if (agree >= 3) {
                period = T;
                good = std::clamp((match - 0.3) / 0.6, 0.0, 1.0);
                beats.clear();
                enter(Beating);
            }
        } else agree = 0;
        return;
    }
    const bool fits = T > 0 && match >= 0.4 && std::abs(T - period) < 0.25 * period;
    good += (std::clamp((match - 0.3) / 0.6, 0.0, 1.0) * (fits ? 1 : 0) - good) * 0.5;
    if (fits) {
        period += (T - period) * 0.5;
        weak_since = -1;
    } else {
        if (weak_since < 0) weak_since = now;
        if (now - weak_since > 2.5) enter(Searching);
    }
}

// --------------------------------------------------------------------------------------------- the made-up series

double FakeFinger::random() {
    state ^= state << 13;
    state ^= state >> 17;
    state ^= state << 5;
    return state / 4294967296.0;
}
double FakeFinger::bell() {
    double s = -6;
    for (int i = 0; i < 12; ++i) s += random();
    return s;
}

Sample FakeFinger::at(double t) {
    Sample s;
    s.t = t;
    if (t < last) { beat0 = -1; next_shove = t + 3; shove = shove_to = 0; }
    const double dt = std::max(0.0, t - last);
    last = t;
    if (kind == Room) { // a hand-held camera in a room
        const double w = 1 + 0.05 * std::sin(t * 1.3) + 0.01 * noise * bell();
        s.r = 120 * w; s.g = 112 * w; s.b = 98 * w;
        s.spread = 0.2;
        beat0 = -1;
        return s;
    }
    double p = 0;
    if (kind != RedThing) {
        if (beat0 < 0) { beat0 = t; length = 60 / bpm; beats.push_back(beat0 + 0.065); }
        while (t >= beat0 + length) {
            beat0 += length;
            // the heart is no clock: a little faster while breathing in
            length = 60 / bpm * (1 + 0.04 * std::sin(beat0 * 1.5) + 0.01 * bell());
            beats.push_back(beat0 + 0.065);
        }
        const double u = t - beat0;
        // up in 130 ms, down slowly with a second small hill
        const auto fall = [](double d) { return std::exp(-d / 0.28) + 0.15 * std::exp(-(d - 0.24) * (d - 0.24) / 0.005); };
        const double rest = fall(length - 0.13);
        if (u < 0.13) { const double k = u / 0.13; p = rest + (1 - rest) * k * k * (3 - 2 * k); }
        else p = fall(u - 0.13);
    }
    if (kind == Moving && t > next_shove) { // it slips now and then
        shove_to = (random() - 0.5) * 0.9;
        next_shove = t + 1.2 + random() * 1.5;
    }
    shove += (shove_to - shove) * std::min(1.0, dt * 12);
    const double slow = 0.012 * std::sin(t * 1.6) + 0.01 * std::sin(t * 0.37) + shove;
    s.r = 205 * std::exp(-0.006 * p + slow * 0.5) + 0.12 * noise * bell();
    s.g = 38 * std::exp(-0.022 * p + slow) + 0.06 * noise * bell();
    s.b = 22 * std::exp(-0.015 * p + slow) + 0.06 * noise * bell();
    s.spread = 0.06;
    return s;
}

// --------------------------------------------------------------------------------------------- a picture

Sample measure(const Picture& p) {
    constexpr int N = 4;
    double lo = 1, hi = 0;
    Sample s;
    for (int cy = 0; cy < N; ++cy) for (int cx = 0; cx < N; ++cx) {
        const int x0 = p.width * cx / N / 2 * 2, x1 = p.width * (cx + 1) / N / 2 * 2, y0 = p.height * cy / N / 2 * 2, y1 = p.height * (cy + 1) / N / 2 * 2;
        double r, g, b;
        if (p.nv12) {
            std::uint64_t y = 0, u = 0, v = 0;
            for (int j = y0; j < y1; ++j) { const std::uint8_t* row = p.planes[0] + static_cast<std::ptrdiff_t>(j) * p.strides[0]; for (int i = x0; i < x1; ++i) y += row[i]; }
            for (int j = y0 / 2; j < y1 / 2; ++j) { const std::uint8_t* row = p.planes[1] + static_cast<std::ptrdiff_t>(j) * p.strides[1]; for (int i = x0; i < x1; i += 2) { u += row[i]; v += row[i + 1]; } }
            const double n = std::max(1, (x1 - x0) * (y1 - y0));
            double Y = y / n, U = u / (n / 4) - 128, V = v / (n / 4) - 128;
            if (!p.full_range) { Y = (Y - 16) * 255 / 219; U *= 255.0 / 224; V *= 255.0 / 224; }
            r = Y + (p.bt709 ? 1.5748 : 1.402) * V;
            g = Y - (p.bt709 ? 0.1873 : 0.344136) * U - (p.bt709 ? 0.4681 : 0.714136) * V;
            b = Y + (p.bt709 ? 1.8556 : 1.772) * U;
        } else {
            std::uint64_t c[3] = {0, 0, 0};
            for (int j = y0; j < y1; ++j) { const std::uint8_t* row = p.planes[0] + static_cast<std::ptrdiff_t>(j) * p.strides[0]; for (int i = x0; i < x1; ++i) for (int k = 0; k < 3; ++k) c[k] += row[i * 4 + k]; }
            const double n = std::max(1, (x1 - x0) * (y1 - y0));
            r = c[0] / n; g = c[1] / n; b = c[2] / n;
        }
        r = std::max(r, 0.0); g = std::max(g, 0.0); b = std::max(b, 0.0);
        s.r += r; s.g += g; s.b += b;
        const double share = r / std::max(1.0, r + g + b);
        lo = std::min(lo, share); hi = std::max(hi, share);
    }
    s.r /= N * N; s.g /= N * N; s.b /= N * N;
    s.spread = hi - lo;
    return s;
}

SeriesResult run_series(int kind, double bpm, double noise, double seconds, double fps, unsigned seed) {
    FakeFinger f(kind, bpm, noise, seed);
    Detector d;
    SeriesResult r;
    std::vector<Beat> all;
    double beating = 0;
    const int frames = static_cast<int>(seconds * fps);
    for (int i = 0; i < frames; ++i) {
        d.add(f.at(i / fps));
        for (const Beat& b : d.take_beats()) all.push_back(b);
        if (d.state() == Beating) {
            beating += 1 / fps;
            if (d.in_state() > 2 && kind != Room) r.worst_bpm_error = std::max(r.worst_bpm_error, std::abs(d.bpm() - bpm));
        }
    }
    r.state = d.state();
    r.bpm = d.bpm();
    r.quality = d.quality();
    r.beats = static_cast<int>(all.size());
    r.beating_share = beating / seconds;
    if (all.empty()) return r;
    r.first_beat = all.front().t;
    for (const double t : f.truth()) if (t > all.front().t - 0.15 && t < all.back().t + 0.15) {
        ++r.real_beats;
        double near = 1;
        for (const Beat& b : all) if (std::abs(b.t - t) < std::abs(near)) near = b.t - t;
        if (std::abs(near) < 0.12) { ++r.matched; r.worst_late_ms = std::max(r.worst_late_ms, std::abs(near) * 1000); }
    }
    return r;
}
} // namespace gcp
