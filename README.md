# Pune 3D Map

**A free, detailed 3D map of Pune for your videos.** Fly to any place, from Shaniwar Wada to Hinjawadi, and save it as an MP4 or image.

![Flying into Shaniwar Wada, circling Mahatma Phule Mandai, then Parvati and Shaniwar Wada at night](preview/demo.webp)

### [Open the live map](https://salman-tamboli.github.io/pune-3d-map/)

Nothing to install. Works best in Chrome or Edge on a computer.

If it helps you, please **star the repo**: that is how other Pune creators find it.

## What you get

- **The whole city:** 747,000 real building outlines, roads, rivers, lakes and hills, from Pimpri-Chinchwad to Sinhagad and Hinjawadi to Kharadi
- **About 30 landmarks in 3D:** Shaniwar Wada, Dagdusheth, Parvati, Mandai, Lal Mahal, Aga Khan Palace, Pune University, Sinhagad and more
- **A living city:** yellow-black rickshaws, buses, two-wheelers and metro trains, all moving
- **मराठी and English** names, with about 7,900 searchable places
- **Nine camera moves:** fly in, orbit, push in, tilt up, glide, travel between two places, pull out, top view, still
- **Ready for social media:** 9:16, 16:9 or 1:1, in day map, realistic or night looks

## Can I use it in my videos?

Yes, including monetised videos and client work. Keep the small credit line visible: `© OpenStreetMap contributors · Overture Maps`. It is already on every export.

## Run it on your computer

```bash
git clone https://github.com/salman-tamboli/pune-3d-map
```

```bash
cd pune-3d-map
```

```bash
npm start
```

Then open http://localhost:8080/. You need [Node.js](https://nodejs.org) 18 or newer.

## Render from the command line

Run the commands from this folder. Command line (needs Node with Playwright's Chromium, and ffmpeg):

```bash
node render/render.mjs --place "Shaniwar Wada" --shot orbit --look real --size 1080x1920 --dur 6 --out shaniwar.mp4
```

```bash
node render/render.mjs --place parvati --shot travel --to "Hinjawadi IT Park" --look night --size 1920x1080 --dur 8 --out travel.mp4
```

```bash
node render/render.mjs --place "18.5078,73.8606,16|Bhavani Peth" --shot still --out frame.png
```

Find the exact place first, then build a video from several shots:

```bash
node render/find.mjs "kothrud"
```

```bash
node render/shots.mjs shots.json
```

| Option | Values |
|---|---|
| `--place`, `--to` | a name in English or Marathi, a landmark id from `data/icons.json`, or `"lat,lon,zoom\|Label"` |
| `--shot` | `flyin` `orbit` `push` `tilt` `glide` `travel` `pullout` `top` `still` |
| `--look` | `map` `real` `night` `satellite` |
| `--hide` | `icons,areas,streets,shops,buildings,trees,traffic,metro,terrain,focus` |
| `--lang` | `both` `en` `mr` |
| others | `--size` `--dur` `--fps` `--zoom` (+ closer, - wider) `--bearing` `--pitch` `--at` (one frame's second) `--credit` (corner: `bl` `br` `tl` `tr`) `--safe-bottom 25` `--safe-top 15` (percent kept free for captions) `--jobs` |

From other code: `PuneMap.create(element, options)`, then `map.shot('orbit', 'shaniwar', { dur: 6 })` and `await map.frame(seconds)`. A frame depends only on the shot and the time, so frames can be rendered in any order.

## What is real and what is estimated

- **Real:** building outlines, roads and names, rivers, lakes, metro and rail lines, parks, hills, area names, place positions.
- **Estimated:** most building heights. Only about 4,400 of 747,000 buildings have a mapped height or floor count; the rest are guessed from size, neighbourhood and land use. Building and roof colours are invented.
- **Decorative:** about 13,000 trees are mapped; the rest are scattered in parks, woods and along roads. Traffic is simulated.
- **Simplified:** the landmark models follow the real footprint, position and character, not survey drawings.

## Credit to keep in every video

`© OpenStreetMap contributors · Overture Maps` is drawn at the bottom left of each export (the licence asks for it). If captions would cover it, move it to another corner or show it in the end credits. The satellite look also needs `Esri, Maxar`; check Esri's terms before using it in paid work. Nothing here comes from Google Maps.

The data in `data/` is an ODbL database: anyone who shares a changed copy of it must keep the same licence and credit. Videos and images made from it only need the credit.

Sources: Overture Maps 2026-12-16 (OpenStreetMap, Google Open Buildings and Microsoft footprints; ODbL), AWS Terrain Tiles (elevation), Noto Sans and Mukta (OFL), MapLibre GL JS (BSD), mp4-muxer (MIT).

## Rebuild the data

```bash
pip install duckdb shapely numpy tippecanoe mapbox-vector-tile
```

`build/fetch.sh` downloads the raw data, `build/landmarks.py` makes the 3D landmarks (run first), `build/city.py` makes the layers (`ground`, `roads`, `trees` and `labels` can run together; `buildings` then `shadows`), and `build/tiles.sh` cuts the tiles. Landmarks, name corrections and key areas are plain lists at the top of those files. The atlas argument is `build/atlas` (places from OpenStreetMap, ODbL).

## Use it with Claude

In Claude Code, add the skill and then just ask, for example "Pune map 3d se Kothrud dikhao, 9:16".

```
/plugin marketplace add salman-tamboli/pune-3d-map
```

```
/plugin install pune-map-3d@pune-3d-map
```

## Help improve it

Wrong name, missing landmark, new idea? See [CONTRIBUTING.md](CONTRIBUTING.md). You do not need to code.

## Licence

Code: [MIT](LICENSE). Map data: [ODbL](data/LICENSE.md). Fonts: OFL. Made by [Salman Tamboli](https://github.com/salman-tamboli).
