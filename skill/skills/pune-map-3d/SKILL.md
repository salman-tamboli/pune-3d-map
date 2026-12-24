---
name: pune-map-3d
description: Show any place in Pune as a realistic 3D map shot for video - real building outlines, roads, rivers, hills, metro, moving rickshaws and 3D landmarks (Shaniwar Wada, Parvati, Dagdusheth, Mandai, Sinhagad and about 30 more) with Marathi and English labels. Gives MP4 clips or PNG stills in 9:16, 16:9 or 1:1 with fly-in, orbit, travel and other camera moves, in map, real or night looks, joins several shots into one video, and always includes the map credit. Use whenever the user says "pune map 3d", "3d map of Pune", "map pe dikhao", "is jagah ka map shot", or wants a Pune area, chowk, road, temple, metro station or project location shown on a map in a video, or a map background for another Pune reel, even if they don't name this skill. For a full narrated story reel in the sticky-note satellite style use pune-map-reel; this skill supplies the map footage.
---

# Pune map 3D

Turns "show this place" into finished map footage. The map is already built; never redraw Pune by hand or copy Google Maps
images (Google's terms do not allow it in videos, and this map covers the same streets with a free licence).

## 1. Get the map

```bash
bash <this skill folder>/scripts/setup.sh
```

The last line prints `PUNE_MAP=<folder>`. Run every command below from that folder. The first run downloads about 62 MB.
If it cannot reach the map in a cloud session, attach `salman-tamboli/pune-3d-map` with add_repo and run it again.

## 2. Find the place, then confirm it

```bash
node render/find.mjs "kothrud"
node render/find.mjs --landmarks
```

Each line ends with the exact `--place` value to use, with the Marathi name included. Copy it: a plain name takes the best guess, and
Pune has many repeats (three "Parvati"s, a Kothrud area, bridge and metro station). English and Marathi both work, and common short
forms and spellings are understood (FC Road, Hinjewadi). To correct a label, edit the names in the value: `"lat,lon,zoom|English|मराठी"`. For a place that is not listed, such as a
housing project, ask the user for a pin or coordinates and pass `"lat,lon,zoom|Name to show"`. Do not guess coordinates:
a wrong pin in a property video misleads buyers. The map covers latitude 18.35-18.70, longitude 73.68-74.02
(Pimpri-Chinchwad to Sinhagad, Hinjawadi to Kharadi). Say so if a place is outside.

## 3. Pick the shot

| `--shot` | Use it for |
|---|---|
| `flyin` | opening: whole city down to the place |
| `orbit` | showing off one landmark; the default |
| `push` | building interest in an area |
| `tilt` | flat map rising into 3D |
| `glide` | sliding along a road, river or neighbourhood |
| `travel` + `--to` | distance or connection between two places |
| `pullout` | ending: place back to the whole city |
| `top` / `still` | explaining a layout / a background plate |

Other options: `--look real|map|night`, `--size 1080x1920|1920x1080|1080x1080`, `--dur 6`, `--zoom` (+ closer, - wider), `--bearing`,
`--pitch`, `--lang both|en|mr`, `--hide icons,areas,streets,shops,buildings,trees,traffic,metro,terrain,focus`, `--credit bl|br|tl|tr`, `--fps`,
`--sweep` (degrees an orbit turns, 80).

**Captions on the video?** Add `--safe-bottom 25` (or `--safe-top 15`): that percent of the frame stays free of names, the credit moves to the other
end by itself, and shop and road names are hidden. Reel captions usually need 25-30 at the bottom.

Good defaults: 1080x1920, `real`, both languages, `--hide shops` for a clean frame (shop labels are crowd-sourced and add clutter).
Use `map` for directions and layouts, `night` for drama, history and food. Keep shots 4-7 s, and travel at least 6 s.

## 4. Check a still before rendering

```bash
node render/render.mjs --place shaniwar --shot orbit --hide shops --at 3 --out check.jpg
```

Look at it: right place, subject not hidden by its label or a tall building (change `--bearing`), close enough (`--zoom`), spelling right.
`--at` is the second of the shot to draw. Without it you get the end of `flyin`, `push` and `tilt`, and the start of every other shot. For
`travel` check the start, middle and end. This takes seconds; a full clip takes minutes, so problems are cheap to fix here.

## 5. Render

One clip:

```bash
node render/render.mjs --place shaniwar --shot orbit --hide shops --dur 6 --out clip.mp4
```

Several shots in one video: write a `shots.json` in the user's project folder (copy `examples/shots.json`), then

```bash
node render/shots.mjs /path/to/shots.json --draft
node render/shots.mjs /path/to/shots.json
```

Every option above works as a key for the whole video (`"safe-bottom": 25`) or inside one shot, where it wins. `--draft` writes `draft.mp4` beside
the JSON, 540 px wide at 10 fps, to judge pacing. Finished shots are kept in `clips/` and reused while unchanged, so fixing one shot re-renders only
that one; `--only 2` renders just shot 2. Delete `clips/` when the video is approved. `fade` is seconds of cross-fade (0 = straight cut) and shortens
the total by one fade per join. Shots that carry on from the same place in the same look are cut, because a fade would double the labels. `audio` adds a voiceover or
music file; make the shots add up to at least its length, because the video length is set by the shots.
On a machine without a graphics card, 6 s at 1080x1920 takes about 3 minutes: run it in the background and tell the user.

## 6. Credit and rights

Every frame carries `© OpenStreetMap contributors · Overture Maps`. The free licence depends on it, so never crop, blur or cover it.
If captions will sit there use `--safe-bottom`, or move only the credit with `--credit tl` (or `tr`, `br`). If another tool will cover the frame anyway, put the line in
the end credits. Paste the line from `credits.txt` into the post caption as well. Details and the satellite rule: `references/rights.md`.
Read it before using `--look satellite`, or when the user asks whether they may use a shot.

## 7. Hand over

Watch the result first: pull a contact sheet and look at it.

```bash
ffmpeg -y -i clip.mp4 -vf "fps=2,scale=200:-1,tile=8x3" -frames:v 1 sheet.jpg
```

Send the MP4 with its length and size, and the credit line for the caption. Say once, in a line, that most building heights are estimates and
traffic is simulated; for real-estate videos this matters, so also tell the user not to use the map as proof of height, boundary or view.

## Using it inside another reel

Render the shots without words that the other tool will add: `--hide shops,icons,areas,streets` gives a clean plate (add `focus` to drop the
orange ring and place highlight). Match the other project's size and fps. Then import the MP4 as background footage and keep the credit visible above it.

## Gotchas

- Hiding `icons` also hides the big blue name of the chosen place.
- For a landmark's 3D model use its id (`shaniwar`, `mandai`, `parvati`); other names may land on a bus stop or museum nearby.
- Marathi names come from open data and may have mistakes in small areas. Read any name that is large on screen.
- Labels show and hide as the camera moves. For a calmer shot hide `shops` and `streets`.
- `--place` ids and options are case-sensitive; durations are seconds.
