# GMCameraPulse

The player's heartbeat for GameMaker, from a fingertip on the back camera with the light on. Every beat is an event, with beats
per minute, how good the signal is, and whether the finger is there and still. Functions start with **`camera_pulse_`**.

> **For play, not for health.** This is not a medical device. It has not been checked against one, and it can be wrong. Don't use
> it to measure, watch or judge anybody's health, and don't say in your game that it does.

Needs **GMCamera** in the same game, which opens the camera. A copy is in the demo project (`python tools/update_gmcamera.py`
refreshes it). The pictures are looked at on the device and thrown away: nothing is kept or sent.

| Platform | State on 2026-12-13 |
|---|---|
| iOS 15+ | autotest **304 of 304** in the iOS simulator. Also **304 of 304 on an iPhone 13** (2026-12-13), and a real finger's heartbeat worked in the demo |
| Android 6+ (arm64, armv7, x86_64) | autotest **304 of 304** on the emulator (Android 15). On a **Pixel 9** (Android 17, 2026-12-22) a person allowed the camera and held a fingertip on it: 14 readings in 90 s, 50-54 BPM, quality up to 1.00 |
| HTML5 | autotest **304 of 304** in headless Edge. **Never run on a phone.** It needs a browser that lets a page switch the light on: Chrome on Android does |
| Windows x64, macOS, Linux x64 | they have no light beside a camera, but the extension runs there, with a made-up fingertip for building your game. Autotest **304 of 304** on each |

**Real fingers were tried twice: in the demo on an iPhone 13, and in a 90-second run on a Pixel 9.** Every count above used made-up fingertips. [TESTING.md](TESTING.md) says
what was checked and has the list for a person with a phone.

## When to use it

**A good choice for:**

- Small games where the player's own heartbeat sets the rhythm, with a fingertip on the phone's back camera.
- Calm or scary moments that react to the heart and go on without it when the finger slips.

**Better with something else:**

- Health, fitness or medical use: it is for play only and was never checked against a medical device, so use a real one.
- A heartbeat only for mood: a sound and an animation at a fixed speed need no camera and no permission.
- Computers: they have no light beside the camera, so it only plays a made-up pulse there for testing.

## Quick start

```gml
// Create: asks for the camera the first time, switches its light on, and starts
camera_pulse_open(function(_e)                      // a CameraPulseEvent
{
    switch (_e.type)
    {
        case CameraPulseEventType.Beat: heart_scale = 1.3; break;                       // _e.bpm, _e.interval_ms
        case CameraPulseEventType.StateChanged: advice = _e.state; break;
        case CameraPulseEventType.Ended: show_debug_message("no camera: " + _e.message); break;
    }
});

// Step
heart_scale = lerp(heart_scale, 1, 0.1);
wave = camera_pulse_get_wave();                     // -1 to 1, to draw it
where = camera_pulse_get_phase();                   // 0 = the heart beats now, 0.5 = half way to the next beat

// Clean Up
camera_pulse_close();
```

`camera_pulse_open` and `camera_pulse_close` are GML in `scripts/GMCameraPulse_tools`: change them as you like. To use a camera that
you opened yourself, switch its light on and call `camera_pulse_start(camera)`.

## The states, and what to tell the player

| State | Say |
|---|---|
| `NoFinger` | "Put a fingertip softly over the back camera and its light" |
| `HoldStill` | "Hold still" |
| `Searching` | "Looking for your pulse...". It takes 5 to 7 seconds, and up to 14 with a weak signal. After 10, say "press more softly" |
| `Beating` | beats are coming |

Design for it to go away: fingers slip. Go on without the pulse and never punish the player for it.

## Good to know

- **The range is 40 to 200 beats a minute.** The tests cover 45 to 180.
- **A beat is reported a little late:** a picture has to arrive first. `age_ms` says how long ago it was, as far as the
  extension can tell. For something in step with the heart use `camera_pulse_get_phase()`, which looks ahead from the last beats.
- **No beats without a pulse:** red things, an empty room and a moving finger gave none in the tests. A red thing under light that
  flickers as regularly as a heart could fool it.
- **The light gets warm,** and so does the phone. Measure for a minute or two, then call `camera_pulse_close()`.
- **Ask first, and say what for.** A heartbeat is personal: don't store it or send it. If your game does anyway, privacy laws and
  the stores' rules for health data may apply to you.
- **Cold or dark-nailed fingers, hard pressing and thick cases** make the signal weak. Offer a way to play without it.
- **Camera text and permission** come from GMCamera's options. Write there what your game uses the camera for.
- With GMTorch in the same game, use GMCamera's `device_camera_set_torch` for this: the camera has the light.

## Trying your game without a phone

```gml
camera_pulse_test_finger(CameraPulseTestKind.Finger, 72, 1);   // what it shows: a finger, 72 beats a minute, a phone's noise
camera_pulse_test_camera(true);                                // a made-up camera in GMCamera's list
camera_pulse_open(callback, "ext:camera_pulse_test");
camera_pulse_test_finger(CameraPulseTestKind.Moving, 72, 1);   // now it slips
```

`camera_pulse_test_series` runs the same maths over a minute of made-up data at once.

## Demo

`source/GMCameraPulse_gml`: **Inner drum**, a tiny game: feel your heart for eight beats, then it hides and you drum on in its
time; **The pulse**, the wave and all numbers; **Tests**.

## How it works

The colour of each picture is averaged. A picture that is red all over is a finger. With every beat more blood in the fingertip
swallows a little more light, so the picture gets darker by one or two percent. The extension looks for the time shift at which
the last eight seconds look most like themselves (one beat), checks that they do so again after two beats, and then reports each
steep rise. `src/core/gcp_detector.cpp` has it all, without platform code.

## Building

`source/GMCameraPulse_gml/extensions/GMCameraPulse/source/spec.gmidl` is the API; `src/` is ours; everything in `code_gen` and
`scripts/GMCameraPulse_API` is made by extgen (`bash tools/mac/extgen.sh`). The maths alone: `tools/native/test_detector.cpp`. Windows
`tools/windows/gcp_build.ps1`, Linux `tools/linux/gcp_build.sh`, macOS `tools/mac/gcp_run_mac.sh`, Android
`tools/windows/gcp_android.ps1` and `gcp_apk.ps1`, iOS `tools/mac/gcp_ios_build.sh`, browsers `tools/web/build_wasm.sh`.

GMCameraPulse: free to use, also in games you sell. Your game's credits must say "Uses GMCameraPulse by Kaguva Games". See [LICENSE](LICENSE). No third-party code (GMCamera has its own licences).

## Support

GMCameraPulse is free, also in games that you sell (see the licence). If it helps your game, you can support Kaguva Games
on Ko-fi: https://ko-fi.com/kaguva. Tips pay for new extensions and test devices. They are never required.
