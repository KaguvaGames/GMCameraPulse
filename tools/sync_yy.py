"""Puts back into GMCameraPulse.yy what extgen's output lacks (run by tools/mac/extgen.sh; twice does no harm):
the iOS frameworks and the HTML5 file. The permission for the camera and its texts are GMCamera's."""
import json, pathlib, re, subprocess, sys
ROOT = pathlib.Path(__file__).resolve().parents[1]
F = ROOT / 'source/GMCameraPulse_gml/extensions/GMCameraPulse/GMCameraPulse.yy'
d = json.loads(re.sub(r',(\s*[}\]])', r'\1', F.read_text(encoding='utf-8')))


def framework(n):
    return {"$GMExtensionFrameworkEntry": "", "%Name": n, "embed": 0, "name": n, "resourceType": "GMExtensionFrameworkEntry", "resourceVersion": "2.0",
            "weakReference": False}


d['androidPermissions'] = []
d['iosSystemFrameworkEntries'] = [framework(n + '.framework') for n in ('Foundation', 'UIKit')]
d['iosThirdPartyFrameworkEntries'] = [framework('GMCameraPulse.xcframework')]
F.write_text(json.dumps(d, indent=2, ensure_ascii=False) + '\n', encoding='utf-8', newline='\n')
subprocess.check_call([sys.executable, str(ROOT / 'tools/web/make_web.py'), '--yy'])
print('GMCameraPulse.yy: frameworks, HTML5 file;', len(d['files'][0]['functions']), 'functions')
