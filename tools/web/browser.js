/* Pictures come from GMCamera on the same page (window.GMCameraFrames), get small here, and go to the C++ side
 * (src/platform/gcp_web.cpp), which does the maths. Nothing leaves the page.
 */
var GMCameraPulse_browser = (function () {
    'use strict';
    var E = null, timer = 0, reading = 0, last = 0, seen = 0, quiet = false, steps = [];
    var source = 0, fakeTimer = 0, began = 0;

    function frames() { return typeof window !== 'undefined' && window.GMCameraFrames; }
    function sheet(i, w, h) {
        var s = steps[i];
        if (!s) { var c = document.createElement('canvas'); s = steps[i] = { c: c, x: c.getContext('2d', { willReadFrequently: true }) }; }
        if (s.c.width !== w || s.c.height !== h) { s.c.width = w; s.c.height = h; }
        return s;
    }
    // Half the size again and again, so that every pixel counts: a pulse changes the colour by less than one step of 255
    function small(from, w, h) {
        var i = 0, s;
        do {
            while (i === 0 && w > 1280) { w >>= 1; h >>= 1; }
            if (w > 96 || h > 96) { w >>= 1; h >>= 1; }
            s = sheet(i++, w, h);
            s.x.drawImage(from, 0, 0, w, h);
            from = s.c;
        } while (w > 96 || h > 96);
        return { w: w, h: h, data: s.x.getImageData(0, 0, w, h).data };
    }
    function look() {
        var camera = E.gcp_web_camera(), api = frames();
        if (!camera || !api) { clearInterval(timer); timer = 0; return; }
        if (camera !== reading) { reading = camera; last = 0; }
        var now = performance.now(), f = api.latest(camera, last);
        if (!f) {
            if (api.openCameras().indexOf(camera) < 0) E.gcp_web_lost();
            else if (!quiet && now - seen > 1000) { quiet = true; E.gcp_web_silence(); }
            return;
        }
        last = f.id;
        seen = now;
        quiet = false;
        if (!(f.width > 0 && f.height > 0)) return;
        var p;
        try { p = small(f.source, f.width, f.height); } catch (e) { return; } // a video that has no picture yet
        new Uint8Array(E.memory.buffer).set(p.data, E.gcp_web_pixels());
        E.gcp_web_picture(p.w, p.h, f.timestamp / 1000);
    }
    function show() {
        var s = sheet('fake', 64, 48), p = E.gcp_web_pixels();
        E.gcp_web_paint((performance.now() - began) / 1000);
        s.x.putImageData(new ImageData(new Uint8ClampedArray(E.memory.buffer.slice(p, p + 64 * 48 * 4)), 64, 48), 0, 0);
        frames().pushSource(source, s.c, 0);
    }
    return {
        start: function (exports) { E = exports; },
        frame: function () { },
        supported: function () { return frames() ? 1 : 0; },
        open: function (camera) {
            if (frames().openCameras().indexOf(camera) < 0) return 0;
            reading = 0;
            seen = performance.now();
            quiet = false;
            if (!timer) timer = setInterval(look, 8); // more often than the game draws: a slow game must not lose pictures
            return 1;
        },
        fake: function (on) {
            if (!on) { clearInterval(fakeTimer); frames().destroySource(source); return 1; }
            source = frames().createSource('camera_pulse_test', 'Made-up fingertip', 'back', 64, 48, 30);
            if (source <= 0) return 0;
            began = performance.now();
            fakeTimer = setInterval(show, 33);
            return 1;
        }
    };
})();
