"""Copies GMCamera (the built extension, without its C++ sources) into the demo project, which needs it:
    python tools/update_gmcamera.py [GMCamera's repository, ../GMCamera]"""
import pathlib, re, shutil, sys
ROOT = pathlib.Path(__file__).resolve().parents[1]
SRC = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else ROOT.parent / 'GMCamera') / 'source/GMCamera_gml'
DST = ROOT / 'source/GMCameraPulse_gml'
for part in ('extensions/GMCamera', 'scripts/GMCamera_API', 'scripts/GMCamera_tools', 'shaders/shd_device_camera'):
    shutil.rmtree(DST / part, ignore_errors=True)
    shutil.copytree(SRC / part, DST / part, ignore=lambda d, names: ['source'] if pathlib.Path(d).name == 'GMCamera' else [])
    yy = DST / part / (part.split('/')[1] + '.yy')
    t = re.sub(r'"parent"\s*:\s*\{[^}]*\}', '"parent":{"name":"GMCameraPulse","path":"GMCameraPulse.yyp",}', yy.read_text(encoding='utf-8'), count=1)
    yy.write_text(t, encoding='utf-8', newline='\n')
    print(part)
