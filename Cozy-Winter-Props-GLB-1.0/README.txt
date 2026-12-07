COZY WINTER SET - SNOW PROPS FOR STYLISED FARM AND GARDEN SCENES / version 1.0
Midnight Misfit Studio . midnightmisfitstudio.support@gmail.com . FREE

24 stylised low-poly winter props: snow ground tiles, a trodden path tile, a
snowed-under soil plot, three snow piles, snow-capped fence post and rail,
three snowy pines, a bare tree, a snowman, a wooden sled, a lantern post with
a glowing lamp, a firewood stack, a log, a snowball and a snowball pyramid, an
icicle strip, a round hay bale, a signpost and a birdhouse. Plain named
base-colour materials, no textures (the Unity edition adds one 64 px particle
dot). Made to mix with Cozy Crops and Cozy Farm Animals: same scale, same
flat-colour style, the fence pieces share the Cozy Crops fence footprint.

WHAT IS INSIDE THIS DOWNLOAD
GLB/      24 GLB files (glTF 2.0 binary, Y up, metres, origin at the base
          centre, transforms applied, one mesh object per file)
The other formats are separate downloads on the same page. Every zip has this
README, the LICENSE, PROVENANCE and CHANGELOG.

SIZES (width x depth x height, measured from the delivered GLBs)
Snow_Ground_1x1        1.00 x 1.00 x 0.10 m,   640 triangles
Snow_Ground_2x2        2.00 x 2.00 x 0.12 m,  2040 triangles
Snow_Path_1x1          1.00 x 1.00 x 0.08 m,   960 triangles
Snow_Soil_Plot_1x1     1.00 x 1.00 x 0.11 m,  1152 triangles
Snow_Pile_Small        1.03 x 1.00 x 0.40 m,   300 triangles
Snow_Pile_Medium       1.94 x 1.84 x 0.80 m,   300 triangles
Snow_Pile_Large        3.23 x 3.58 x 1.40 m,   300 triangles
Fence_Post_Snow        0.13 x 0.13 x 0.90 m,   158 triangles
Fence_Rail_Snow        1.00 x 0.06 x 0.14 m,   236 triangles
Pine_Tree_Small        1.21 x 1.17 x 1.60 m,   326 triangles
Pine_Tree_Medium       1.82 x 1.78 x 2.60 m,   420 triangles
Pine_Tree_Large        2.42 x 2.40 x 3.60 m,   514 triangles
Bare_Tree              1.84 x 1.53 x 2.79 m,  2770 triangles
Snowman                1.01 x 0.60 x 1.31 m,  1546 triangles
Wooden_Sled            0.50 x 1.11 x 0.23 m,   500 triangles
Lantern_Post           0.22 x 0.49 x 1.80 m,   588 triangles
Firewood_Stack         0.65 x 0.52 x 0.77 m,   556 triangles
Log_Snow               0.90 x 0.29 x 0.31 m,   268 triangles
Snowball               0.20 x 0.20 x 0.20 m,   168 triangles
Snowball_Stack         0.60 x 0.55 x 0.53 m,  1680 triangles
Icicle_Strip           0.60 x 0.05 x 0.25 m,   102 triangles   (pivot: top centre, hangs down)
Hay_Bale_Round_Snow    1.00 x 1.21 x 1.27 m,   716 triangles
Signpost_Snow          0.60 x 0.14 x 1.60 m,   386 triangles
Birdhouse_Snow         0.33 x 0.33 x 1.80 m,   426 triangles

Triangles: 102 to 2770 per object, 17052 in total. Materials: 21 flat
colours named "Winter ...". "Winter Lantern Glow" carries an emission colour.

HOW THE PIECES FIT
- Snow_Ground_1x1 / _2x2 are exactly 1 x 1 and 2 x 2 m with a flat 5 cm edge,
  so they tile seamlessly; the gentle bumps stay inside the tile. They are open
  underneath: place them on your ground plane (or sink them 5 cm).
- Snow_Path_1x1 runs along X (the packed strip is |y| < 0.25 m); chain path
  tiles along X and put snow ground tiles on both sides. The path tile's X ends
  carry the trodden dip, so against a plain snow tile there is a 1 cm step.
- Snow_Soil_Plot_1x1 is the winter twin of Cozy Crops' Soil_Plot_1x1: exactly
  1 x 1 m, three ridges under snow, dark soil on the ridge flanks and bed sides.
- Fence_Post_Snow (0.90 m, base 0.09 x 0.09 m) and Fence_Rail_Snow (1.00 m
  long, origin at the bottom centre) use the Cozy Crops fence footprint: posts
  every metre, rails between them at 0.25 and 0.60 m.
- Icicle_Strip is 0.6 m wide and hangs DOWN from its pivot (top centre): place
  it at the underside of an eave, rail or roof edge.
- Snow piles are mounds about 2.6 x height wide; pivot at the footprint centre.
- Snowman, signpost and birdhouse face -Y in Blender (+Z in Unity).
- Lantern_Post: the lamp glass uses the emissive "Winter Lantern Glow"
  material; add your own point light for actual illumination.

ENGINES
Unity 6 URP: use the ready-made package, see the Unity section below. Other
  Unity versions: import the GLBs with glTFast or UnityGLTF, or the FBX files
  (Scale Factor 1, Convert Units on); materials import as plain colours.
Godot 4: drop the GLB files into the project; origins and Y-up are already
  right. Blender / other glTF viewers: open Cozy-Winter-Set.blend or import any
  GLB; three.js works too. Unreal: the ready-made UE 5.8 project or the FBX files.

LIMITS (please read)
- No textures or UV maps in the models: all colour comes from named material
  base colours. The only texture is the Unity snowfall dot.
- No animation, no skeletons, no LODs, no colliders (only the Unreal edition has
  box collision). Snow is modelled geometry.
- Stylised silhouettes, not botanical references. Triangle counts up to 2770.
- The snowfall is a Unity particle system only; Godot, Unreal and other engines
  need their own emitter.

UNITY 6 URP EDITION (separate download, Cozy-Winter-Set-Unity6-URP-1.0.unitypackage)
Tested in Unity 6000.6.8f1 with Universal Render Pipeline 17.6.0
(package com.unity.render-pipelines.universal, manifest entry 17.6.0),
built and re-imported in batch mode on 2026-11-05.
Import: Assets > Import Package > Custom Package..., pick the .unitypackage and
  import everything. It creates Assets/CozyWinter/ with Models (24 FBX, exported
  from Cozy-Winter-Set.blend with applied transforms so every mesh imports with
  rotation 0 and scale 1), Materials (23: 21 URP Lit flat colours named like
  the Blender swatches, "Winter Lantern Glow" with a warm emission colour,
  "Winter Snowfall" on URP Particles/Unlit, "Winter Showcase Ground" for the demo
  scene), Textures (Winter_SnowDot.png, the only texture: a 64 x 64 soft white dot
  for the snowfall), Prefabs (25) and Scenes/WinterShowcase.unity.
Needs a URP project (shaders "Universal Render Pipeline/Lit" and
  "Universal Render Pipeline/Particles/Unlit"). In a Built-in or HDRP project the
  materials show pink; reassign your own shader via Edit > Rendering > Materials >
  Convert... or pick the FBX meshes and use your own materials.
Prefabs: each mesh prefab is an empty root at the pivot with one child
  <Name>_Mesh (MeshFilter + MeshRenderer). Pivot is the base centre, except
  Icicle_Strip whose pivot is the TOP centre (drop it at the eave edge and it
  hangs down). Snowfall is a ParticleSystem prefab: ~30 flakes per second with a
  9-13 s lifetime (about 330 alive, max 450) over a 20 x 20 m box 9 m above its
  origin, gentle drift via velocity and noise modules, prewarm on. Put it at the
  centre of the area you want snowed on; scale the shape module for bigger areas.
WinterShowcase.unity: an 8 x 8 m snow floor from the tiles (2x2 and 1x1 tiles,
  one path row, four soil plots), a fence row with snow caps, all props, three
  pines, the bare tree, the snowfall and a camera with a pale blue-grey solid
  background. The small eave the icicles hang from is a scene-only cube.
Verified after re-importing the package into a clean copy of the project:
  25 prefabs, no missing scripts, only URP Lit / Particles Unlit shaders, scene
  opens with 79 renderers, snowfall produces 329 particles after a 6 s
  simulation, capture rendered in batch mode.
  Prefab sizes match the GLBs within 1 cm. Not tested: Unity 2021/2022, other
  Unity 6 releases, Built-in RP, HDRP, player builds, Play-mode snowfall timing.

UNREAL ENGINE 5.8 EDITION (separate download)
Open CozyWinterSet.uproject in Unreal Engine 5.8, or copy Content/CozyWinterSet into
  your own project's Content folder. Built and checked in 5.8.4: 24 static meshes,
  triangle counts and sizes match the source, each mesh has one simple box collision,
  one LOD, Nanite off. All colours are instances of M_FlatColor. The Snowfall particle
  system exists only in the Unity edition. Not tested: other engine versions, packaged
  builds.

VERIFICATION
Every GLB was re-imported into a fresh Blender 5.2 scene and checked for object
count, triangle count, spec size, pivot at the base (top for the icicles), named
materials and absence of images or external buffers; every FBX was re-imported
and compared with its GLB (size, origin, triangles, materials).
The Unity edition was built with an Editor script in batch mode, exported, re-imported into a clean project and checked again in batch mode (Unity 6000.6.8f1, URP 17.6.0); see the Unity section above.
