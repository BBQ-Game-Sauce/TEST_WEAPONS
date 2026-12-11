# Credits and dependencies

This addon bundles third-party content. None of the models, textures or sounds here were
made by the maintainer of this repository.

## Content

| What | Source | Workshop ID |
|---|---|---|
| `models/weapons/v_t21.*`, `w_t21.*` | Star Wars Weapons, by SyntaxError752 | `183549197` |
| `materials/models/weapons/w_models/t21/*` | same | `183549197` |
| `materials/models/weapons/v_models/hands/*` | same | `183549197` |
| `materials/vgui/entities/weapon_752_t21.*` | same | `183549197` |
| `sound/weapons/t21_fire.wav`, `t21_reload.wav` | same | `183549197` |
| `sound/weapons/t21/t21_fire.ogg` | GCH\|Weapons\|02 | `3437928879` |
| `sound/cw/wpn_republic_lg_clipin.wav` | same | `3437928879` |
| `materials/hud/killicons/t21.*` | same | `3437928879` |

SyntaxError752's Workshop page asks that appropriate credit be given when these weapons
are used on a server. The meshes themselves originate from the cancelled
*Star Wars: Battlefront III*, and are the property of their respective rights holders.

The SWEP script (`lua/weapons/weapon_752bf3_t21.lua`) is a reworked version of
SyntaxError752's original `weapon_752_t21`, ported onto the TFA base for GENETIC.

## Required addons

| Addon | Workshop ID | Needed for |
|---|---|---|
| TFA Base | `2840031720` | `SWEP.Base = "tfa_gun_base"`, muzzle flash. Hard requirement. |
| `rw_sw_*` effects set | — | Tracers and impact effects. Optional: without it the weapon fires normally but has no tracer or impact sprite. |

Everything else the weapon references is bundled in this repository.
