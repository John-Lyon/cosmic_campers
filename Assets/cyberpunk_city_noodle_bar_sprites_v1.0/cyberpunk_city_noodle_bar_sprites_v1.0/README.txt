PtDesigns — Noodle Bar v1.0

24 static 2D cyberpunk city pixel-art props. A noodle counter, stools,
cooktops, bowls, dumpling steamers and a service robot.

Designed by PtDesigns, Packaged with AI tools. Released under CC0 1.0 (see
LICENSE.txt) — free for personal and commercial use, no attribution required.

WHAT THESE ARE (AND ARE NOT)
- Individual transparent PNG props (RGBA), mixed sizes (98–245 px wide,
  136–259 px tall).
- Painted pixel-art style with soft, anti-aliased edges and an
  isometric-inspired viewpoint.
- Not a tile set or grid-aligned, and not animated (single frame per prop).
- Every prop was generated at roughly the same pixel size, so relative scale
  is not coordinated: small items are as large as furniture. Scale individual
  props down in-engine (the furnished example does this).

CONTENTS
- sprites/ — 24 trimmed PNGs, 8 px transparent padding on every side, named
  NN_name.png.
- atlas.png — all sprites in one sheet (980×1554).
- manifest.json — per sprite: file, size, suggested pivot, atlas_rect [x, y,
  w, h] (top-left origin), sha256.
- asset_index.csv — same data as a spreadsheet.
- previews/ — labelled contact sheets on dark and light backgrounds (1x and 2x
  nearest-neighbour).
- Example renders of these props placed in rooms built from the separate free
  Cyberpunk City Foundations tile pack (the floor/wall tiles are not included
  here):
- examples/02_noodle_bar_furnished.png
- examples/02_noodle_bar_furnished_2x.png
- source/source_sheet.png — the original generated sheet the sprites were cut
  from (alpha-cleaned).
- LICENSE.txt, README.txt.

SPRITES
  No.  name                                size (px)
  01   noodle_bar_counter                  228×256
  02   metal_dining_table                  219×176
  03   bar_stool                           98×167
  04   kitchen_refrigerator                149×236
  05   induction_cooktop                   219×176
  06   stock_pot                           176×168
  07   noodle_bowl                         175×146
  08   chopstick_holder                    103×195
  09   condiment_bottle_cluster            205×191
  10   ceramic_teapot                      182×149
  11   drink_dispenser                     132×232
  12   dumpling_steamer                    202×209
  13   tray_of_bao_buns                    222×167
  14   hanging_pan_rack                    206×192
  15   food_preparation_bench              245×229
  16   cashier_terminal                    181×189
  17   menu_display_on_stand_without_text  130×207
  18   metal_food_tray                     212×136
  19   stacked_bowl_rack                   200×204
  20   ingredient_crate                    204×179
  21   waste_bin                           148×218
  22   water_pitcher                       146×191
  23   small_aquarium_on_cabinet           188×230
  24   service_robot                       156×259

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
- 09 condiment_bottle_cluster: tiny pseudo-labels, no readable text.
- 24 service_robot: cartoon face; scale not matched to counters.
- 17 menu_display_on_stand_without_text: intentionally blank.
- 08 chopstick_holder and 22 water_pitcher: tiny items drawn as large as
  furniture.
- Softest edges after cleanup (share of visible pixels that stay
  semi-transparent): 03 bar_stool (26%), 14 hanging_pan_rack (25%), 02
  metal_dining_table (21%), 17 menu_display_on_stand_without_text (16%).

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

NOODLE BAR (24 PROPS)
A noodle counter, stools, cooktops, bowls, dumpling steamers and a service
robot.
Includes: noodle bar counter, metal dining table, bar stool, kitchen
refrigerator, induction cooktop, stock pot, noodle bowl, chopstick holder,
condiment bottle cluster, ceramic teapot, drink dispenser, dumpling steamer,
tray of bao buns, hanging pan rack, food preparation bench, cashier terminal,
menu display on stand, metal food tray, stacked bowl rack, ingredient crate,
waste bin, water pitcher, small aquarium on cabinet, service robot.
Notes: 09 condiment_bottle_cluster: tiny pseudo-labels, no readable text. 24
service_robot: cartoon face; scale not matched to counters. 17
menu_display_on_stand_without_text: intentionally blank. 08 chopstick_holder
and 22 water_pitcher: tiny items drawn as large as furniture.
Download: cyberpunk_city_noodle_bar_sprites_v1.0.zip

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
