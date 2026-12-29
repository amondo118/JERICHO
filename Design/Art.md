Visual rules. Pixel art, top-down 3/4, cozy + mythic.

## Screen
- Viewport 640×360, integer scaling, `canvas_items` stretch
- Texture filter: nearest (already set)
- Font: PixelPurl (`themes/`)

## Grid & scale
| Thing | Size | Notes |
|---|---|---|
| Tile | **16×16** | grid unit for [[Building]] footprint, natural resources |
| Kin | **16×32** canvas | 1 tile wide, 2 tall; pivot at feet |
| Building | multiples of 16 | footprint in cells, sprite may be taller than footprint |
| Natural resource | multiples of 16 | e.g. tree 2×1 footprint, taller sprite |
| Resource icon | 16×16 (UI may scale ×2) | current icons are 32×32 → decide |

- Canvas size = content size (no big empty canvas; old 64×64 Farmer is ~6×16 content)
- Pivot / origin at the base (feet / footprint bottom) → y-sort works

## View
- Top-down 3/4: seen from above, front face visible
- Square grid
- **Y-sort** for overlap (Kin behind / in front of buildings, trees)
- Light from **top-left**, shadows bottom-right (one rule for every sprite)

## Outline
- **No black outline**
- Edge = darkest shade of the object's own color ramp
- Softer, dreamlike, cozy

## Palette
- **Strict, extendable**: every color from `palette.pal` / `Palette.png`
- Missing color (e.g. skin tone) → add to the palette, not only to one sprite
- Muted earth tones: ochre, rust, olive, grey-blue
- Keep saturated accents for few things: fire, ochre in rites, moon glow, UI highlights

## Readability
- Kin must read at 1× scale: silhouette + 1–2 distinctive colors per Kin
- Interactive objects (resources, buildings) contrast with the ground
- Ground: low contrast, few colors (grass currently 3 colors, good)

## Mood (with features, not before)
| Feature | Visual |
|---|---|
| Day / night ([[Seasons]]) | `CanvasModulate` tint by time of day |
| Hearth | warm `PointLight2D` at night |
| Full Moon Night | cold blue tint, moon indicator bottom-right |
| [[Afterlife]] | same assets, desaturated / shifted palette (cheap "other world") |
| Rites | particles + light pulse |
| Hauling | carried item visible on the Kin |
| Construction | scaffold / half-built sprite |

## Current assets vs rules
| Asset | Status |
|---|---|
| `Camp.png` | on palette ✓; 64×64 canvas, content 34×47 → crop |
| `kin_female2_16x32.png` | right size ✓; off-palette colors → recolor or extend palette |
| `Tree.png` | off-palette greens → recolor; 64×64 canvas → crop |
| `loggingcamp.png` | off-palette → recolor |
| `Farmer*.png` | old scale (~6×16) → replace with 16×32 Kin |
| `Grass.png` | 16px tiles ✓; 1 off-palette color |
| `Icons/*` | 32×32 → decide icon size |

## Workflow
1. Style frame: one 640×360 mock screen (hearth, tent, 3 Kin, trees, reed, stone, moon UI) → validates scale + palette
2. Then assets per milestone, only what the feature needs

---

- [ ] Style frame
- [ ] Decide icon size
- [ ] Recolor tree, Kin, logging camp to palette
- [ ] Crop 64×64 canvases
- [ ] Y-sort + pivots in scenes
