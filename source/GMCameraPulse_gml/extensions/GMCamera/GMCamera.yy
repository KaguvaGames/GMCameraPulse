{
  "$GMExtension": "",
  "%Name": "GMCamera",
  "androidactivityinject": null,
  "androidclassname": "GMCamera",
  "androidcodeinjection": "\r\n<YYAndroidManifestManifestInject>\r\n<uses-permission android:name=\"android.permission.CAMERA\" />\r\n<uses-feature android:name=\"android.hardware.camera.any\" android:required=\"${YYEXTOPT_GMCamera_android_camera_required}\" />\r\n<uses-feature android:name=\"android.hardware.camera\" android:required=\"false\" />\r\n<uses-feature android:name=\"android.hardware.camera.autofocus\" android:required=\"false\" />\r\n<uses-feature android:name=\"android.hardware.camera.flash\" android:required=\"false\" />\r\n</YYAndroidManifestManifestInject>\r\n\r\n<YYAndroidGradleDependencies>\r\nimplementation 'androidx.camera:camera-core:1.5.3'\r\nimplementation 'androidx.camera:camera-camera2:1.5.3'\r\nimplementation 'androidx.camera:camera-lifecycle:1.5.3'\r\n</YYAndroidGradleDependencies>\r\n",
  "androidinject": null,
  "androidmanifestinject": null,
  "androidPermissions": [],
  "androidProps": true,
  "androidsourcedir": "",
  "author": "",
  "classname": "GMCamera",
  "copyToTargets": -1,
  "description": "GMCamera: camera capture, photos, QR and barcode scanning",
  "exportToGame": true,
  "extensionVersion": "1.0.0",
  "files": [
    {
      "$GMExtensionFile": "v1",
      "%Name": "",
      "constants": [],
      "copyToTargets": 9223372036854775775,
      "filename": "GMCamera.ext",
      "final": "device_camera_shutdown",
      "functions": [
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_get_version",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__device_camera_get_version",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_get_version",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_last_error",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__device_camera_last_error",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_last_error",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_is_supported",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_is_supported",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_is_supported",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_shutdown",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_shutdown",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_shutdown",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_get_open_count",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_open_count",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_get_open_count",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_test_devices",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} count\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_test_devices",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_set_test_devices",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_test_set_plugged",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} index\n@param {Real} plugged\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_test_set_plugged",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_test_set_plugged",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_get_permission",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_permission",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_get_permission",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_request_permission",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_request_permission",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__device_camera_request_permission",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_get_devices",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_devices",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__device_camera_get_devices",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_watch",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_watch",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__device_camera_watch",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_unwatch",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_unwatch",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_unwatch",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_open",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_open",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__device_camera_open",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_close",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} camera\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_close",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_close",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_get_state",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} camera\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_state",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_get_state",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_get_device",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_device",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__device_camera_get_device",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_paused",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} paused\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_paused",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_set_paused",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_get_stats",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_stats",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__device_camera_get_stats",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_get_frame_id",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} camera\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_frame_id",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_get_frame_id",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_get_width",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} camera\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_width",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_get_width",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_get_height",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} camera\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_height",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_get_height",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_mirror",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} mode\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_mirror",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_set_mirror",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_is_mirrored",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} camera\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_is_mirrored",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_is_mirrored",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_rotation",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} degrees\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_rotation",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_set_rotation",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_read_rgba",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_read_rgba",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__device_camera_read_rgba",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "____device_camera_fetch",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE____device_camera_fetch",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "____device_camera_fetch",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_web",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} what\n@returns {Real}",
          "externalName": "__EXT_NATIVE____device_camera_web",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__device_camera_web",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_get_controls",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_controls",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__device_camera_get_controls",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_torch",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} on\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_torch",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_set_torch",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_zoom",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} zoom\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_zoom",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_set_zoom",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_exposure",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} ev\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_exposure",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_set_exposure",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_focus_point",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} x\n@param {Real} y\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_focus_point",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_set_focus_point",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_focus_mode",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} mode\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_focus_mode",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_set_focus_mode",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "____device_camera_take_photo",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE____device_camera_take_photo",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "____device_camera_take_photo",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "____device_camera_photo_read",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE____device_camera_photo_read",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "____device_camera_photo_read",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_scan_start",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_scan_start",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__device_camera_scan_start",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_scan_stop",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} camera\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_scan_stop",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "device_camera_scan_stop",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_scan_buffer",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_scan_buffer",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__device_camera_scan_buffer",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__GMCamera_invocation_handler",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _buffer_ptr\n@param {Real} _buffer_size",
          "externalName": "__EXT_NATIVE__GMCamera_invocation_handler",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__GMCamera_invocation_handler",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__GMCamera_queue_buffer",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _buffer_ptr\n@param {Real} _buffer_size",
          "externalName": "__EXT_NATIVE__GMCamera_queue_buffer",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__GMCamera_queue_buffer",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        }
      ],
      "init": "",
      "kind": 4,
      "name": "",
      "origname": "",
      "ProxyFiles": [
        {
          "$GMProxyFile": "",
          "%Name": "GMCamera.dll",
          "name": "GMCamera.dll",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 6
        },
        {
          "$GMProxyFile": "",
          "%Name": "libGMCamera.dylib",
          "name": "libGMCamera.dylib",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 1
        },
        {
          "$GMProxyFile": "",
          "%Name": "libGMCamera.so",
          "name": "libGMCamera.so",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 7
        }
      ],
      "resourceType": "GMExtensionFile",
      "resourceVersion": "2.0",
      "uncompress": false,
      "usesRunnerInterface": false
    },
    {
      "$GMExtensionFile": "v1",
      "%Name": "",
      "constants": [],
      "copyToTargets": 32,
      "filename": "GMCamera.js",
      "final": "device_camera_shutdown",
      "functions": [
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_get_version",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__device_camera_get_version",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_get_version",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_last_error",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__device_camera_last_error",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_last_error",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_is_supported",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_is_supported",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_is_supported",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_shutdown",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_shutdown",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_shutdown",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_get_open_count",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_open_count",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_get_open_count",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_test_devices",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} count\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_test_devices",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_set_test_devices",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_test_set_plugged",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} index\n@param {Real} plugged\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_test_set_plugged",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_test_set_plugged",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_get_permission",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_permission",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_get_permission",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_request_permission",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_request_permission",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__device_camera_request_permission",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_get_devices",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_devices",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__device_camera_get_devices",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_watch",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_watch",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__device_camera_watch",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_unwatch",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_unwatch",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_unwatch",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_open",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_open",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__device_camera_open",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_close",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} camera\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_close",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_close",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_get_state",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} camera\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_state",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_get_state",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_get_device",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_device",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__device_camera_get_device",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_paused",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} paused\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_paused",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_set_paused",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_get_stats",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_stats",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__device_camera_get_stats",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_get_frame_id",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} camera\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_frame_id",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_get_frame_id",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_get_width",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} camera\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_width",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_get_width",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_get_height",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} camera\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_height",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_get_height",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_mirror",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} mode\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_mirror",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_set_mirror",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_is_mirrored",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} camera\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_is_mirrored",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_is_mirrored",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_rotation",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} degrees\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_rotation",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_set_rotation",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_read_rgba",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_read_rgba",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__device_camera_read_rgba",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "____device_camera_fetch",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE____device_camera_fetch",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "____device_camera_fetch",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_web",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} what\n@returns {Real}",
          "externalName": "__EXT_NATIVE____device_camera_web",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__device_camera_web",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_get_controls",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_get_controls",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__device_camera_get_controls",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_torch",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} on\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_torch",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_set_torch",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_zoom",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} zoom\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_zoom",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_set_zoom",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_exposure",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} ev\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_exposure",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_set_exposure",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_focus_point",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} x\n@param {Real} y\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_focus_point",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_set_focus_point",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_set_focus_mode",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} camera\n@param {Real} mode\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_set_focus_mode",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_set_focus_mode",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "____device_camera_take_photo",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE____device_camera_take_photo",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "____device_camera_take_photo",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "____device_camera_photo_read",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE____device_camera_photo_read",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "____device_camera_photo_read",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_scan_start",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_scan_start",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__device_camera_scan_start",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "device_camera_scan_stop",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} camera\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_scan_stop",
          "help": "",
          "hidden": false,
          "kind": 5,
          "name": "device_camera_scan_stop",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__device_camera_scan_buffer",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__device_camera_scan_buffer",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__device_camera_scan_buffer",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__GMCamera_invocation_handler",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _buffer_ptr\n@param {Real} _buffer_size",
          "externalName": "__EXT_NATIVE__GMCamera_invocation_handler",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__GMCamera_invocation_handler",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__GMCamera_queue_buffer",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _buffer_ptr\n@param {Real} _buffer_size",
          "externalName": "__EXT_NATIVE__GMCamera_queue_buffer",
          "help": "",
          "hidden": true,
          "kind": 5,
          "name": "__GMCamera_queue_buffer",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        }
      ],
      "init": "",
      "kind": 5,
      "name": "",
      "origname": "",
      "ProxyFiles": [],
      "resourceType": "GMExtensionFile",
      "resourceVersion": "2.0",
      "uncompress": false,
      "usesRunnerInterface": false
    }
  ],
  "gradleinject": null,
  "hasConvertedCodeInjection": true,
  "helpfile": "",
  "HTML5CodeInjection": "",
  "html5Props": true,
  "IncludedResources": [],
  "installdir": "",
  "iosCocoaPodDependencies": "",
  "iosCocoaPods": "",
  "ioscodeinjection": "\r\n<YYIosPlist>\r\n<toExpand condition='${YYEXTOPT_GMCamera_ios_camera}'>\r\n<key>NSCameraUsageDescription</key>\r\n<string>${YYEXTOPT_GMCamera_ios_camera_text}</string>\r\n</toExpand>\r\n</YYIosPlist>\r\n",
  "iosdelegatename": "",
  "iosplistinject": "",
  "iosProps": true,
  "iosSystemFrameworkEntries": [
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "AVFoundation.framework",
      "embed": 0,
      "name": "AVFoundation.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "CoreMedia.framework",
      "embed": 0,
      "name": "CoreMedia.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "CoreVideo.framework",
      "embed": 0,
      "name": "CoreVideo.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "CoreGraphics.framework",
      "embed": 0,
      "name": "CoreGraphics.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    },
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "UIKit.framework",
      "embed": 0,
      "name": "UIKit.framework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    }
  ],
  "iosThirdPartyFrameworkEntries": [
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "GMCamera.xcframework",
      "embed": 0,
      "name": "GMCamera.xcframework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    }
  ],
  "license": "MIT",
  "maccompilerflags": "",
  "maclinkerflags": "-ObjC",
  "macsourcedir": "",
  "name": "GMCamera",
  "options": [
    {
      "$GMExtensionOption": "",
      "%Name": "__label_permission",
      "defaultValue": "Camera permission:",
      "description": "",
      "displayName": "",
      "exportToINI": false,
      "extensionId": null,
      "guid": "3089ec4b-8e21-5a75-a5fb-93305731982b",
      "hidden": false,
      "listItems": [],
      "name": "__label_permission",
      "optType": 5,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    },
    {
      "$GMExtensionOption": "",
      "%Name": "ios_camera",
      "defaultValue": "True",
      "description": "Adds NSCameraUsageDescription to Info.plist. Without it iOS ends the game when it asks for the camera. Turn it off only when another extension already adds it.",
      "displayName": "iOS: add the camera text",
      "exportToINI": false,
      "extensionId": null,
      "guid": "868e88bd-f4d9-5c7f-84e7-d132b2c03c8e",
      "hidden": false,
      "listItems": [],
      "name": "ios_camera",
      "optType": 0,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    },
    {
      "$GMExtensionOption": "",
      "%Name": "ios_camera_text",
      "defaultValue": "This game uses the camera.",
      "description": "Why the game wants the camera. iOS shows it when it asks the player, and App Review reads it.",
      "displayName": "iOS: camera text",
      "exportToINI": false,
      "extensionId": null,
      "guid": "0c391714-27d1-56e0-9ff9-e234e445b07d",
      "hidden": false,
      "listItems": [],
      "name": "ios_camera_text",
      "optType": 2,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    },
    {
      "$GMExtensionOption": "",
      "%Name": "android_camera_required",
      "defaultValue": "False",
      "description": "On: Google Play hides the game from devices without a camera. Off: it is offered to all of them, and device_camera_is_supported() tells.",
      "displayName": "Android: the game needs a camera",
      "exportToINI": false,
      "extensionId": null,
      "guid": "9356a6f6-114f-5546-8fca-347774408008",
      "hidden": false,
      "listItems": [],
      "name": "android_camera_required",
      "optType": 0,
      "resourceType": "GMExtensionOption",
      "resourceVersion": "2.0"
    }
  ],
  "optionsFile": "options.json",
  "packageId": "",
  "parent":{"name":"GMCameraPulse","path":"GMCameraPulse.yyp",},
  "productId": "",
  "resourceType": "GMExtension",
  "resourceVersion": "2.0",
  "sourcedir": "",
  "supportedTargets": -1,
  "tvosclassname": null,
  "tvosCocoaPodDependencies": "",
  "tvosCocoaPods": "",
  "tvoscodeinjection": "",
  "tvosdelegatename": null,
  "tvosmaccompilerflags": "",
  "tvosmaclinkerflags": "",
  "tvosplistinject": null,
  "tvosProps": false,
  "tvosSystemFrameworkEntries": [],
  "tvosThirdPartyFrameworkEntries": []
}
