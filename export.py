"""Export named parts, using the STL directory as the list of available parts."""
from pathlib import Path
import argparse, os, shutil, subprocess

root = Path(__file__).resolve().parent
cad, = root.glob('*.scad')
choices = sorted(p.stem for p in (root / 'STL').glob('*.stl'))
cli = argparse.ArgumentParser(description=__doc__)
cli.add_argument('part', nargs='?', choices=choices)
cli.add_argument('--all', action='store_true')
args = cli.parse_args()
if args.all == bool(args.part):
    cli.error('Choose one part or --all')
exe = os.getenv('OPENSCAD') or shutil.which('openscad.com') or shutil.which('openscad')
if not exe:
    cli.error('Install OpenSCAD and set OPENSCAD to the executable path.')
folder = root / 'build'
folder.mkdir(exist_ok=True)
for name in choices if args.all else [args.part]:
    selector = 'hook' if name in ('hook_A', 'hook_B') else name
    dst = folder / (name + '.stl')
    tmp = dst.with_suffix('.tmp.stl')
    tmp.unlink(missing_ok=True)
    result = subprocess.run([exe, '--hardwarnings', '--export-format', 'binstl',
                             '-D', f'part="{selector}"', '-o', str(tmp), str(cad)],
                            capture_output=True, text=True, errors='replace')
    log = result.stdout + result.stderr
    if result.returncode or 'ERROR:' in log or 'WARNING:' in log or not tmp.exists() or tmp.stat().st_size <= 84:
        raise SystemExit(log or 'Export failed: ' + name)
    tmp.replace(dst)
    print(dst)
