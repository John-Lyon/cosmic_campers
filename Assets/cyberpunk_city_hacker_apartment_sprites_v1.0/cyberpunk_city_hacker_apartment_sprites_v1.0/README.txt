PtDesigns — Hacker Apartment v1.0

24 static 2D cyberpunk city pixel-art props. A futon, desk setup, monitors, a
server cabinet, cables, snacks and gear.

Designed by PtDesigns, Packaged with AI tools. Released under CC0 1.0 (see
LICENSE.txt) — free for personal and commercial use, no attribution required.

WHAT THESE ARE (AND ARE NOT)
- Individual transparent PNG props (RGBA), mixed sizes (80–233 px wide,
  134–222 px tall).
- Painted pixel-art style with soft, anti-aliased edges and an
  isometric-inspired viewpoint.
- Not a tile set or grid-aligned, and not animated (single frame per prop).
- Every prop was generated at roughly the same pixel size, so relative scale
  is not coordinated: small items are as large as furniture. Scale individual
  props down in-engine (the furnished example does this).

CONTENTS
- sprites/ — 24 trimmed PNGs, 8 px transparent padding on every side, named
  NN_name.png.
- atlas.png — all sprites in one sheet (932×1332).
- manifest.json — per sprite: file, size, suggested pivot, atlas_rect [x, y,
  w, h] (top-left origin), sha256.
- asset_index.csv — same data as a spreadsheet.
- previews/ — labelled contact sheets on dark and light backgrounds (1x and 2x
  nearest-neighbour).
- Example renders of these props placed in rooms built from the separate free
  Cyberpunk City Foundations tile pack (the floor/wall tiles are not included
  here):
- examples/03_hacker_apartment_furnished.png
- examples/03_hacker_apartment_furnished_2x.png
- source/source_sheet.png — the original generated sheet the sprites were cut
  from (alpha-cleaned).
- LICENSE.txt, README.txt.

SPRITES
  No.  name                                size (px)
  01   low_futon_bed                       233×167
  02   compact_sofa                        216×180
  03   computer_desk                       213×215
  04   rolling_desk_chair                  131×200
  05   server_cabinet                      137×221
  06   widescreen_monitor_on_stand         194×185
  07   keyboard                            214×134
  08   headset_on_stand                    137×188
  09   small_desktop_computer_tower        149×195
  10   cable_coil                          189×149
  11   portable_battery                    181×160
  12   takeaway_noodle_carton              179×195
  13   coffee_mug                          141×151
  14   potted_succulent                    131×183
  15   metal_storage_trunk                 195×178
  16   laundry_basket                      189×178
  17   floor_lamp                          80×216
  18   wall_display_on_stand_without_text  164×222
  19   game_console                        208×161
  20   speaker_pair                        190×160
  21   stacked_data_cartridges             170×156
  22   shoe_pair                           184×144
  23   folded_blanket                      201×150
  24   small_refrigerator                  186×211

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
- 21 stacked_data_cartridges: small label marks, muddy at 1x.
- 11 portable_battery: faint glyph-like marks on the side.
- 07 keyboard: flat, approximate perspective.
- 18 wall_display_on_stand_without_text: intentionally blank.
- Softest edges after cleanup (share of visible pixels that stay
  semi-transparent): 17 floor_lamp (25%), 08 headset_on_stand (21%), 10
  cable_coil (21%), 04 rolling_desk_chair (20%).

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

HACKER APARTMENT (24 PROPS)
A futon, desk setup, monitors, a server cabinet, cables, snacks and gear.
Includes: low futon bed, compact sofa, computer desk, rolling desk chair,
server cabinet, widescreen monitor on stand, keyboard, headset on stand, small
desktop computer tower, cable coil, portable battery, takeaway noodle carton,
coffee mug, potted succulent, metal storage trunk, laundry basket, floor lamp,
wall display on stand, game console, speaker pair, stacked data cartridges,
shoe pair, folded blanket, small refrigerator.
Notes: 21 stacked_data_cartridges: small label marks, muddy at 1x. 11
portable_battery: faint glyph-like marks on the side. 07 keyboard: flat,
approximate perspective. 18 wall_display_on_stand_without_text: intentionally
blank.
Download: cyberpunk_city_hacker_apartment_sprites_v1.0.zip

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
