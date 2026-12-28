"""Slice an STL for the Ender-3 with CuraEngine from an extracted Cura AppImage.

usage: cura_slice.py <in.stl> <out.gcode> <squashfs-root> [key=value ...]

Mesh coordinates are relative to the bed centre; do not pre-translate.
Writes the engine log next to the G-code (<out>.log).
"""
import os, re, subprocess, sys

src, dst, root, *user = sys.argv[1:]
src, dst, root = map(os.path.abspath, (src, dst, root))
res = root + '/share/cura/resources'
here = os.path.dirname(os.path.abspath(__file__))

out = subprocess.run(['python3', '-I', here + '/cura_resolve.py', res, 'creality_ender3'] + user,
                     capture_output=True, text=True, check=True).stdout
# values may span lines (start/end G-code): rebuild key=value pairs
pairs, cur = [], None
for line in out.split('\n'):
    m = re.match(r'^([a-z0-9_]+)=(.*)$', line)
    if m and (cur is None or m.group(1) not in ('G1', 'G28')):
        if cur:
            pairs.append(cur)
        cur = [m.group(1), m.group(2)]
    elif cur is not None:
        cur[1] += '\n' + line
if cur:
    pairs.append(cur)
args = [a for k, v in pairs for a in ('-s', f'{k}={v}')]
env = dict(os.environ, CURA_ENGINE_SEARCH_PATH=res + '/definitions:' + res + '/extruders', LD_LIBRARY_PATH=root)
cmd = ['/lib64/ld-linux-x86-64.so.2', './CuraEngine', 'slice', '-j', res + '/definitions/creality_ender3.def.json'] \
    + args + ['-e0'] + args + ['-l', src, '-o', dst]
r = subprocess.run(cmd, cwd=root, env=env, capture_output=True, text=True)
open(dst + '.log', 'w').write(r.stdout + r.stderr)
print('rc', r.returncode, 'settings', len(pairs), '->', dst)
sys.exit(r.returncode)
