# TEST_WEAPONS

Garry's Mod weapon addons. One folder per addon, each self-contained and ready to drop
into `garrysmod\addons\`.

## Addons

| Folder | Weapon | Base | Notes |
|---|---|---|---|
| [`gch_t21`](gch_t21) | T-21 Heavy Blaster | `tfa_gun_base` | Standalone: model, materials and sounds bundled. See [its README](gch_t21/README.md) and [CREDITS](gch_t21/CREDITS.md). |

## Installing

Copy the addon's folder into:

```
<Steam>\steamapps\common\GarrysMod\garrysmod\addons\
```

so that you end up with `garrysmod\addons\gch_t21\lua\...`, then restart the game.

## Working on these

Each addon folder here is the real thing, not a packed `.gma`, so you can edit the Lua
and reload in game. If you want to edit in place without copying back and forth, replace
the folder under `addons\` with a directory junction pointing at this repository:

```powershell
cmd /c mklink /J "<Steam>\steamapps\common\GarrysMod\garrysmod\addons\gch_t21" "E:\Documents\GitHub\TEST_WEAPONS\gch_t21"
```

Garry's Mod follows junctions for loose addons, so the game and this repository then read
the same files.

## Note on content

These addons bundle third-party models, textures and sounds that originate from other
Workshop addons and from commercial games. Each addon folder carries a `CREDITS.md`
naming its sources. Keep this repository private unless you have the rights to
redistribute that content.
