PtDesigns — Cybernetic Clinic v1.0

24 static 2D cyberpunk city pixel-art props. A med chair, consoles, robot arm,
prosthetics, scanners, drones and supplies.

Designed by PtDesigns, Packaged with AI tools. Released under CC0 1.0 (see
LICENSE.txt) — free for personal and commercial use, no attribution required.

WHAT THESE ARE (AND ARE NOT)
- Individual transparent PNG props (RGBA), mixed sizes (100–241 px wide,
  173–250 px tall).
- Painted pixel-art style with soft, anti-aliased edges and an
  isometric-inspired viewpoint.
- Not a tile set or grid-aligned, and not animated (single frame per prop).
- Every prop was generated at roughly the same pixel size, so relative scale
  is not coordinated: small items are as large as furniture. Scale individual
  props down in-engine (the furnished example does this).

CONTENTS
- sprites/ — 24 trimmed PNGs, 8 px transparent padding on every side, named
  NN_name.png.
- atlas.png — all sprites in one sheet (964×1500).
- manifest.json — per sprite: file, size, suggested pivot, atlas_rect [x, y,
  w, h] (top-left origin), sha256.
- asset_index.csv — same data as a spreadsheet.
- previews/ — labelled contact sheets on dark and light backgrounds (1x and 2x
  nearest-neighbour).
- Example renders of these props placed in rooms built from the separate free
  Cyberpunk City Foundations tile pack (the floor/wall tiles are not included
  here):
- examples/04_cybernetic_clinic_furnished.png
- examples/04_cybernetic_clinic_furnished_2x.png
- source/source_sheet.png — the original generated sheet the sprites were cut
  from (alpha-cleaned).
- LICENSE.txt, README.txt.

SPRITES
  No.  name                                size (px)
  01   reclining_medical_chair             202×231
  02   diagnostic_console                  174×237
  03   medical_supply_cabinet              160×250
  04   examination_table                   238×193
  05   surgical_robot_arm_on_base          203×244
  06   instrument_tray                     186×213
  07   prosthetic_hand_on_stand            101×220
  08   prosthetic_leg_on_stand             100×237
  09   scanner_arch_on_base                241×242
  10   wall_monitor_on_freestanding_mount  165×241
  11   medicine_vial_cluster               185×209
  12   medical_cooler                      212×197
  13   rolling_stool                       182×220
  14   privacy_screen                      200×226
  15   sterile_storage_case                210×188
  16   charging_pedestal                   161×227
  17   medical_service_drone               238×211
  18   handwash_sink                       162×224
  19   biohazard_bin                       158×213
  20   sealed_bandage_pack                 235×173
  21   portable_scanner                    165×195
  22   precision_tool_kit                  223×226
  23   oxygen_cylinder                     100×243
  24   emergency_lamp                      179×239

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
- 02 diagnostic_console and 10 wall_monitor: tiny generic human-body diagrams
  on screens.
- 14 privacy_screen: plain panel.
- 21 portable_scanner and 20 sealed_bandage_pack: small items at furniture
  size.
- Softest edges after cleanup (share of visible pixels that stay
  semi-transparent): 24 emergency_lamp (25%), 07 prosthetic_hand_on_stand
  (23%), 13 rolling_stool (22%), 08 prosthetic_leg_on_stand (22%).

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

CYBERNETIC CLINIC (24 PROPS)
A med chair, consoles, robot arm, prosthetics, scanners, drones and supplies.
Includes: reclining medical chair, diagnostic console, medical supply cabinet,
examination table, surgical robot arm on base, instrument tray, prosthetic
hand on stand, prosthetic leg on stand, scanner arch on base, wall monitor on
freestanding mount, medicine vial cluster, medical cooler, rolling stool,
privacy screen, sterile storage case, charging pedestal, medical service
drone, handwash sink, biohazard bin, sealed bandage pack, portable scanner,
precision tool kit, oxygen cylinder, emergency lamp.
Notes: 02 diagnostic_console and 10 wall_monitor: tiny generic human-body
diagrams on screens. 14 privacy_screen: plain panel. 21 portable_scanner and
20 sealed_bandage_pack: small items at furniture size.
Download: cyberpunk_city_cybernetic_clinic_sprites_v1.0.zip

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
