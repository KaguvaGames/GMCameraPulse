// GMCamera for HTML5: getUserMedia, with the same device_camera_* functions as the native platforms.
//
// extgen has no web target, so this file speaks extgen's wire format itself: the generated GML wrappers
// (scripts/GMCamera_API) call the same external functions (__EXT_NATIVE__device_camera_*). In an HTML5 build
// buffer_get_address() returns the buffer's ArrayBuffer, so argument buffers are read here, return buffers written
// here, and callbacks are queued here and handed to ExtensionCore's dispatcher by
// __EXT_NATIVE__GMCamera_invocation_handler, exactly like code_gen/core/GMExtWire.h does natively.
// The rules (states, events, checks, messages) are those of source/src/core: keep them in step.
//
// The picture is a <video> element (or a canvas): it is always upright here, and goes straight from the browser's
// decoder into the game's surface (__device_camera_web), without passing through GML.
(function () {
    "use strict";

    var VERSION = "1.0.0";
    var OK = 0, INVALID_HANDLE = -1, INVALID_ARGUMENT = -2, NOT_FOUND = -3, PERMISSION_DENIED = -4, IN_USE = -5,
        OPEN_FAILED = -6, DISCONNECTED = -7, UNSUPPORTED = -8, BUSY = -9, NOT_READY = -10, CANCELLED = -12, FAILED = -13;
    var P_NOT_DETERMINED = 0, P_DENIED = 1, P_RESTRICTED = 2, P_GRANTED = 3;
    var F_UNKNOWN = 0, F_FRONT = 1, F_BACK = 2, F_EXTERNAL = 3;
    var ST_CLOSED = 0, ST_OPENING = 1, ST_RUNNING = 2, ST_PAUSED = 3, ST_INTERRUPTED = 4, ST_FAILED = 5;
    var EV_OPENED = 0, EV_FAILED = 1, EV_DISCONNECTED = 2, EV_INTERRUPTED = 3, EV_RESUMED = 4, EV_ADDED = 5, EV_REMOVED = 6;

    // ExtensionCore wire tags and the codec ids of the generated decoders (__GMCamera_get_decoders)
    var TAG_ARRAY = 254, TAG_TYPED_STRUCT = 249;
    var CODEC_PERMISSION = 4, CODEC_PHOTO = 6, CODEC_SCAN = 10, CODEC_EVENT = 11;
    var CMD_EXECUTE = 1, CMD_RELEASE = 2;

    // ------------------------------------------------------------------------------------------------------------
    // Wire
    // ------------------------------------------------------------------------------------------------------------

    var utf8enc = new TextEncoder(), utf8dec = new TextDecoder();

    function Reader(ab) { this.dv = new DataView(ab); this.u8 = new Uint8Array(ab); this.pos = 0; }
    var R = Reader.prototype;
    R.bool = function () { return this.dv.getUint8(this.pos++) !== 0; };
    R.i32 = function () { var v = this.dv.getInt32(this.pos, true); this.pos += 4; return v; };
    R.f64 = function () { var v = this.dv.getFloat64(this.pos, true); this.pos += 8; return v; };
    R.str = function () {
        var n = this.dv.getUint32(this.pos, true);
        this.pos += 4;
        var s = utf8dec.decode(this.u8.subarray(this.pos, this.pos + n));
        this.pos += n + 1; // + NUL
        return s;
    };
    // A callback handle: 8 bytes kept as they are and sent back as they are
    R.fn = function () { var h = this.u8.slice(this.pos, this.pos + 8); this.pos += 8; return new GMFunction(h); };
    R.opt = function (read, other) { return this.bool() ? read.call(this) : other; };

    function Writer() { this.bytes = []; }
    var W = Writer.prototype, f64buf = new DataView(new ArrayBuffer(8));
    W.u8 = function (v) { this.bytes.push(v & 255); };
    W.raw = function (a) { for (var i = 0; i < a.length; i++) this.bytes.push(a[i]); };
    W.bool = function (v) { this.u8(v ? 1 : 0); };
    W.u16 = function (v) { this.u8(v); this.u8(v >> 8); };
    W.i32 = function (v) { v |= 0; this.u8(v); this.u8(v >> 8); this.u8(v >> 16); this.u8(v >>> 24); };
    W.f64 = function (v) { f64buf.setFloat64(0, +v, true); for (var i = 0; i < 8; i++) this.u8(f64buf.getUint8(i)); };
    W.str = function (s) { var b = utf8enc.encode(s == null ? "" : String(s)); this.i32(b.length); this.raw(b); this.u8(0); };

    // Struct fields, in the generated codecs' order (spec.gmidl)
    function putInfo(w, d) {
        w.str(d.id); w.str(d.name); w.i32(d.facing);
        w.i32(d.formats.length);
        d.formats.forEach(function (f) { w.i32(f.w); w.i32(f.h); w.f64(f.min); w.f64(f.max); w.str(f.pixel); });
        w.bool(d.torch);
    }
    function putEvent(w, e) {
        w.i32(e.type); w.i32(e.camera || 0); w.i32(e.error || 0); w.str(e.message); w.i32(e.width || 0); w.i32(e.height || 0);
        w.f64(e.fps || 0);
        w.bool(!!e.device);
        if (e.device) putInfo(w, e.device);
    }
    function putPermission(w, r) { w.bool(r.permission === P_GRANTED && !r.error); w.i32(r.permission); w.i32(r.error); w.str(r.message); }
    function putPhoto(w, p) {
        w.bool(!p.error); w.i32(p.error || 0); w.str(p.message); w.i32(p.camera); w.str(p.path);
        w.i32(p.width || 0); w.i32(p.height || 0); w.i32(p.size || 0);
    }
    function putScan(w, r) {
        w.bool(!r.error); w.i32(r.error || 0); w.str(r.message); w.i32(r.camera || 0);
        w.i32(r.codes.length);
        r.codes.forEach(function (c) {
            w.i32(c.format); w.str(c.text);
            w.i32(8);
            for (var i = 0; i < 8; i++) w.f64(c.corners[i]);
        });
    }
    function putControls(w, c) {
        w.bool(c.has_torch); w.bool(c.torch); w.f64(c.zoom_min); w.f64(c.zoom_max); w.f64(c.zoom); w.f64(c.exposure_min);
        w.f64(c.exposure_max); w.f64(c.exposure); w.bool(c.has_focus_point); w.bool(c.has_focus_lock); w.i32(c.focus_mode); w.bool(c.has_flash);
    }
    var PUT = {};
    PUT[CODEC_EVENT] = putEvent; PUT[CODEC_PERMISSION] = putPermission; PUT[CODEC_PHOTO] = putPhoto; PUT[CODEC_SCAN] = putScan;

    function writeTo(ab, size, write) {
        var w = new Writer();
        write(w);
        var u8 = new Uint8Array(ab);
        if (w.bytes.length > Math.min(size, u8.length)) return -w.bytes.length;
        u8.set(w.bytes, 0);
        return w.bytes.length;
    }

    // Buffers passed to a function arrive first through __GMCamera_queue_buffer, in argument order
    var queuedBuffers = [];
    function takeBuffer() { return queuedBuffers.shift() || { ab: null, size: 0 }; }

    // Callbacks: the dispatch queue that ExtensionCore drains every frame
    var queue = []; // packets (byte arrays)
    function GMFunction(handle) { this.handle = handle; this.released = false; }
    GMFunction.prototype.call = function (codec, value) {
        if (this.released) return;
        var w = new Writer();
        w.raw(this.handle); w.u8(CMD_EXECUTE); w.u8(TAG_ARRAY); w.u16(1); w.u8(TAG_TYPED_STRUCT); w.i32(codec);
        PUT[codec](w, value);
        queue.push(w.bytes);
    };
    GMFunction.prototype.release = function () {
        if (this.released) return;
        this.released = true;
        var w = new Writer();
        w.raw(this.handle); w.u8(CMD_RELEASE);
        queue.push(w.bytes);
    };
    function answer(cb, codec, value) { cb.call(codec, value); cb.release(); }

    // ------------------------------------------------------------------------------------------------------------
    // State
    // ------------------------------------------------------------------------------------------------------------

    var lastError = "";
    var cams = {}, nextHandle = 1;
    var real = [], listed = false;              // the browser's cameras
    var watchCb = null, known = [];
    var permission = P_NOT_DETERMINED, askers = [], asking = false;
    var photoBytes = [];                        // finished photos, in the order of their callbacks
    var generation = 0;                         // device_camera_shutdown makes older requests forget what they wanted
    var sources = {}, nextSource = 1;           // GMCameraFrames.createSource

    function fail(code, msg) { lastError = msg; return code; }
    function finite(v) { return typeof v === "number" && isFinite(v); }
    function clamp(v, a, b) { return v < a ? a : v > b ? b : v; }
    function media() { return (typeof navigator !== "undefined" && window.isSecureContext !== false && navigator.mediaDevices) || null; }
    function supported() { var m = media(); return !!(m && m.getUserMedia); }
    function now() { return performance.now(); }
    function cam(h) { return cams[h | 0]; }
    function need(h, fn) { var c = cam(h); if (!c) fail(INVALID_HANDLE, fn + ": not an open camera"); return c; }

    // Points between the stored picture and the one the game shows
    function storedToShown(rot, mirror, p) {
        var x = p[0], y = p[1], r = rot === 90 ? [1 - y, x] : rot === 180 ? [1 - x, 1 - y] : rot === 270 ? [y, 1 - x] : [x, y];
        if (mirror) r[0] = 1 - r[0];
        return r;
    }
    function shownToStored(rot, mirror, p) {
        var x = mirror ? 1 - p[0] : p[0], y = p[1];
        return rot === 90 ? [y, 1 - x] : rot === 180 ? [1 - x, 1 - y] : rot === 270 ? [1 - y, x] : [x, y];
    }

    // ------------------------------------------------------------------------------------------------------------
    // An open camera
    // ------------------------------------------------------------------------------------------------------------

    function Cam(handle, device, params, mirror, cb) {
        this.handle = handle; this.device = device; this.params = params; this.mirror = mirror; this.cb = cb;
        this.state = ST_OPENING; this.paused = false; this.override = -1; this.refetch = false;
        this.source = null;                     // video or canvas
        this.frame = 0; this.time = 0;          // number and capture time (ms) of the picture in source
        this.frameRotation = 0;                 // only published sources can have one
        this.captured = 0; this.delivered = 0; this.skipped = 0; this.taken = 0; this.times = [];
        this.ctl = { has_torch: false, torch: false, zoom_min: 1, zoom_max: 1, zoom: 1, exposure_min: 0, exposure_max: 0, exposure: 0,
                     has_focus_point: false, has_focus_lock: false, focus_mode: 0, has_flash: false };
        this.photo = null;                      // the running request
        this.scan = null;
        this.texture = null;                    // the game's surface (upload)
        this.stop = null;                       // gives the device back
    }
    var C = Cam.prototype;
    C.size = function () {
        var s = this.source;
        return s ? { w: s.videoWidth || s.width || 0, h: s.videoHeight || s.height || 0 } : { w: 0, h: 0 };
    };
    C.rotation = function () { return this.override >= 0 ? this.override : this.frameRotation; };
    C.mirrored = function () { return this.mirror !== 0 ? this.mirror === 2 : this.device.facing === F_FRONT; };
    C.shownSize = function () {
        var s = this.size();
        return this.rotation() % 180 ? { w: s.h, h: s.w } : s;
    };
    C.emit = function (e) { e.camera = this.handle; if (this.cb && this.state !== ST_CLOSED) this.cb.call(CODEC_EVENT, e); };
    C.onFrame = function (time) {
        if (this.state === ST_CLOSED || this.state === ST_FAILED || this.paused) return;
        var s = this.size();
        if (s.w < 2 || s.h < 2) return;
        this.frame++;
        this.time = time;
        this.captured++;
        if (this.frame - 1 > this.taken) this.skipped++;
        this.times.push(time);
        while (this.times.length > 2 && (time - this.times[0] > 1500 || this.times.length > 240)) this.times.shift();
        if (this.state === ST_OPENING) {
            this.state = ST_RUNNING;
            var z = this.shownSize();
            this.emit({ type: EV_OPENED, width: z.w, height: z.h, fps: this.params.fps, device: this.device });
        } else if (this.state === ST_INTERRUPTED) {
            this.interrupted(false, "");
        }
        scanSoon(this);
    };
    C.fps = function () {
        var t = this.times, n = t.length;
        if (n < 2 || now() - t[n - 1] > 2000 || t[n - 1] <= t[0]) return 0;
        return (n - 1) * 1000 / (t[n - 1] - t[0]);
    };
    C.count = function () { if (this.frame > this.taken) { this.taken = this.frame; this.delivered++; } };
    C.release = function () { var f = this.stop; this.stop = null; if (f) f(); };
    C.cancelRequests = function (why) {
        this.scanStop();
        var p = this.photo;
        this.photo = null;
        if (p) answer(p.cb, CODEC_PHOTO, { error: CANCELLED, message: why, camera: this.handle, path: p.name });
    };
    C.scanStop = function () { var s = this.scan; this.scan = null; if (s) s.cb.release(); };
    C.fail = function (code, msg) {
        if (this.state === ST_CLOSED || this.state === ST_FAILED) return;
        this.state = ST_FAILED;
        fail(code, "device_camera_open: " + msg);
        this.release();
        this.emit({ type: EV_FAILED, error: code, message: msg, device: this.device });
        this.cancelRequests(msg);
    };
    C.disconnected = function (msg) {
        if (this.state === ST_CLOSED || this.state === ST_FAILED) return;
        if (this.state === ST_OPENING) { this.fail(DISCONNECTED, msg); return; }
        this.state = ST_FAILED;
        this.release();
        this.emit({ type: EV_DISCONNECTED, error: DISCONNECTED, message: msg, device: this.device });
        this.cancelRequests(msg);
    };
    C.interrupted = function (on, msg) {
        if (this.state === ST_CLOSED || this.state === ST_FAILED || this.state === ST_OPENING || on === (this.state === ST_INTERRUPTED)) return;
        this.state = on ? ST_INTERRUPTED : this.paused ? ST_PAUSED : ST_RUNNING;
        this.emit({ type: on ? EV_INTERRUPTED : EV_RESUMED, message: msg });
    };
    C.close = function () {
        this.cancelRequests("the camera was closed");
        this.state = ST_CLOSED;
        this.release();
        delete cams[this.handle];
        if (this.cb) this.cb.release();
        this.cb = null;
    };

    // ------------------------------------------------------------------------------------------------------------
    // Permission and the browser's cameras
    // ------------------------------------------------------------------------------------------------------------

    function refreshPermission() {
        if (!supported()) { permission = P_RESTRICTED; return; }
        if (!navigator.permissions || !navigator.permissions.query) return;
        try {
            navigator.permissions.query({ name: "camera" }).then(function (s) {
                var take = function () {
                    var before = permission;
                    permission = s.state === "granted" ? P_GRANTED : s.state === "denied" ? P_DENIED : P_NOT_DETERMINED;
                    if (permission !== before) listDevices();
                };
                s.onchange = take;
                take();
            }, function () { /* Firefox doesn't tell: known after the first request */ });
        } catch (e) { /* the same */ }
    }

    function facingOf(info, label) {
        try {
            var f = info && info.getCapabilities && info.getCapabilities().facingMode;
            if (f && f.length) return f[0] === "user" ? F_FRONT : f[0] === "environment" ? F_BACK : F_UNKNOWN;
        } catch (e) { /* not there */ }
        if (/front|facetime|user/i.test(label)) return F_FRONT;
        if (/back|rear|environment/i.test(label)) return F_BACK;
        return F_UNKNOWN;
    }

    function listDevices() {
        var m = media();
        if (!m || !m.enumerateDevices) return Promise.resolve();
        return m.enumerateDevices().then(function (all) {
            var n = 0;
            real = all.filter(function (d) { return d.kind === "videoinput"; }).map(function (d) {
                var f = facingOf(d, d.label);
                // before the permission a browser hides the ids: any of them then means "the one you'd pick"
                return { id: d.deviceId || "browser:" + n++, hidden: !d.deviceId, name: d.label, facing: f, formats: [], torch: false };
            });
            listed = true;
            checkDevices();
        }, function () { listed = true; });
    }

    function allDevices() {
        var ext = Object.keys(sources).map(function (k) { return sources[k].device; });
        return real.concat(ext, testDevices());
    }

    function checkDevices() {
        var list = allDevices();
        var has = function (v, id) { return v.some(function (d) { return d.id === id; }); };
        if (watchCb) {
            known.forEach(function (d) { if (!has(list, d.id)) watchCb.call(CODEC_EVENT, { type: EV_REMOVED, device: d }); });
            list.forEach(function (d) { if (!has(known, d.id)) watchCb.call(CODEC_EVENT, { type: EV_ADDED, device: d }); });
        }
        known = list;
    }

    function errorOf(e) {
        var n = (e && e.name) || "", text = (e && e.message) || n || "unknown error";
        if (n === "NotAllowedError" || n === "SecurityError") return { code: PERMISSION_DENIED, text: "the player or the browser did not allow the camera" };
        if (n === "NotFoundError" || n === "OverconstrainedError") return { code: NOT_FOUND, text: "no camera fits: " + text };
        if (n === "NotReadableError" || n === "AbortError") return { code: IN_USE, text: "another program has the camera: " + text };
        return { code: OPEN_FAILED, text: text };
    }

    function answerAskers(error, message) {
        var list = askers;
        askers = [];
        asking = false;
        list.forEach(function (cb) { answer(cb, CODEC_PERMISSION, { permission: permission, error: error, message: message }); });
    }

    // ------------------------------------------------------------------------------------------------------------
    // Opening a real camera
    // ------------------------------------------------------------------------------------------------------------

    function openReal(c, device, facing) {
        var gen = generation, p = c.params;
        var v = { width: { ideal: p.width }, height: { ideal: p.height }, frameRate: { ideal: p.fps } };
        if (device && !device.hidden) v.deviceId = { exact: device.id };
        else v.facingMode = { ideal: facing === F_FRONT ? "user" : "environment" };
        var gone = function () { return gen !== generation || c.state !== ST_OPENING; };
        media().getUserMedia({ video: v, audio: false }).then(function (stream) {
            permission = P_GRANTED;
            var stopStream = function () { stream.getTracks().forEach(function (t) { t.stop(); }); };
            var track = stream.getVideoTracks()[0];
            if (gone() || !track) { stopStream(); if (!gone()) c.fail(OPEN_FAILED, "the camera has no picture"); return; }
            var set = track.getSettings ? track.getSettings() : {};
            var twin = Object.keys(cams).some(function (h) { return cams[h] !== c && cams[h].track && cams[h].track.getSettings && set.deviceId && cams[h].track.getSettings().deviceId === set.deviceId; });
            if (twin) { stopStream(); c.fail(IN_USE, "this game already has that camera open"); return; }

            var seen = facingOf(track, track.label);
            if (set.facingMode === "user") seen = F_FRONT;
            if (set.facingMode === "environment") seen = F_BACK;
            c.device = { id: set.deviceId || c.device.id, name: track.label || c.device.name, facing: seen || facing, formats: [], torch: false };
            c.track = track;
            readControls(c, track);
            c.device.torch = c.ctl.has_torch;
            if (set.frameRate) p.fps = set.frameRate;

            var video = document.createElement("video");
            video.muted = true;
            video.autoplay = true;
            video.playsInline = true;
            video.setAttribute("playsinline", "");
            video.srcObject = stream;
            c.source = video;
            c.stop = function () { stopStream(); video.srcObject = null; c.track = null; };
            track.addEventListener("ended", function () { if (c.track === track) c.disconnected("the camera was unplugged or taken away"); });
            track.addEventListener("mute", function () { if (c.track === track) c.interrupted(true, "the browser paused the camera"); });
            track.addEventListener("unmute", function () { if (c.track === track) { play(); c.interrupted(false, ""); } });
            var play = function () { var r = video.play(); if (r && r.catch) r.catch(function () { /* starts with the next touch */ }); };
            play();
            if (c.paused) video.pause();

            // Every new picture once: the browser's own callback says when; where it has none, or it stays silent (some
            // headless and embedded browsers), the video's clock does
            var running = function () { return c.source === video && !!c.stop; };
            var told = -1e9, last = -1;
            if (video.requestVideoFrameCallback) {
                var next = function (t, meta) {
                    if (!running()) return;
                    told = now();
                    c.onFrame((meta && meta.captureTime) || t);
                    video.requestVideoFrameCallback(next);
                };
                video.requestVideoFrameCallback(next);
            }
            var look = function () {
                if (!running()) return;
                if (video.readyState >= 2 && video.currentTime !== last) {
                    last = video.currentTime;
                    if (now() - told > 1000 && (told > 0 || !video.requestVideoFrameCallback || now() - opened > 1000)) c.onFrame(now());
                }
                requestAnimationFrame(look);
            };
            requestAnimationFrame(look);
            var opened = now();
            var timer = setInterval(function () {
                if (c.state !== ST_OPENING) { clearInterval(timer); return; }
                if (c.paused) opened = now();
                if (now() - opened > 12000) { clearInterval(timer); c.fail(OPEN_FAILED, "the camera opened but gave no picture in 12 seconds"); }
            }, 500);
            listDevices(); // now it tells the names
        }, function (e) {
            var r = errorOf(e);
            if (r.code === PERMISSION_DENIED) permission = P_DENIED;
            if (!gone()) c.fail(r.code, r.text);
        });
    }

    function readControls(c, track) {
        var k = c.ctl, cap = {}, set = {};
        try {
            cap = track.getCapabilities ? track.getCapabilities() : {};
            set = track.getSettings ? track.getSettings() : {};
        } catch (e) { return; }
        k.has_torch = !!cap.torch;
        if (cap.zoom && finite(cap.zoom.max)) { // browsers count in their own units; 1 = the smallest
            c.zoomUnit = cap.zoom.min > 0 ? cap.zoom.min : 1;
            k.zoom_min = cap.zoom.min / c.zoomUnit;
            k.zoom_max = cap.zoom.max / c.zoomUnit;
            k.zoom = (set.zoom || cap.zoom.min) / c.zoomUnit;
        }
        if (cap.exposureCompensation && finite(cap.exposureCompensation.max)) {
            k.exposure_min = cap.exposureCompensation.min;
            k.exposure_max = cap.exposureCompensation.max;
            k.exposure = set.exposureCompensation || 0;
        }
        var modes = cap.focusMode || [];
        k.has_focus_point = !!cap.pointsOfInterest || modes.indexOf("single-shot") >= 0;
        k.has_focus_lock = modes.indexOf("manual") >= 0 && modes.indexOf("continuous") >= 0;
        k.has_flash = false; // known when the first photo is taken
    }

    function apply(c, fn, constraint) {
        if (!c.track || !c.track.applyConstraints) return;
        c.track.applyConstraints({ advanced: [constraint] }).catch(function (e) { fail(FAILED, fn + ": " + ((e && e.message) || e)); });
    }

    // ------------------------------------------------------------------------------------------------------------
    // Test cameras: the same picture as source/src/backends/backend_test.cpp
    // ------------------------------------------------------------------------------------------------------------

    var SPECS = [
        { name: "Test camera (front)", facing: F_FRONT, w: 1280, h: 720, pixel: "NV12", controls: true },
        { name: "Test camera (back)", facing: F_BACK, w: 480, h: 640, pixel: "YUY2" },   // natively stored on its side
        { name: "Test camera (external)", facing: F_EXTERNAL, w: 320, h: 240, pixel: "RGBA" },
        { name: "Test camera (in use)", facing: F_BACK, w: 1920, h: 1080, pixel: "NV12", refuses: true }
    ];
    var testCount = 0, plugged = [true, true, true, true];
    var QR = ["11111110011001110011101111111", "10000010001011111110101000001", "10111010101001010000101011101",
              "10111010111110110101001011101", "10111010101010011011101011101", "10000010110110000010101000001",
              "11111110101010101010101111111", "00000000111100101001100000000", "10111110000000001100001111100",
              "00111000111001110111101110001", "10110110010101111000110110000", "00101001111011010001110101010",
              "10100011011000110101000001100", "00110101100100011011011110001", "01111011100010000000101111100",
              "00000101010000101000110010010", "10010111001010001101000001100", "11001001010011110001111110101",
              "10111011101101111110100010100", "10111101000101010011100000010", "10100011000110110101111110111",
              "00000000110010011010100011111", "11111110001010000011101011100", "10000010110110101001100010010",
              "10111010111110001010111110101", "10111010111100110111110101100", "10111010110101011100011111110",
              "10000010010000110110101111010", "11111110111111110001011110100"];
    // 4006381333931 as 95 modules
    var EAN = "10100011010100111010111101111010001001011001101010100001010000101000010111010010000101100110101";

    function testDevices() {
        return SPECS.slice(0, testCount).map(function (s, i) {
            return { id: "test:" + i, name: s.name, facing: s.facing, torch: !!s.controls, formats: [{ w: s.w, h: s.h, min: 1, max: 60, pixel: s.pixel }] };
        }).filter(function (d, i) { return plugged[i]; });
    }

    function openTest(c, index) {
        var s = SPECS[index];
        if (s.refuses) { setTimeout(function () { c.fail(IN_USE, "another program is using the camera"); }, 0); return; }
        var w = s.w, h = s.h, cv = document.createElement("canvas");
        cv.width = w; cv.height = h;
        var g = cv.getContext("2d", { willReadFrequently: false });
        var rect = function (x, y, rw, rh, color) { g.fillStyle = color; g.fillRect(x, y, rw, rh); };
        ["#ffffff", "#ffff00", "#00ffff", "#00ff00", "#ff00ff", "#ff0000", "#0000ff", "#000000"].forEach(function (color, i) {
            var x = Math.floor(i * w / 8);
            rect(x, 0, Math.floor((i + 1) * w / 8) - x, h, color);
        });
        var m = Math.max(2, Math.floor(Math.floor(Math.min(w, h) / 2) / 37)), q = m * 37, x, y, i;
        rect(0, h - q, q, q, "#fff");
        for (y = 0; y < 29; y++) for (x = 0; x < 29; x++) if (QR[y][x] === "1") rect((x + 4) * m, h - q + (y + 4) * m, m, m, "#000");
        var em = Math.max(1, Math.floor((w - q - 8) / 115)), ew = em * 115, eh = Math.floor(q * 2 / 3);
        rect(w - ew, h - eh, ew, eh, "#fff");
        for (i = 0; i < 95; i++) if (EAN[i] === "1") rect(w - ew + (i + 10) * em, h - eh + Math.floor(eh / 8), em, Math.floor(eh * 3 / 4), "#000");

        if (s.controls) {
            var k = c.ctl;
            k.has_torch = k.has_focus_point = k.has_focus_lock = k.has_flash = true;
            k.zoom_max = 4; k.exposure_min = -2; k.exposure_max = 2;
        }
        c.source = cv;
        c.test = index;
        var id = 0;
        var timer = setInterval(function () {
            if (c.paused) return;
            id++;
            var top = Math.floor(h / 4), sh = Math.floor(h / 8), half = Math.floor(sh / 2), cell = Math.floor(w / 20);
            rect(0, top, w, sh, "rgb(64,64,64)");
            for (var b = 0; b < 16; b++) rect((b + 2) * cell, top, cell, half, (id >> (15 - b)) & 1 ? "#fff" : "#000");
            var bw = Math.floor(w / 10), span = Math.max(1, w - bw), p = (id * Math.max(1, Math.floor(w / 120))) % (span * 2);
            if (p > span) p = span * 2 - p;
            rect(p, top + half, bw, sh - half, "rgb(255,128,0)");
            c.onFrame(now());
        }, 1000 / clamp(c.params.fps, 1, 60));
        c.stop = function () { clearInterval(timer); };
    }

    // ------------------------------------------------------------------------------------------------------------
    // Pixels
    // ------------------------------------------------------------------------------------------------------------

    var scratch = null, scratchCtx = null;
    // The source's pixels (w x h from the left), turned and flipped when asked
    function readPixels(c, w, h, rot, mirror) {
        if (!scratch) {
            scratch = document.createElement("canvas");
            scratchCtx = scratch.getContext("2d", { willReadFrequently: true });
        }
        drawTo(scratch, scratchCtx, c.source, c.size(), w, h, rot, mirror);
        return scratchCtx.getImageData(0, 0, w, h).data;
    }
    function drawTo(canvas, ctx, source, size, w, h, rot, mirror) {
        if (canvas.width !== w) canvas.width = w;
        if (canvas.height !== h) canvas.height = h;
        ctx.setTransform(1, 0, 0, 1, 0, 0);
        if (mirror) ctx.transform(-1, 0, 0, 1, w, 0);
        if (rot === 90) ctx.transform(0, 1, -1, 0, size.h, 0);
        else if (rot === 180) ctx.transform(-1, 0, 0, -1, size.w, size.h);
        else if (rot === 270) ctx.transform(0, -1, 1, 0, 0, size.w);
        ctx.drawImage(source, 0, 0);
        ctx.setTransform(1, 0, 0, 1, 0, 0);
    }

    // Puts the source into the texture behind a surface: the one that is the target now (find), or the same as last time.
    // That surface must have the source's size
    var gl = null, uploadChecked = false;
    function upload(c, find) {
        if (!gl) {
            var canvas = document.getElementById("canvas") || document.querySelector("canvas");
            gl = canvas && (canvas.getContext("webgl2") || canvas.getContext("webgl"));
            if (!gl) return fail(UNSUPPORTED, "device_camera_update: the game does not draw with WebGL");
        }
        if (find) {
            c.texture = null;
            var fb = gl.getParameter(gl.FRAMEBUFFER_BINDING);
            if (!fb || gl.getFramebufferAttachmentParameter(gl.FRAMEBUFFER, gl.COLOR_ATTACHMENT0, gl.FRAMEBUFFER_ATTACHMENT_OBJECT_TYPE) !== gl.TEXTURE)
                return fail(FAILED, "device_camera_update: no surface is the target");
            c.texture = gl.getFramebufferAttachmentParameter(gl.FRAMEBUFFER, gl.COLOR_ATTACHMENT0, gl.FRAMEBUFFER_ATTACHMENT_OBJECT_NAME);
        }
        var tex = c.texture;
        if (!tex || !gl.isTexture(tex)) return NOT_READY;
        var bound = gl.getParameter(gl.TEXTURE_BINDING_2D), flip = gl.getParameter(gl.UNPACK_FLIP_Y_WEBGL),
            pre = gl.getParameter(gl.UNPACK_PREMULTIPLY_ALPHA_WEBGL);
        if (!uploadChecked) while (gl.getError()) { /* an older error is not ours */ }
        gl.bindTexture(gl.TEXTURE_2D, tex);
        gl.pixelStorei(gl.UNPACK_FLIP_Y_WEBGL, false);
        gl.pixelStorei(gl.UNPACK_PREMULTIPLY_ALPHA_WEBGL, false);
        var bad = 0;
        try {
            gl.texSubImage2D(gl.TEXTURE_2D, 0, 0, 0, gl.RGBA, gl.UNSIGNED_BYTE, c.source);
            if (!uploadChecked) bad = gl.getError(); // slow, so only once
        } catch (e) { bad = 1; }
        gl.pixelStorei(gl.UNPACK_FLIP_Y_WEBGL, flip);
        gl.pixelStorei(gl.UNPACK_PREMULTIPLY_ALPHA_WEBGL, pre);
        gl.bindTexture(gl.TEXTURE_2D, bound);
        if (bad) return fail(FAILED, "device_camera_update: the browser refused the picture (" + bad + ")");
        uploadChecked = true;
        c.refetch = false;
        c.count();
        return c.frame;
    }

    // ------------------------------------------------------------------------------------------------------------
    // Photos
    // ------------------------------------------------------------------------------------------------------------

    function takePhoto(c, p) {
        c.photo = p;
        var finish = function (r) {
            if (c.photo !== p) return; // cancelled
            c.photo = null;
            r.camera = c.handle;
            r.path = p.name;
            if (r.error) fail(r.error, "device_camera_take_photo: " + r.message);
            else photoBytes.push(r.bytes);
            answer(p.cb, CODEC_PHOTO, r);
        };
        var encode = function (source, size, rot, flip) {
            var turned = rot % 180 !== 0, w = turned ? size.h : size.w, h = turned ? size.w : size.h;
            var cv = document.createElement("canvas");
            drawTo(cv, cv.getContext("2d"), source, size, w, h, rot, flip);
            cv.toBlob(function (blob) {
                if (!blob) { finish({ error: FAILED, message: "the browser could not make the file" }); return; }
                blob.arrayBuffer().then(function (ab) {
                    finish({ width: w, height: h, size: ab.byteLength, bytes: new Uint8Array(ab) });
                }, function (e) { finish({ error: FAILED, message: String(e) }); });
            }, /\.png$/i.test(p.path) ? "image/png" : "image/jpeg", p.quality / 100);
        };
        var fromVideo = function () {
            if (!c.frame) { finish({ error: NOT_READY, message: "no picture has arrived yet" }); return; }
            encode(c.source, c.size(), c.rotation(), p.mirrored);
        };
        if (p.fromVideo || !c.track || typeof ImageCapture === "undefined") { fromVideo(); return; }
        // some browsers never answer takePhoto: the live picture then (finish takes the first result only)
        setTimeout(function () { if (c.photo === p) fromVideo(); }, 8000);
        try {
            var ic = new ImageCapture(c.track);
            var go = function (opts) {
                return ic.takePhoto(opts).then(function (blob) { return createImageBitmap(blob); }).then(function (bmp) {
                    encode(bmp, { w: bmp.width, h: bmp.height }, c.rotation(), p.mirrored); // a bitmap is already upright
                });
            };
            var opts = p.flash === 2 ? { fillLightMode: "flash" } : p.flash === 1 ? { fillLightMode: "auto" } : undefined;
            go(opts).catch(function () { return opts ? go(undefined) : Promise.reject(); }).catch(fromVideo);
        } catch (e) { fromVideo(); }
    }

    // ------------------------------------------------------------------------------------------------------------
    // Codes: the browser's BarcodeDetector where it knows every kind asked for, else ZXing (WebAssembly) in a worker
    // ------------------------------------------------------------------------------------------------------------

    // [DeviceCameraCode, BarcodeDetector's name, ZXing's name]
    var KINDS = [[1, "qr_code", "QRCode"], [2, "", "MicroQRCode"], [4, "data_matrix", "DataMatrix"], [8, "aztec", "Aztec"], [16, "pdf417", "PDF417"],
                 [32, "ean_13", "EAN13"], [64, "ean_8", "EAN8"], [128, "upc_a", "UPCA"], [256, "upc_e", "UPCE"], [512, "code_128", "Code128"],
                 [1024, "code_39", "Code39"], [2048, "code_93", "Code93"], [4096, "codabar", "Codabar"], [8192, "itf", "ITF"]];
    var native = null; // names the BarcodeDetector knows
    var worker = null, jobs = {}, nextJob = 1, workerError = "";

    function nativeFormats() {
        if (native) return Promise.resolve(native);
        if (typeof BarcodeDetector === "undefined" || (typeof GMCAMERA_NO_BARCODE_DETECTOR !== "undefined")) return Promise.resolve(native = []);
        return BarcodeDetector.getSupportedFormats().then(function (f) { return native = f; }, function () { return native = []; });
    }

    // Where the game's own files are: next to this script
    var here = (function () {
        var s = document.currentScript && document.currentScript.src;
        return s ? s.replace(/[^\/]*$/, "") : new URL("html5game/", document.baseURI).href;
    })();

    function workerMain() { // runs in the worker
        var ready = null;
        self.onmessage = function (e) {
            var d = e.data;
            if (d.base) {
                ready = (function () {
                    importScripts(d.base + "gmcamera_zxing_reader.js");
                    return fetch(d.base + "gmcamera_zxing_reader.wasm").then(function (r) {
                        if (!r.ok) throw new Error("HTTP " + r.status);
                        return r.arrayBuffer();
                    }).then(function (wasm) {
                        ZXingWASM.prepareZXingModule({ overrides: { wasmBinary: wasm } });
                    });
                });
                try { ready = ready(); } catch (x) { ready = Promise.reject(x); }
                ready.catch(function () { });
                return;
            }
            ready.then(function () {
                return ZXingWASM.readBarcodes(new ImageData(new Uint8ClampedArray(d.rgba), d.w, d.h),
                    { formats: d.formats, tryHarder: d.thorough, tryRotate: d.thorough, tryInvert: d.thorough, maxNumberOfSymbols: 16 });
            }).then(function (found) {
                self.postMessage({ job: d.job, codes: found.filter(function (r) { return r.isValid !== false && !r.error; }).map(function (r) {
                    var p = r.position;
                    return { name: r.format, text: r.text, p: [p.topLeft, p.topRight, p.bottomRight, p.bottomLeft].map(function (q) { return [q.x, q.y]; }) };
                }) });
            }, function (x) { self.postMessage({ job: d.job, error: String((x && x.message) || x) }); });
        };
    }
    function zxing(img, formats, thorough) {
        if (!worker) {
            try {
                worker = new Worker(URL.createObjectURL(new Blob(["(" + workerMain + ")()"], { type: "text/javascript" })));
            } catch (e) { return Promise.reject(new Error("this page allows no workers: " + e.message)); }
            worker.onmessage = function (e) {
                var j = jobs[e.data.job];
                delete jobs[e.data.job];
                if (!j) return;
                if (e.data.error) j.no(new Error("the code reader could not start: " + e.data.error));
                else j.yes(e.data.codes);
            };
            worker.onerror = function (e) {
                workerError = e.message || "worker error";
                Object.keys(jobs).forEach(function (k) { var j = jobs[k]; delete jobs[k]; j.no(new Error(workerError)); });
            };
            worker.postMessage({ base: here });
        }
        return new Promise(function (yes, no) {
            var id = nextJob++;
            jobs[id] = { yes: yes, no: no };
            var names = KINDS.filter(function (k) { return !formats || (formats & k[0]); }).map(function (k) { return k[2]; });
            var copy = img.data.slice(0);
            worker.postMessage({ job: id, rgba: copy.buffer, w: img.width, h: img.height, formats: names, thorough: thorough }, [copy.buffer]);
        });
    }
    function kindOf(name, col) {
        if (col === 2) {
            if (/^QRCode/.test(name)) name = "QRCode";
            if (/^Code39/.test(name)) name = "Code39";
            if (/^Aztec/.test(name)) name = "Aztec";
            if (name === "ISBN") name = "EAN13";
            if (name === "ITF14") name = "ITF";
            if (name === "CompactPDF417") name = "PDF417";
        }
        for (var i = 0; i < KINDS.length; i++) if (KINDS[i][col] === name) return KINDS[i][0];
        return 0;
    }
    // source: a canvas. Answers [{format, text, p: 4 points in pixels}]
    function findCodes(canvas, ctx, formats, thorough) {
        return nativeFormats().then(function (have) {
            // Any: the browser's own reader is good enough when it knows the usual kinds
            var want = KINDS.filter(function (k) { return formats ? formats & k[0] : k[0] !== 2 && k[0] !== 4096; });
            var all = have.length && want.every(function (k) { return k[1] && have.indexOf(k[1]) >= 0; });
            var read = function () {
                return zxing(ctx.getImageData(0, 0, canvas.width, canvas.height), formats, thorough).then(function (found) {
                    return found.map(function (f) { return { format: kindOf(f.name, 2), text: f.text, p: f.p }; });
                });
            };
            if (all) {
                return new BarcodeDetector({ formats: want.map(function (k) { return k[1]; }) }).detect(canvas).then(function (found) {
                    return found.map(function (f) { return { format: kindOf(f.format, 1), text: f.rawValue, p: f.cornerPoints.map(function (q) { return [q.x, q.y]; }) }; });
                }).catch(function () { native = []; return read(); }); // it is there but its service isn't: ZXing from now on
            }
            return read();
        }).then(function (codes) { return codes.filter(function (c) { return c.format && (!formats || (formats & c.format)); }); });
    }

    function scanSoon(c) {
        var s = c.scan;
        if (!s || s.busy || now() < s.next || s.frame === c.frame) return;
        s.busy = true;
        s.frame = c.frame;
        s.next = now() + s.o.interval;
        var rot = c.rotation(), mirror = c.mirrored(), size = c.size(), o = s.o;
        var a = shownToStored(rot, mirror, [o.x, o.y]), b = shownToStored(rot, mirror, [o.x + o.w, o.y + o.h]);
        var x0 = Math.floor(Math.min(a[0], b[0]) * size.w), y0 = Math.floor(Math.min(a[1], b[1]) * size.h);
        var w = Math.ceil(Math.max(a[0], b[0]) * size.w) - x0, h = Math.ceil(Math.max(a[1], b[1]) * size.h) - y0;
        if (w < 16 || h < 16) { s.busy = false; return; }
        var scale = Math.min(1, 1280 / Math.max(w, h)), cw = Math.max(1, Math.round(w * scale)), ch = Math.max(1, Math.round(h * scale));
        if (!s.canvas) { s.canvas = document.createElement("canvas"); s.ctx = s.canvas.getContext("2d", { willReadFrequently: true }); }
        if (s.canvas.width !== cw) s.canvas.width = cw;
        if (s.canvas.height !== ch) s.canvas.height = ch;
        s.ctx.drawImage(c.source, x0, y0, w, h, 0, 0, cw, ch);
        findCodes(s.canvas, s.ctx, o.formats, o.thorough).then(function (found) {
            s.busy = false;
            if (c.scan !== s) return;
            var codes = found.map(function (f) {
                var k = [];
                f.p.forEach(function (q) {
                    var z = storedToShown(rot, mirror, [(q[0] * w / cw + x0) / size.w, (q[1] * h / ch + y0) / size.h]);
                    k.push(z[0], z[1]);
                });
                return { format: f.format, text: f.text, corners: k };
            });
            var same = codes.length === s.last.length && codes.every(function (x) { return s.last.some(function (y) { return x.format === y.format && x.text === y.text; }); });
            // one blurred look is not "gone": wait for three in a row
            if (!codes.length && s.last.length && ++s.missing < 3) return;
            if (codes.length) s.missing = 0;
            if (same && !(o.follow && codes.length)) return;
            s.last = codes;
            s.cb.call(CODEC_SCAN, { camera: c.handle, codes: codes });
        }, function (e) {
            s.busy = false;
            if (c.scan !== s) return;
            var msg = (e && e.message) || String(e);
            fail(FAILED, "device_camera_scan_start: " + msg);
            s.cb.call(CODEC_SCAN, { camera: c.handle, error: FAILED, message: msg, codes: [] });
            c.scanStop();
        });
    }

    // ------------------------------------------------------------------------------------------------------------
    // The functions
    // ------------------------------------------------------------------------------------------------------------

    var api = {};

    api.GMCamera_queue_buffer = function (ab, size) { queuedBuffers.push({ ab: ab, size: size }); return 1; };
    api.GMCamera_invocation_handler = function (ab, size) {
        if (!queue.length) return 0;
        var room = Math.min(size, ab.byteLength), u8 = new Uint8Array(ab), pos = 3, n = 0; // an array of packets: tag, u16 count
        while (n < queue.length && n < 65535 && pos + queue[n].length <= room) { u8.set(queue[n], pos); pos += queue[n].length; n++; }
        if (n === 0) return -(queue[0].length + 3); // the dispatcher grows its buffer and asks again
        u8[0] = TAG_ARRAY; u8[1] = n & 255; u8[2] = n >> 8;
        queue.splice(0, n);
        return pos;
    };

    api.device_camera_get_version = function () { return "GMCamera " + VERSION + " (HTML5 getUserMedia; BarcodeDetector / ZXing-C++ WebAssembly)"; };
    api.device_camera_last_error = function () { return lastError; };
    api.device_camera_is_supported = function () { return supported() ? 1 : 0; };
    api.device_camera_get_open_count = function () { return Object.keys(cams).length; };
    api.device_camera_shutdown = function () {
        generation++;
        Object.keys(cams).forEach(function (h) { cams[h].close(); });
        api.device_camera_unwatch();
        if (askers.length) answerAskers(CANCELLED, "device_camera_shutdown");
        if (worker) { worker.terminate(); worker = null; jobs = {}; }
        return 0;
    };
    api.device_camera_set_test_devices = function (count) {
        if (!(count >= 0 && count <= 4)) return fail(INVALID_ARGUMENT, "device_camera_set_test_devices: 0 to 4");
        testCount = count | 0;
        plugged = [true, true, true, true];
        dropTests(function (i) { return i >= testCount; });
        setTimeout(checkDevices, 0);
        return OK;
    };
    api.device_camera_test_set_plugged = function (index, on) {
        if (!(index >= 0 && index < testCount)) return fail(NOT_FOUND, "device_camera_test_set_plugged: no test camera with that number");
        plugged[index | 0] = !!on;
        if (!on) dropTests(function (i) { return i === (index | 0); });
        setTimeout(checkDevices, 0);
        return OK;
    };
    function dropTests(which) {
        Object.keys(cams).forEach(function (h) { if (cams[h].test !== undefined && which(cams[h].test)) cams[h].disconnected("the test camera was unplugged"); });
    }

    api.device_camera_get_permission = function () { return supported() ? permission : P_RESTRICTED; };
    api.device_camera_request_permission = function (ab) {
        var cb = new Reader(ab).fn(), gen = generation;
        if (!supported()) {
            var msg = "browsers give the camera only to https pages (and localhost)";
            fail(PERMISSION_DENIED, msg);
            answer(cb, CODEC_PERMISSION, { permission: P_RESTRICTED, error: PERMISSION_DENIED, message: msg });
            return OK;
        }
        askers.push(cb);
        if (asking) return OK;
        if (permission === P_GRANTED) { answerAskers(OK, ""); return OK; }
        asking = true;
        media().getUserMedia({ video: true, audio: false }).then(function (s) {
            s.getTracks().forEach(function (t) { t.stop(); });
            permission = P_GRANTED;
            listDevices();
            if (gen === generation) answerAskers(OK, "");
        }, function (e) {
            var r = errorOf(e);
            if (r.code === PERMISSION_DENIED) permission = P_DENIED;
            fail(r.code, r.text);
            if (gen === generation) answerAskers(r.code, r.text);
        });
        return OK;
    };

    api.device_camera_get_devices = function (ab, size) {
        return writeTo(ab, size, function (w) { var d = allDevices(); w.i32(d.length); d.forEach(function (x) { putInfo(w, x); }); });
    };
    api.device_camera_watch = function (ab) {
        api.device_camera_unwatch();
        known = allDevices();
        watchCb = new Reader(ab).fn();
        return OK;
    };
    api.device_camera_unwatch = function () { if (watchCb) watchCb.release(); watchCb = null; return OK; };

    api.device_camera_open = function (ab) {
        var r = new Reader(ab), id = r.str(), o = { width: 1280, height: 720, fps: 30, facing: 0, mirror: 0 };
        if (r.bool()) {
            o.width = r.opt(R.i32, o.width); o.height = r.opt(R.i32, o.height); o.fps = r.opt(R.f64, o.fps);
            o.facing = r.opt(R.i32, 0); o.mirror = r.opt(R.i32, 0); r.opt(R.bool, false); // rgba: it is always RGBA here
        }
        var cb = r.fn();
        var refuse = function (code, msg) {
            fail(code, "device_camera_open: " + msg);
            answer(cb, CODEC_EVENT, { type: EV_FAILED, error: code, message: msg });
            return code;
        };
        if (o.width < 16 || o.height < 16 || o.width > 8192 || o.height > 8192) return refuse(INVALID_ARGUMENT, "width and height must be 16 to 8192");
        if (!(o.fps >= 1 && o.fps <= 240)) return refuse(INVALID_ARGUMENT, "fps must be 1 to 240");
        if (o.facing < 0 || o.facing > 3) return refuse(INVALID_ARGUMENT, "bad facing");
        if (o.mirror < 0 || o.mirror > 2) return refuse(INVALID_ARGUMENT, "bad mirror");

        var all = allDevices(), pick = null;
        if (id) {
            pick = all.filter(function (d) { return d.id === id; })[0];
            // the list may still be on its way: let the browser decide about its own ids
            if (!pick && !listed && !/^(test|ext|browser):/.test(id)) pick = { id: id, name: "", facing: F_UNKNOWN, formats: [], torch: false };
            if (!pick) return refuse(NOT_FOUND, "no camera with the id \"" + id + "\"");
        } else {
            if (o.facing) pick = all.filter(function (d) { return d.facing === o.facing; })[0];
            // a browser often doesn't say which way a camera looks: ask it for one
            if (!pick && supported() && (real.length || !listed)) pick = { id: "", hidden: true, name: "", facing: o.facing, formats: [], torch: false };
            if (!pick && !o.facing) pick = all[0];
            if (!pick) return refuse(NOT_FOUND, all.length ? "no camera with that facing" : "this device has no camera");
        }
        if (pick.id && Object.keys(cams).some(function (h) { return cams[h].state !== ST_FAILED && cams[h].device.id === pick.id; }))
            return refuse(IN_USE, "this game already has that camera open");

        var c = new Cam(nextHandle++, pick, { width: o.width, height: o.height, fps: o.fps }, o.mirror, cb);
        cams[c.handle] = c;
        if (/^test:/.test(pick.id)) openTest(c, +pick.id.slice(5));
        else if (/^ext:/.test(pick.id)) {
            c.ext = pick.id;
            c.stop = function () { };
        } else if (!supported()) {
            setTimeout(function () { c.fail(PERMISSION_DENIED, "browsers give the camera only to https pages (and localhost)"); }, 0);
        } else openReal(c, pick, o.facing);
        return c.handle;
    };
    api.device_camera_close = function (h) {
        var c = need(h, "device_camera_close");
        if (!c) return INVALID_HANDLE;
        c.close();
        return OK;
    };
    api.device_camera_get_state = function (h) { var c = cam(h); return c ? c.state : ST_CLOSED; };
    api.device_camera_get_device = function (h, ab, size) {
        var c = need(h, "device_camera_get_device");
        return writeTo(ab, size, function (w) { w.bool(!!c); if (c) putInfo(w, c.device); });
    };
    api.device_camera_set_paused = function (h, on) {
        var c = need(h, "device_camera_set_paused");
        if (!c) return INVALID_HANDLE;
        if (c.state === ST_FAILED) return fail(DISCONNECTED, "device_camera_set_paused: the camera is gone");
        c.paused = !!on;
        if (on && c.state === ST_RUNNING) c.state = ST_PAUSED;
        else if (!on && c.state === ST_PAUSED) c.state = ST_RUNNING;
        if (c.source && c.source.pause) {
            if (on) c.source.pause();
            else { var p = c.source.play(); if (p && p.catch) p.catch(function () { }); }
        }
        return OK;
    };
    api.device_camera_get_stats = function (h, ab, size) {
        var c = need(h, "device_camera_get_stats");
        return writeTo(ab, size, function (w) { w.bool(!!c); if (c) { w.f64(c.captured); w.f64(c.delivered); w.f64(c.skipped); w.f64(c.fps()); } });
    };

    api.device_camera_get_frame_id = function (h) { var c = cam(h); return c ? c.frame : 0; };
    api.device_camera_get_width = function (h) { var c = cam(h); return c && c.frame ? c.shownSize().w : 0; };
    api.device_camera_get_height = function (h) { var c = cam(h); return c && c.frame ? c.shownSize().h : 0; };
    api.device_camera_set_mirror = function (h, mode) {
        var c = need(h, "device_camera_set_mirror");
        if (!c) return INVALID_HANDLE;
        if (!(mode >= 0 && mode <= 2)) return fail(INVALID_ARGUMENT, "device_camera_set_mirror: bad mode");
        c.mirror = mode | 0;
        c.refetch = true;
        return OK;
    };
    api.device_camera_is_mirrored = function (h) { var c = cam(h); return c && c.mirrored() ? 1 : 0; };
    api.device_camera_set_rotation = function (h, deg) {
        var c = need(h, "device_camera_set_rotation");
        if (!c) return INVALID_HANDLE;
        if ([-1, 0, 90, 180, 270].indexOf(deg) < 0) return fail(INVALID_ARGUMENT, "device_camera_set_rotation: -1, 0, 90, 180 or 270");
        c.override = deg;
        c.refetch = true;
        return OK;
    };
    api.device_camera_read_rgba = function (ab) {
        var r = new Reader(ab), h = r.i32(), offset = r.i32(), mirrored = r.bool(), b = takeBuffer();
        var c = need(h, "device_camera_read_rgba");
        if (!c) return INVALID_HANDLE;
        if (!c.frame) return 0;
        var z = c.shownSize(), bytes = z.w * z.h * 4;
        if (!b.ab || offset < 0 || offset + bytes > Math.min(b.size, b.ab.byteLength))
            return fail(INVALID_ARGUMENT, "device_camera_read_rgba: the buffer needs " + bytes + " bytes from offset");
        new Uint8Array(b.ab, offset, bytes).set(readPixels(c, z.w, z.h, c.rotation(), mirrored && c.mirrored()));
        c.count();
        return c.frame;
    };
    // The road without WebGL's help: the same 64-byte header and RGBA pixels as natively
    api.__device_camera_fetch = function (ab) {
        var r = new Reader(ab), h = r.i32(), after = r.f64(), b = takeBuffer();
        var c = need(h, "device_camera_update");
        if (!c || !c.frame || (c.frame <= after && !c.refetch)) return 0;
        var s = c.size(), w = s.w & ~3, bytes = 64 + w * s.h * 4;
        if (!b.ab || Math.min(b.size, b.ab.byteLength) < bytes) return -bytes;
        c.refetch = false;
        new Uint8Array(b.ab, 0, 64).fill(0);
        var dv = new DataView(b.ab);
        dv.setFloat64(0, c.frame, true);
        [w, s.h, 2, c.rotation(), c.mirrored() ? 1 : 0, 0, 1, 64, 0].forEach(function (v, i) { dv.setInt32(8 + i * 4, v, true); });
        dv.setFloat64(48, c.time / 1000, true);
        new Uint8Array(b.ab, 64, bytes - 64).set(readPixels(c, w, s.h, 0, false));
        c.count();
        return bytes;
    };
    api.__device_camera_web = function (h, what) {
        var c = need(h, "device_camera_update");
        if (!c) return INVALID_HANDLE;
        if (!c.frame) return 0;
        if (what === 0) return c.size().w;
        if (what === 1) return c.size().h;
        if (what === 2) return c.rotation();
        return upload(c, what === 3);
    };

    // --- controls

    api.device_camera_get_controls = function (h, ab, size) {
        var c = need(h, "device_camera_get_controls");
        return writeTo(ab, size, function (w) { w.bool(!!c); if (c) putControls(w, c.ctl); });
    };
    function control(h, fn) { // the camera, or the error in .bad
        var c = need(h, fn);
        if (!c) return { bad: INVALID_HANDLE };
        if (c.state === ST_OPENING) return { bad: fail(NOT_READY, fn + ": the camera is still opening") };
        if (c.state === ST_FAILED) return { bad: fail(DISCONNECTED, fn + ": the camera is gone") };
        return { c: c, k: c.ctl };
    }
    api.device_camera_set_torch = function (h, on) {
        var fn = "device_camera_set_torch", x = control(h, fn);
        if (!x.c) return x.bad;
        if (!x.k.has_torch) return fail(UNSUPPORTED, fn + ": this camera has no torch");
        x.k.torch = !!on;
        apply(x.c, fn, { torch: !!on });
        return OK;
    };
    api.device_camera_set_zoom = function (h, zoom) {
        var fn = "device_camera_set_zoom", x = control(h, fn);
        if (!x.c) return x.bad;
        if (!finite(zoom)) return fail(INVALID_ARGUMENT, fn + ": bad zoom");
        if (x.k.zoom_max <= x.k.zoom_min) return fail(UNSUPPORTED, fn + ": this camera can't zoom");
        x.k.zoom = clamp(zoom, x.k.zoom_min, x.k.zoom_max);
        apply(x.c, fn, { zoom: x.k.zoom * (x.c.zoomUnit || 1) });
        return OK;
    };
    api.device_camera_set_exposure = function (h, ev) {
        var fn = "device_camera_set_exposure", x = control(h, fn);
        if (!x.c) return x.bad;
        if (!finite(ev)) return fail(INVALID_ARGUMENT, fn + ": bad value");
        if (x.k.exposure_max <= x.k.exposure_min) return fail(UNSUPPORTED, fn + ": this camera has no exposure compensation");
        x.k.exposure = clamp(ev, x.k.exposure_min, x.k.exposure_max);
        apply(x.c, fn, { exposureCompensation: x.k.exposure });
        return OK;
    };
    api.device_camera_set_focus_point = function (h, px, py) {
        var fn = "device_camera_set_focus_point";
        if (!(px >= 0 && px <= 1 && py >= 0 && py <= 1)) return fail(INVALID_ARGUMENT, fn + ": x and y must be 0 to 1");
        var x = control(h, fn);
        if (!x.c) return x.bad;
        if (!x.k.has_focus_point) return fail(UNSUPPORTED, fn + ": this camera can't focus on a point");
        var p = shownToStored(x.c.rotation(), x.c.mirrored(), [px, py]), c = x.c;
        apply(c, fn, { pointsOfInterest: [{ x: p[0], y: p[1] }], focusMode: "single-shot" });
        clearTimeout(c.focusTimer);
        c.focusTimer = setTimeout(function () { if (c.track && !c.ctl.focus_mode) apply(c, fn, { focusMode: "continuous" }); }, 5000);
        return OK;
    };
    api.device_camera_set_focus_mode = function (h, mode) {
        var fn = "device_camera_set_focus_mode";
        if (!(mode >= 0 && mode <= 1)) return fail(INVALID_ARGUMENT, fn + ": bad mode");
        var x = control(h, fn);
        if (!x.c) return x.bad;
        if (!x.k.has_focus_lock) return fail(UNSUPPORTED, fn + ": this camera can't lock its focus");
        x.k.focus_mode = mode | 0;
        apply(x.c, fn, { focusMode: mode ? "manual" : "continuous" });
        return OK;
    };

    // --- photos

    api.__device_camera_take_photo = function (ab) {
        var r = new Reader(ab), h = r.i32(), p = { name: r.str(), path: r.str(), quality: 90, flash: 0, fromVideo: false, mirrored: false };
        if (r.bool()) {
            p.quality = clamp(r.opt(R.i32, 90), 1, 100);
            p.flash = r.opt(R.i32, 0);
            p.fromVideo = r.opt(R.bool, false);
            p.mirrored = r.opt(R.bool, false);
        }
        p.cb = r.fn();
        var no = function (code, msg) {
            answer(p.cb, CODEC_PHOTO, { error: code, message: msg, camera: h, path: p.name });
            return fail(code, "device_camera_take_photo: " + msg);
        };
        var c = cam(h);
        if (!c) return no(INVALID_HANDLE, "not an open camera");
        if (c.state === ST_OPENING) return no(NOT_READY, "the camera is still opening");
        if (c.state === ST_FAILED) return no(DISCONNECTED, "the camera is gone");
        if (!/.\.(jpe?g|png)$/i.test(p.path)) return no(INVALID_ARGUMENT, "the path must end in .jpg, .jpeg or .png");
        if (c.photo) return no(BUSY, "this camera is already taking a photo");
        p.mirrored = p.mirrored && c.mirrored();
        takePhoto(c, p);
        return OK;
    };
    api.__device_camera_photo_read = function () {
        var b = takeBuffer(), bytes = photoBytes[0];
        if (!bytes) return fail(NOT_FOUND, "no finished photo");
        if (!b.ab || Math.min(b.size, b.ab.byteLength) < bytes.length) return fail(INVALID_ARGUMENT, "the buffer needs " + bytes.length + " bytes");
        photoBytes.shift();
        new Uint8Array(b.ab, 0, bytes.length).set(bytes);
        return bytes.length;
    };

    // --- codes

    api.device_camera_scan_start = function (ab) {
        var r = new Reader(ab), h = r.i32(), o = { formats: 0, interval: 150, x: 0, y: 0, w: 1, h: 1, thorough: true, follow: false };
        if (r.bool()) {
            o.formats = r.opt(R.i32, 0);
            o.interval = Math.max(30, r.opt(R.i32, 150));
            o.x = r.opt(R.f64, 0); o.y = r.opt(R.f64, 0);
            o.w = r.opt(R.f64, 1 - o.x); o.h = r.opt(R.f64, 1 - o.y);
            o.thorough = r.opt(R.bool, true);
            o.follow = r.opt(R.bool, false);
        }
        var cb = r.fn(), c = need(h, "device_camera_scan_start");
        var no = function (code, msg) { cb.release(); return msg ? fail(code, "device_camera_scan_start: " + msg) : code; };
        if (!c) return no(INVALID_HANDLE);
        if (c.state === ST_FAILED) return no(DISCONNECTED, "the camera is gone");
        if (o.formats < 0 || o.formats > 16383) return no(INVALID_ARGUMENT, "bad formats");
        if (!(o.x >= 0 && o.y >= 0 && o.w > 0 && o.h > 0 && o.x + o.w <= 1.0001 && o.y + o.h <= 1.0001)) return no(INVALID_ARGUMENT, "the region must be inside 0 to 1");
        c.scanStop();
        c.scan = { o: o, cb: cb, last: [], missing: 0, next: 0, frame: 0, busy: false };
        if (c.frame) scanSoon(c);
        return OK;
    };
    api.device_camera_scan_stop = function (h) {
        var c = need(h, "device_camera_scan_stop");
        if (!c) return INVALID_HANDLE;
        c.scanStop();
        return OK;
    };
    api.device_camera_scan_buffer = function (ab) {
        var r = new Reader(ab), offset = r.i32(), w = r.i32(), h = r.i32(), formats = r.i32(), cb = r.fn(), b = takeBuffer();
        var no = function (msg) {
            answer(cb, CODEC_SCAN, { error: INVALID_ARGUMENT, message: msg, codes: [] });
            return fail(INVALID_ARGUMENT, "device_camera_scan_buffer: " + msg);
        };
        if (w < 16 || h < 16 || w > 16384 || h > 16384) return no("width and height must be 16 to 16384");
        if (formats < 0 || formats > 16383) return no("bad formats");
        if (!b.ab || offset < 0 || offset + w * h * 4 > Math.min(b.size, b.ab.byteLength)) return no("the buffer is smaller than width * height * 4");
        var cv = document.createElement("canvas"), ctx = cv.getContext("2d", { willReadFrequently: true }), gen = generation;
        cv.width = w; cv.height = h;
        ctx.putImageData(new ImageData(new Uint8ClampedArray(b.ab.slice(offset, offset + w * h * 4)), w, h), 0, 0);
        findCodes(cv, ctx, formats, true).then(function (found) {
            if (gen !== generation) return;
            answer(cb, CODEC_SCAN, { codes: found.map(function (f) {
                var k = [];
                f.p.forEach(function (q) { k.push(q[0] / w, q[1] / h); });
                return { format: f.format, text: f.text, corners: k };
            }) });
        }, function (e) {
            if (gen !== generation) return;
            var msg = (e && e.message) || String(e);
            fail(FAILED, "device_camera_scan_buffer: " + msg);
            answer(cb, CODEC_SCAN, { error: FAILED, message: msg, codes: [] });
        });
        return OK;
    };

    // ------------------------------------------------------------------------------------------------------------
    // For other extensions (docs/FRAME_HANDOFF.md)
    // ------------------------------------------------------------------------------------------------------------

    window.GMCameraFrames = {
        version: 1,
        latest: function (h, after) {
            var c = cam(h);
            if (!c || !c.frame || c.frame <= (after || 0)) return null;
            var s = c.size();
            return { id: c.frame, source: c.source, width: s.w, height: s.h, rotation: c.rotation(), mirrored: c.mirrored(),
                     facing: ["unknown", "front", "back", "external"][c.device.facing], timestamp: c.time };
        },
        openCameras: function () { return Object.keys(cams).map(Number); },
        createSource: function (id, name, facing, width, height, fps) {
            var dev = { id: "ext:" + id, name: name || id, facing: { front: F_FRONT, back: F_BACK, external: F_EXTERNAL }[facing] || F_UNKNOWN,
                        formats: [{ w: width, h: height, min: 1, max: fps || 30, pixel: "RGBA" }], torch: false };
            if (!id || Object.keys(sources).some(function (k) { return sources[k].device.id === dev.id; })) return INVALID_ARGUMENT;
            var n = nextSource++;
            sources[n] = { device: dev };
            checkDevices();
            return n;
        },
        pushSource: function (src, picture, rotation) {
            var s = sources[src];
            if (!s) return INVALID_HANDLE;
            var sent = 0;
            Object.keys(cams).forEach(function (h) {
                var c = cams[h];
                if (c.ext !== s.device.id) return;
                c.source = picture;
                c.frameRotation = rotation || 0;
                c.onFrame(now());
                sent++;
            });
            return sent ? OK : 1; // nobody has it open
        },
        destroySource: function (src) {
            var s = sources[src];
            if (!s) return;
            delete sources[src];
            Object.keys(cams).forEach(function (h) { if (cams[h].ext === s.device.id) cams[h].disconnected("the source is gone"); });
            checkDevices();
        }
    };

    if (media()) {
        refreshPermission();
        listDevices();
        if (media().addEventListener) media().addEventListener("devicechange", listDevices);
    }

    // The names GameMaker calls (externalName in GMCamera.yy)
    Object.keys(api).forEach(function (k) { window["__EXT_NATIVE__" + k] = api[k]; });
})();
