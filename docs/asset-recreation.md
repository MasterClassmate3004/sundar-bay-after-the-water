# Sundar Bay - asset recreation checklist

This is the art handoff for the current Godot draft, 4 December 2026. Existing borrowed art can be kept under its license; this list describes what to make **if you want an original Sundar Bay look**. Start with one coherent style and a small set of states. Do not redraw every numeric filename in the repository.

Use `asset-reference.png` as the labeled visual guide and `asset-inventory.md` for exact files, sizes, source and usage. `godot/data/assets.json` maps semantic names to world art; `godot/data/story.json` maps character frames to people. The asset reference is a review board, not art used inside the game.

## Style and delivery

- Friendly, readable, colorful coastal town seen from above at an isometric angle. The city should have its own local identity, with shade, shop signs, household detail and recovery activity.
- Choose a consistent character style. Current low-resolution RPG characters are stand-ins and intentionally need replacement to match the smoother city art.
- Draw world objects as transparent PNGs with a consistent ground footprint and light direction. Current source tiles are 132 pixels wide; city projection uses a 110-pixel footprint on a 1280 x 800 canvas. You may draw at 2x or 4x resolution and scale down.
- Terrain footprints should share a 2:1 diamond; keep doors, feet and shadows anchored to the same ground point. Keep extra height above that point. Provide each building state with identical canvas dimensions and base alignment so it does not jump when replaced.
- Current sprites include the ground plinth. For original art, prefer separate terrain and building layers; changing that split requires a small change in `city_view.gd`.
- Use labels and silhouettes as well as color to distinguish damage, construction and recovery. Keep text out of PNGs where the game should control it.
- Suggested filenames: `harbor_home_damaged.png`, `harbor_home_working.png`, `harbor_home_repaired.png`; `mira_idle.png`, `mira_walk_01.png`; `mira_portrait_concerned.png`.
- Keep source files (Aseprite, Krita, SVG, Blender or your drawing app) plus exported PNGs. Record creator and rights for every replacement.

## P0 - draw these first to establish the whole game's identity

| Asset family | What to create | States / quantity | Where it appears |
| --- | --- | --- | --- |
| Harbor homes | A distinct low-lying residential cluster with lived-in detail | damaged, work underway, repaired: 3 aligned images | Mira's location |
| Market / tea shop | A small recognizable local shop with a shutter, sign and awning | closed/damaged, work underway, open: 3 | Arun's location |
| School & shelter | A school that visibly still accommodates families; keep shelter and education cues distinct | disrupted, temporary classes active, fuller recovery: 3 | Samir's location |
| Hillcrest homes | Higher-ground residential buildings distinct from Harbor, without making residents caricatures | initial/intact, service work, reconnected: 3 | Hillcrest location |
| Clinic | Recognizable public clinic, no copied real organization logo | disrupted, work underway, functioning: 3 | Leela's location |
| Bus station | Clear transit landmark with a stop/shelter and route board | disrupted, repair, operating: 3 | City transport location |
| Ground | A consistent coast/town base | pavement, dry earth/grass, shoreline left/right, water center/edge: start with 6 | Whole map |
| Roads | One consistent road system | straight, corner, crossing: 3 reusable tiles | Whole map |
| Mira, Arun, Leela, Samir | Four readable world sprites with distinct clothing and silhouettes | idle + 3 simple walk frames each: 16 images total to begin | Clickable residents in the world |
| Four dialogue portraits | Expressions tied to circumstances, not just an approval meter | neutral, concerned, hopeful: 3 per person = 12 | Conversation panel |
| Selection / interaction cues | One readable selected-building ring and a talk marker | normal/hover; can stay code-drawn | Buildings and residents |

The current game has **six main locations**. You can begin by replacing one location and one character, then judge the style in the running scene before drawing the rest. Original portraits and three-state building sequences are not already present merely because they appear in this checklist.

## P1 - details that make the place feel inhabited

- [ ] Two tree types, a small planting/park tile and one lamp. These currently use licensed city sprites.
- [ ] Temporary shelter tent or canopy, bedding/storage and a relief crate. These are planned art; current emergency capacity is shown through conditions and dialogue.
- [ ] Barriers, tools and scaffolding for work underway. Current jobs use a countdown marker; no separate construction sprite is implemented.
- [ ] Broken/repaired window, debris and a clear but non-graphic waterline. Current damage is a muted tint and status text, not bespoke disaster art.
- [ ] A small bus, parked/operating variants. The game currently has a station but no vehicle sprite or traffic simulation.
- [ ] A shop chalkboard and two campaign posters with fictional party symbols. Current campaign content is text in dialogue.
- [ ] Repairable “Bounce Back” community banner, 2 states. The phrase is in the story now; an animated banner is not yet drawn.
- [ ] Noticeboard and yellow umbrella, 2 states. Current noticeboard is a code-drawn “?” sign; its text callback is implemented.
- [ ] Tiny completion burst or a few sparkles. A code-drawn completion ring currently fills this role.

## UI and political scenes

| Family | Needed if redrawing the UI | Current implementation |
| --- | --- | --- |
| Main menu/title | Wordmark and a city composition, optional settings art | Simple city scene, title and opening dialogue |
| Main panels | HUD, inspector, dialogue panel and buttons in one style | Godot StyleBox shapes; reusable, no image files |
| Resource icons | fund, crew, time, housing, services, flood readiness | Text labels; art is optional, meanings must stay readable |
| Project icons | repair, temporary shelter, drainage, services | Text buttons with cost and duration |
| Resident emotes | talk/concern/relief | Code-drawn exclamation markers; actual expressions pending |
| Campaign claim | fictional post/card, corrected state | Story dialogue with a factual report |
| Relief choice | bags/crates and optional campaign wrapping | Story dialogue, no scene illustration |
| Debate | small town-hall backdrop, podium and opposition presence | Moderator and opponent represented by text |
| Election/ending | ballot/result graphic, neighborhood comparison | Text result and character epilogues |

For the first draft, UI shapes can remain code-drawn. Create recognizable world objects and portraits before spending time on decorative buttons.

## Animation and sound to create or source

- [ ] Citizen idle/walk loops; later add directions if needed. Current three-frame proxy animation and gentle motion are temporary.
- [ ] Construction and repair transition; currently represented by countdowns and a completion ring.
- [ ] Rain, water and post-storm ambience; waves/rain are currently code-drawn visual effects only.
- [ ] One short, human-composed or correctly licensed BGM loop, with optional storm and recovery variations using the same melody.
- [ ] 4-6 small sound effects: selection, start project, completion, warning, dialogue advance, election transition.
- [ ] Mute/volume settings and audio activation after player input. No audio is currently implemented.

## Replacing art without changing the game logic

1. Save original drawings outside the numeric Kenney folders, for example `godot/assets/original/`.
2. Point the relevant semantic key in `godot/data/assets.json` to the new PNG. Keep matching canvas/base alignment for state swaps.
3. Update `frames` and `tile` for each resident in `godot/data/story.json`. The world currently uses the three listed frames; a larger animation set needs a small renderer change.
4. To use full illustrated portraits, add a `portrait` mapping in the story data and change the dialogue portrait loader to use it; the draft currently magnifies the small world sprite.
5. Run `project.godot`, test a damaged-to-repaired state and a conversation, and inspect selection/click alignment.
6. Update credits and the inventory with the new creator, source/license and status. Keep any borrowed art's included license files as long as it remains distributed.
