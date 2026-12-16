PtDesigns — Industrial Rooftops v1.0

24 static 2D cyberpunk city pixel-art props. Vents, AC units, water tanks,
dishes, antennas, solar panels and generators.

Designed by PtDesigns, Packaged with AI tools. Released under CC0 1.0 (see
LICENSE.txt) — free for personal and commercial use, no attribution required.

WHAT THESE ARE (AND ARE NOT)
- Individual transparent PNG props (RGBA), mixed sizes (110–251 px wide,
  164–280 px tall).
- Painted pixel-art style with soft, anti-aliased edges and an
  isometric-inspired viewpoint.
- Not a tile set or grid-aligned, and not animated (single frame per prop).
- Every prop was generated at roughly the same pixel size, so relative scale
  is not coordinated: small items are as large as furniture. Scale individual
  props down in-engine (the furnished example does this).

CONTENTS
- sprites/ — 24 trimmed PNGs, 8 px transparent padding on every side, named
  NN_name.png.
- atlas.png — all sprites in one sheet (1004×1680).
- manifest.json — per sprite: file, size, suggested pivot, atlas_rect [x, y,
  w, h] (top-left origin), sha256.
- asset_index.csv — same data as a spreadsheet.
- previews/ — labelled contact sheets on dark and light backgrounds (1x and 2x
  nearest-neighbour).
- Example renders of these props placed in rooms built from the separate free
  Cyberpunk City Foundations tile pack (the floor/wall tiles are not included
  here):
- examples/05_industrial_rooftops_furnished.png
- examples/05_industrial_rooftops_furnished_2x.png
- source/source_sheet.png — the original generated sheet the sprites were cut
  from (alpha-cleaned).
- LICENSE.txt, README.txt.

SPRITES
  No.  name                         size (px)
  01   ventilation_fan_housing      223×194
  02   air_conditioner_unit         202×187
  03   water_tank_on_frame          189×257
  04   satellite_dish               192×220
  05   antenna_mast                 110×280
  06   solar_panel_on_frame         231×220
  07   power_generator              235×223
  08   battery_bank                 217×194
  09   metal_maintenance_workbench  225×202
  10   tool_cabinet                 188×206
  11   cable_spool                  177×201
  12   pipe_bundle                  220×164
  13   rooftop_access_hatch         251×226
  14   maintenance_ladder           125×252
  15   warning_beacon               147×188
  16   metal_storage_crate          218×203
  17   service_drone                240×176
  18   fuel_drum                    128×203
  19   rolled_tarpaulin             250×168
  20   hose_reel                    196×197
  21   utility_junction_box         135×218
  22   metal_folding_chair          163×235
  23   blank_maintenance_sign       176×226
  24   small_rooftop_planter        202×200

USING IN GODOT 4
Tested in Godot 4.7.2 (Compatibility renderer): all 24 sprites import, match
their atlas regions pixel-for-pixel and display correctly.
- Set Project Settings → Rendering → Textures → Default Texture Filter =
  Nearest (or set the filter per Sprite2D) to keep edges crisp.
- Leave mipmaps off for 2D use.
- For a bottom-centre anchor, set the Sprite2D centered = false and offset =
  -pivot_pixels.
- To use the atlas, create an AtlasTexture from atlas.png with region =
  Rect2(atlas_rect).

PIVOTS
pivot_pixels is a suggested bottom-centre point (width/2, height−8), not a
measured ground-contact point. Wall decor, rugs and items placed on tables
need manual adjustment.

KNOWN LIMITATIONS
- Every prop was generated at roughly the same pixel size, so relative scale
  is not coordinated: small items are as large as furniture. Scale individual
  props down in-engine (the furnished example does this).
- 17 service_drone overlaps the Clinic medical_service_drone.
- 11 cable_spool, 12 pipe_bundle: similar to Neon Street / Salvage items.
- 23 blank_maintenance_sign: intentionally blank.
- Softest edges after cleanup (share of visible pixels that stay
  semi-transparent): 14 maintenance_ladder (38%), 05 antenna_mast (37%), 22
  metal_folding_chair (30%), 17 service_drone (19%).

QC APPLIED FOR V1.0
- Opaque areas made fully opaque: body pixels stored at alpha 224–254 (faintly
  see-through) were snapped to 255. Edge anti-aliasing is kept.
- Invisible alpha haze (alpha 1–8) removed around every sprite; hidden RGB
  under fully transparent pixels zeroed (prevents halos when filtering).
- Tiny detached specks removed where found; every sprite re-trimmed with 8 px
  padding and the atlas rebuilt.
- Verified: every PNG opens, RGBA, consistent 8 px padding, no clipping, no
  duplicate sprites, manifest/CSV sizes and atlas rects match the sprites
  pixel-for-pixel.
- The bundled custom permission text was replaced with CC0 1.0.

PtDesigns


NOTES AND DETAILS FROM THE STORE PAGE

INDUSTRIAL ROOFTOPS (24 PROPS)
Vents, AC units, water tanks, dishes, antennas, solar panels and generators.
Includes: ventilation fan housing, air conditioner unit, water tank on frame,
satellite dish, antenna mast, solar panel on frame, power generator, battery
bank, metal maintenance workbench, tool cabinet, cable spool, pipe bundle,
rooftop access hatch, maintenance ladder, warning beacon, metal storage crate,
service drone, fuel drum, rolled tarpaulin, hose reel, utility junction box,
metal folding chair, blank maintenance sign, small rooftop planter.
Notes: 17 service_drone overlaps the Clinic medical_service_drone. 11
cable_spool, 12 pipe_bundle: similar to Neon Street / Salvage items. 23
blank_maintenance_sign: intentionally blank.
Download: cyberpunk_city_industrial_rooftops_sprites_v1.0.zip

ABOUT THE CYBERPUNK CITY SET
A complete free cyberpunk city set for 2D games: five themed prop packs of 24
sprites each, plus a Foundations pack of 51 isometric floor, wall, door,
window, fence and edge tiles on a 128x64 grid. Everything is released under
CC0.
Each pack is a separate download on the PtDesigns itch.io page, so grab only
what you need. There is no all-in-one zip.

WHAT'S IN EVERY ZIP (WHOLE SET)
- Individual transparent PNGs (sprites/ or tiles/)
- atlas.png: every asset in one sheet
- manifest.json: size, pivot / anchor, atlas_rect and sha256 for each asset
- asset_index.csv: the same data as a spreadsheet
- Contact sheets on dark and light backgrounds (1x and 2x)
- Furnished example renders
- README.txt with Godot 4 import notes (Nearest filter, pivots, AtlasTexture
  regions) and LICENSE.txt

KNOWN LIMITATIONS (WHOLE SET)
- Every prop was generated at roughly the same pixel size, so relative scale
  is not coordinated: small items (cups, tools, animals) are as large as
  furniture. Scale props individually in your engine; the furnished examples
  do this.
- Props are a painted pixel-art style with soft, anti-aliased edges and an
  isometric-inspired viewpoint. They are static (one frame each), not
  animated, and not grid-aligned.
- Foundations floor tiles have a thin dark outline, so the grid stays visible.
  Material patterns are not edge-seamless and there are no autotile rules.
  Floor variants are subtle, and special walls only come in the primary wall
  material.
- Prop scales in the example scenes were chosen by eye; the props are not
  calibrated to the tile grid.
- Some items repeat in spirit across packs (barrels, baskets, wall clocks,
  blank signs). Signs and screens are intentionally blank, with no readable
  text.

LICENSE
CC0 1.0 (public domain): use in personal and commercial projects, modify
freely, no attribution required (credit is appreciated but optional).

AI DISCLOSURE
Designed by PtDesigns, Packaged with AI tools.
