# GCH T-21 Heavy Blaster — standalone addon

A self-contained TFA SWEP: script, model, materials and sounds all live in this one
folder. Nothing here depends on another addon staying subscribed.

## Layout

```
addon.json
lua\weapons\weapon_752bf3_t21.lua          the SWEP (stats, recoil, sights)
models\weapons\v_t21.*                     viewmodel (arms baked in)
models\weapons\w_t21.*                     world model + .phy collision
materials\models\weapons\w_models\t21\     t21_base: albedo, normal, phong exponent
materials\models\weapons\v_models\hands\   v_sw_hand, v_sw_sleeve (the baked-in arms)
materials\vgui\entities\                   weapon selection icon
materials\hud\killicons\t21.*              kill icon
sound\weapons\t21\t21_fire.ogg             fire sound (referenced by the SWEP)
sound\cw\wpn_republic_lg_clipin.wav        reload sound (referenced by the SWEP)
sound\weapons\t21_fire.wav                 unused: SYN's original fire sound
sound\weapons\t21_reload.wav               unused: SYN's original reload sound
```

## Where things came from

- Model and textures: **Star Wars Weapons** by SyntaxError752, workshop `183549197`.
  The `synbf3` path in the weapon's class name comes from that author's Steam id,
  `SYN-752`; the meshes were ripped from the cancelled *Battlefront III*.
- Fire sound, reload sound and icons: **GCH|Weapons|02**, workshop `3437928879`.

Both are vendored here, so neither needs to be subscribed.

## Still external

These are Lua-side and cannot be vendored as files:

- `SWEP.Base = "tfa_gun_base"` — requires **TFA Base**, workshop `2840031720`.
- `MuzzleFlashEffect = "tfa_muzzleflash_gauss"` — TFA Base.
- `TracerName = "rw_sw_laser_blue"` and `ImpactEffect = "rw_sw_impact_blue"` — from the
  `rw_sw_*` Star Wars effects set. Without it the shots simply have no tracer or impact
  effect; the weapon still fires and does damage.

## Notes on the setup

`v_t21.mdl` is an old-style `v_` viewmodel with the arms modelled into it, which is why
`SWEP.UseHands = false` and `SWEP.ViewModelFOV = 50`. Turning `UseHands` on draws TFA's
`c_hands` arms on top of the baked-in pair.

Do not point this SWEP at `models/weapons/synbf3/c_t21.mdl` from GCH|Weapons|02. That is
a different, higher-poly mesh whose material (`T_T21_C`) was never shipped, and the
`t21_base` texture here is UV-mapped for this mesh only.

`BlowbackEnabled` is off deliberately — TFA accumulates `BlowbackCurrent` in the
viewmodel render path, which never decays in third person and then oscillates when you
switch back to first person.

## Tuning

In `lua\weapons\weapon_752bf3_t21.lua`:

- damage, RPM, clip — the `SWEP.Primary.*` block
- recoil — `KickUp` / `KickDown` / `KickHorizontal`; `StaticRecoilFactor` is the share
  applied permanently to your aim, the rest springs back, so `0` makes recoil cosmetic
- spread — `Spread` (hip) and `IronAccuracy` (aimed)
- sight position — `IronSightsPos`, as x = right/left, y = forward/back, z = up/down

Save, then re-equip the weapon; change map if the change does not take.
