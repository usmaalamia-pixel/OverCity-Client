"""Puts the Over City identity on a checkout of mtasa-blue. Usage: python apply_brand.py <mtasa-blue folder>"""
import pathlib, shutil, sys

kit = pathlib.Path(__file__).resolve().parent
src = pathlib.Path(sys.argv[1]).resolve()

FILES = {
    'splash.bmp': ['Client/loader/resource/splash.bmp'],
    'background.png': ['Shared/data/MTA San Andreas/MTA/cgui/images/background.png'],
    'background_logo.png': ['Shared/data/MTA San Andreas/MTA/cgui/images/background_logo.png'],
    'icon.ico': ['Client/launch/resource/mtaicon.ico', 'Client/launch/NEU/gameicon_NEU.ico', 'Shared/data/mta.ico'],
}
for name, targets in FILES.items():
    for target in targets:
        if not (src / target).is_file():
            sys.exit('Missing in source: ' + target)
        shutil.copyfile(kit / 'brand' / name, src / target)

# window and message titles. FindWindow() calls use the same text, so all are changed together.
count = 0
for path in (src / 'Client').rglob('*'):
    if path.suffix.lower() not in ('.cpp', '.h', '.hpp'):
        continue
    data = path.read_bytes()
    hits = data.count(b'"MTA: San Andreas"')
    if hits:
        path.write_bytes(data.replace(b'"MTA: San Andreas"', b'"Over City"'))
        count += hits
if count == 0:
    sys.exit('No window titles found: the source layout changed')
print('Branding applied. Titles changed:', count)
