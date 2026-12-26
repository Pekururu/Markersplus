"""Render every SVG in artwork/icons to an Arma _ca.paa marker texture.

Needs Python with Pillow, Microsoft Edge or Chrome, and HEMTT 1.24.0.
Run from the project root: python tools/build_icons.py [browser path]
"""
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

from PIL import Image

SIZE = 256
COLUMNS = 10
ROOT = Path(__file__).resolve().parent.parent
TARGET = ROOT / "addons/MarkersPlus/data/img"
BROWSERS = [
    r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe",
    r"C:\Program Files\Google\Chrome\Application\chrome.exe",
]

browser = next((path for path in sys.argv[1:2] + BROWSERS if Path(path).is_file()), None)
if not browser:
    sys.exit("No Edge or Chrome found. Pass the browser path as an argument.")

icons = sorted((ROOT / "artwork/icons").glob("*.svg"))
rows = -(-len(icons) // COLUMNS)
with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as folder:
    work = Path(folder)
    # One transparent sheet is much faster than starting the browser per icon.
    page = work / "sheet.html"
    page.write_text(
        "<!doctype html><style>body{margin:0;width:%dpx;font-size:0}svg{display:inline-block}</style>%s"
        % (SIZE * COLUMNS, "".join(icon.read_text(encoding="utf-8").strip() for icon in icons)),
        encoding="utf-8",
    )
    sheet = work / "sheet.png"
    subprocess.run(
        [browser, "--headless", "--disable-gpu", "--hide-scrollbars", "--force-device-scale-factor=1",
         "--default-background-color=00000000", f"--user-data-dir={work / 'profile'}",
         f"--window-size={SIZE * COLUMNS},{SIZE * rows}", f"--screenshot={sheet}", page.as_uri()],
        check=True, capture_output=True, timeout=60,
    )
    # Edge's launcher can return before the screenshot is written completely.
    deadline = time.monotonic() + 45
    while True:
        try:
            alpha = Image.open(sheet).convert("RGBA").getchannel("A")
            break
        except OSError:
            if time.monotonic() > deadline:
                sys.exit("The browser did not produce a screenshot.")
            time.sleep(0.25)
    if alpha.size != (SIZE * COLUMNS, SIZE * rows):
        sys.exit(f"Unexpected sheet size: {alpha.size}")
    for index, icon in enumerate(icons):
        x, y = index % COLUMNS * SIZE, index // COLUMNS * SIZE
        tile = alpha.crop((x, y, x + SIZE, y + SIZE))
        if not tile.getbbox():
            sys.exit(f"{icon.name} rendered empty")
        # Keep hidden pixels white too, so smaller mipmaps get no dark edges.
        image = Image.new("RGBA", tile.size, "white")
        image.putalpha(tile)
        png = work / f"{icon.stem}_ca.png"
        image.save(png)
        paa = work / f"{icon.stem}_ca.paa"
        subprocess.run(["hemtt", "utils", "paa", "convert", str(png), str(paa)], check=True, capture_output=True)
        shutil.copyfile(paa, TARGET / paa.name)
print(f"Built {len(icons)} textures in {TARGET.relative_to(ROOT)}")
