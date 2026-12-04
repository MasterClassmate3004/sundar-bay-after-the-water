"""Build an inventory and a review-only contact sheet from the assets actually referenced by Godot."""
import json
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont

root = Path(__file__).resolve().parents[1]
catalog = json.loads((root / 'godot/data/assets.json').read_text())
story = json.loads((root / 'godot/data/story.json').read_text())
entries = [(key, path, 'City / buildings') for key, path in catalog.items()]
for name, person in story['residents'].items():
    entries += [(f'{name}: frame {i + 1}', f'res://assets/characters/{file}', 'Resident proxy') for i, file in enumerate(person['frames'])]

font_path = '/System/Library/Fonts/Supplemental/Arial.ttf'
font = ImageFont.truetype(font_path, 15) if Path(font_path).exists() else ImageFont.load_default()
heading = ImageFont.truetype(font_path, 28) if Path(font_path).exists() else ImageFont.load_default()
columns, cell_width, cell_height = 5, 230, 175
rows = (len(entries) + columns - 1) // columns
sheet = Image.new('RGB', (columns * cell_width + 40, rows * cell_height + 110), '#f5f1e6')
draw = ImageDraw.Draw(sheet)
draw.text((24, 20), 'Sundar Bay | current borrowed assets', fill='#244b43', font=heading)
draw.text((24, 62), 'Review sheet only. Replace by semantic role; see asset-recreation.md for states and delivery sizes.', fill='#526e66', font=font)
lines = [
    '# Current asset inventory',
    '',
    'Generated from the runtime mappings by `tools/asset_inventory.py`. Reference date: 4 December 2026.',
    'All images below are unmodified PNGs from Kenney asset packs. The review sheet scales thumbnails only; game files retain original dimensions.',
    '',
    '## Sources and included licenses',
    '',
    '- Buildings: [Kenney Isometric Tiles Buildings](https://kenney.nl/assets/isometric-tiles-buildings), CC0; files obtained from the [GeorgeQLe asset mirror](https://github.com/GeorgeQLe/assets-2d-isometric). Local license: `godot/assets/kenney/LICENSE-buildings.txt`.',
    '- Streets/terrain: [Kenney Isometric Tiles City](https://kenney.nl/assets/isometric-tiles-city), CC0; same mirror. Local license: `godot/assets/kenney/LICENSE-city.txt`.',
    '- Resident proxies: [Kenney RPG Urban Pack](https://opengameart.org/content/rpg-urban-pack), CC0; downloaded from the file linked by that release. Local license: `godot/assets/characters/LICENSE.txt`.',
    '',
    f'## Runtime image references ({len(entries)})',
    '',
    '| Role / key | File under `godot/` | Original pixels | Status |',
    '| --- | --- | --- | --- |',
]
for i, (name, resource, category) in enumerate(entries):
    path = root / 'godot' / resource.removeprefix('res://')
    im = Image.open(path).convert('RGBA')
    size = im.size
    x, y = 20 + (i % columns) * cell_width, 100 + (i // columns) * cell_height
    draw.rounded_rectangle((x, y, x + cell_width - 10, y + cell_height - 10), 10, fill='#e4e9dd')
    if category == 'Resident proxy':
        im = im.resize((64, 64), Image.Resampling.NEAREST)
    else:
        im.thumbnail((155, 112), Image.Resampling.LANCZOS)
    sheet.paste(im, (x + (cell_width - 10 - im.width) // 2, y + 8 + (108 - im.height) // 2), im)
    draw.text((x + 12, y + 118), name, font=font, fill='#244b43')
    draw.text((x + 12, y + 141), f'{path.name}  {size[0]}x{size[1]}', font=font, fill='#617067')
    lines.append(f'| {name} | `{resource.removeprefix("res://")}` | {size[0]} x {size[1]} | Borrowed {category.lower()} |')
lines += [
    '',
    '## Code-drawn presentation (no separate art file yet)',
    '',
    '- Water background and moving wave lines.',
    '- Rain/darkening during the storm.',
    '- Selected-building diamond, hover ring, completion ring and project countdown marker.',
    '- Resident exclamation markers and noticeboard with a question mark.',
    '- Main HUD, inspector, conversation panels and buttons.',
    '',
    '## Art not present yet',
    '',
    'Dedicated damaged/construction/repaired building sets, original character portraits and expressions, bus/traffic sprites, relief crates, tents, campaign illustration, debate stage, ending illustration and audio assets. See `asset-recreation.md` for the complete prioritized brief.',
    '',
    'Existing state changes use selected replacement sprites and tints; they do not imply every planned visual state has already been drawn.',
]
(root / 'docs/asset-inventory.md').write_text('\n'.join(lines) + '\n')
sheet.save(root / 'docs/asset-reference.png')
print(f'Wrote inventory and reference sheet for {len(entries)} runtime image references.')
