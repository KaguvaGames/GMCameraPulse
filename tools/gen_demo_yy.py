"""Writes the demo's .yy files and GMCameraPulse.yyp by hand (never gm-cli resourcetool): python tools/gen_demo_yy.py"""
import os, sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
G = os.path.join(ROOT, 'source', 'GMCameraPulse_gml')
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from demo_templates import *

# event file -> (number, type)
EV = {"Create_0": (0, 0), "Step_0": (0, 3), "Draw_0": (0, 8), "Draw_64": (64, 8), "Draw_75": (75, 8), "CleanUp_0": (0, 12)}
d = os.path.join(G, 'objects', 'obj_gcp_app')
write(os.path.join(d, 'obj_gcp_app.yy'), object_yy('obj_gcp_app', [EV[f[:-4]] for f in sorted(os.listdir(d)) if f.endswith('.gml')], None))
SCRIPTS = ["scr_gcp_demo", "scr_gcp_tests", "GMCameraPulse_tools"]
for s in SCRIPTS:
    write(os.path.join(G, 'scripts', s, s + '.yy'), script_yy(s))
write(os.path.join(G, 'rooms', 'rm_gcp_demo', 'rm_gcp_demo.yy'), room_yy('rm_gcp_demo', ['obj_gcp_app']))

res = [("ExtensionCore", "extensions/ExtensionCore/ExtensionCore.yy"), ("GMCameraPulse", "extensions/GMCameraPulse/GMCameraPulse.yy")]
res += [(s, f"scripts/{s}/{s}.yy") for s in ["ExtensionCore_api", "ExtensionCore_exports", "GMCameraPulse_API"] + SCRIPTS]
res += [("obj_gcp_app", "objects/obj_gcp_app/obj_gcp_app.yy"), ("rm_gcp_demo", "rooms/rm_gcp_demo/rm_gcp_demo.yy")]
res += [("GMCamera", "extensions/GMCamera/GMCamera.yy"), ("GMCamera_API", "scripts/GMCamera_API/GMCamera_API.yy"),
        ("GMCamera_tools", "scripts/GMCamera_tools/GMCamera_tools.yy"), ("shd_device_camera", "shaders/shd_device_camera/shd_device_camera.yy")]
write(os.path.join(G, 'GMCameraPulse.yyp'), project_yy('GMCameraPulse', res, ['rm_gcp_demo']))
print('ok', len(res), 'resources')
