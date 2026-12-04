# Sundar Bay - Godot story draft

Open `project.godot` in Godot 4.7.2 and press **F5**. This is the active prototype; the root-level JavaScript game is an older draft.

## Play

Read the short opening, begin recovery and click buildings to inspect them. Click residents or the inspector's Talk button for conversations. Talking and inspecting are free. Each turn has two crews; projects cost funds and one crew and take one or two turns. End the turn to advance progress. Review the campaign claim, respond to a second storm, distribute or retain an emergency grant, answer a debate question and reach a win or loss ending. Both results have character epilogues. The “?” noticeboard has an optional callback.

## Draft content and art

- `data/story.json`: dialogue, six chapter briefings, four residents, campaign/relief/debate scenes and the umbrella detail.
- `data/assets.json`: semantic mappings for city and building sprites.
- `scripts/main.gd`: UI and gameplay rules.
- `scripts/city_view.gd`: city drawing, citizen proxies, animation and world interaction.
- `../docs/story-draft.md`: full current story journey and what is implemented.
- `../docs/asset-recreation.md`: prioritized original-art brief.
- `../docs/asset-inventory.md`: exact borrowed files, native sizes and licenses.
- `../docs/asset-reference.png`: labeled review sheet.

Building and street sprites are Kenney CC0. Resident sprites are temporary Kenney RPG Urban characters and intentionally need replacing for a consistent final visual style. Licenses are included under `assets/`. Code, UI geometry and narrative drafts are AI-authored; see the repository provenance log. The team should verify contest authorship requirements before submission, and write the itch.io description independently.

## Checks

Run `Godot --headless --path godot --script res://tests/smoke.gd` from the repository root. Checks cover loading assets, conversations, budget guards, school/shelter separation, project timing, storm recovery, relief, debate, win/loss and the optional callback.

## Still draft

No audio, persistent save, full campaign simulation, production character portraits or verified web export. The project uses the Compatibility renderer; a browser release still requires export templates, a preset and actual itch.io testing. The election formula and project values are playtest parameters.
