# What was tested, and what still needs a finger

No real camera and no real finger was used. Everything here ran on made-up data.

## The maths alone

`tools/native/test_detector.cpp`, on made-up series with breathing, a heart that isn't a clock, slow drifts and noise:

- **960 fingers** of 40 s, 45 to 180 beats a minute, at 15, 24, 30 and 60 pictures a second. Up to the noise I expect from a phone, all are
  good: at least 95% of the beats found, at most 5% extra, beats a minute right. With twice that noise 68 of 320 are not good
  (slow to start, beats missing, sometimes half the rate), mostly at 15 and 24 pictures a second or above 160.
- **400 minutes without a pulse** (a room, a red thing, five amounts of noise): no false beat.
- **40 minutes of a slipping finger**: one beat, a real one. It asks to hold still instead.

How noisy a real phone's picture of a fingertip is was guessed, not measured. That is the first thing a real test will tell.

## The autotest

`GMCAMERAPULSE_AUTOTEST=1` (browsers: `?autotest=1`) runs the maths again on each platform, then the whole way: a made-up camera published
through GMCamera shows a made-up fingertip as real pictures of 64 x 48, GMCamera hands them over, and the test checks states,
beats, phase, wave, a faster pulse, the finger going away, a red thing, slipping, stopping, a camera that is closed, the
`camera_pulse_open` way, a camera that isn't there, shutdown, and starting again after it. Then it plays the demo's pages. It never opens
a real camera.

## The list for a person with a phone

Open the demo, page "The pulse". The line of small text has the numbers worth writing down.

1. Say yes to the camera. Does the light go on?
2. Nothing on the camera, then a hand in front of it, a red cloth: "no finger", and never a beat.
3. A fingertip softly over camera and light: how long until the first beat? Write down **colour** and **quality**. When it stays at "no
   finger", the colour says why.
4. Sit still for a minute. Compare with a pulse counted at the neck for 30 seconds, times two.
5. After climbing stairs: the same.
6. Press hard, then softly. Slide the finger. Lift it and put it back: it should say what to do, and beat again.
7. Go to the home screen and come back: the light is on again and it goes on.
8. Play Inner drum twice.
9. After three minutes: how warm is the light, and the phone?
10. Android phones with several cameras at the back: is it the camera beside the light that has to be covered?
11. Chrome on Android, and Safari on an iPhone (there the light may not be possible).

## The run with a person on a Pixel 9 (2026-12-22)

`tools/windows/gcp_apk.ps1 -Real` (on iOS: `GMCAMERAPULSE_REAL=1`) builds the demo so that it asks for the camera, then measures for
90 s and writes only the BPM and the quality, every 2 s, to `gmcamerapulse_real_log.txt` and the log. "Don't allow" ends it with
`RESULT=DENIED`. No picture is kept or sent.

On the Pixel 9 the user allowed the camera. Nothing was measured for the first 56 s. That was the time it took to put the finger
on, or a finger the detector didn't take; the run doesn't write the state, so it can't tell which. After that: 50-54 BPM, quality
0.82-1.00, a short break at 66-72 s (the finger moved), 14 readings, median 53. There was no second measurement to compare with, so
whether 53 was the right rate (and not half of it) is not checked.
