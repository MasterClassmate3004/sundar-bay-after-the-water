# Sundar Bay: After the Water

A first Godot story/gameplay draft about a fictional city recovering from a flood and facing an election. The active version is in **`godot/`**. Open `godot/project.godot` in Godot 4.7.2 and press **F5**.

## In this draft

A six-location illustrated city; four clickable residents and conditional conversations; a shared recovery fund and projects that take time; chapter briefings; a second storm; a campaign claim, relief-distribution decision and debate; winning and losing election outcomes with character epilogues; an optional umbrella callback.

## Review and recreate

- [Story journey and current scope](docs/story-draft.md)
- [Asset recreation checklist](docs/asset-recreation.md)
- [Exact image inventory, dimensions and licenses](docs/asset-inventory.md)
- [Labeled visual reference](docs/asset-reference.png)
- [Task board](docs/task-board.md)
- [Godot play/test instructions](godot/README.md)

![Borrowed art used by the current draft](docs/asset-reference.png)

## Project structure

`godot/data/story.json` contains editable narrative; `godot/data/assets.json` maps semantic names to art. `godot/scripts/main.gd` runs the game and UI; `city_view.gd` handles world drawing and interaction. Existing code-drawn UI and licensed character proxies are first-draft presentation, not the final art direction.

The root `index.html`, `game.js` and `style.css` are the earlier JavaScript prototype, not the Godot version. They can still be opened locally. The Godot project has not been exported or verified on itch.io, and has no audio or save system yet. Its election and policy values are uncalibrated game parameters.

## Credits and authorship

Borrowed art is by Kenney, released under CC0; source and license details are in the inventory and alongside the images. Code and narrative drafts were produced with AI assistance; see [PROVENANCE.md](PROVENANCE.md). Harvest's contribution rules must be resolved before submission. The actual itch.io description must be written by the team independently. Rules: https://itch.io/jam/harvest

Code is MIT licensed; included art retains its CC0 terms.
