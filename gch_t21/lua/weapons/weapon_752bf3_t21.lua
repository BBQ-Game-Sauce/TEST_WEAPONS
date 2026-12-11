AddCSLuaFile()
-- T-21 Heavy Blaster. Reworked onto the g_z6_minigun layout: flat TFA config, no functions.
-- Models/sounds from the SYN BF3 pack (models/weapons/synbf3). Effects from the rw_sw_* set.
if ( CLIENT ) then
    SWEP.PrintName          = "T-21 Тяжёлый бластер"
    SWEP.Author             = "Original Addon by SYN, Reworked for GENETIC"
    SWEP.BounceWeaponIcon	= false
    SWEP.Slot               = 2
    SWEP.SlotPos            = 3
end

SWEP.PrintName = "T-21 Тяжёлый бластер"
SWEP.Base							= "tfa_gun_base"
SWEP.Manufacturer 					= "BlasTech Industries"
SWEP.Spawnable						= true
SWEP.Category						= "GENETIC · Оружие"
SWEP.AdminSpawnable					= true
SWEP.DrawCrosshair					= true
SWEP.DrawCrosshairIS 				= true
SWEP.Type							= "Heavy Blaster"
SWEP.DrawAmmo						= true
SWEP.data 							= {}
SWEP.data.ironsights				= 1
SWEP.Secondary.IronFOV				= 70
SWEP.FiresUnderwater 				= true

-- Sound Settings
SWEP.IronInSound 					= nil
SWEP.IronOutSound 					= nil
SWEP.CanBeSilenced					= false
SWEP.Silenced 						= false
SWEP.SelectiveFire					= false
SWEP.DisableBurstFire				= true
SWEP.OnlyBurstFire					= false
SWEP.DefaultFireMode 				= "auto"
SWEP.FireModeName 					= nil
SWEP.DisableChambering 				= true

SWEP.Primary.ClipSize				= 35
SWEP.Primary.DefaultClip 			= 0
SWEP.Primary.RPM					= 180
SWEP.Primary.RPM_Burst				= 180
SWEP.Primary.Ammo					= "ar2"
SWEP.Primary.AmmoConsumption 		= 1
SWEP.Primary.Range 					= 35000
SWEP.Primary.RangeFalloff 			= -1
SWEP.Primary.NumShots				= 1
SWEP.Primary.Automatic				= true
SWEP.Primary.RPM_Semi				= nil
SWEP.Primary.BurstDelay				= 0.2
SWEP.Primary.Sound 					= Sound( "weapons/t21/t21_fire.ogg" )
SWEP.Primary.ReloadSound 			= Sound( "cw/wpn_republic_lg_clipin.wav" )
SWEP.Primary.PenetrationMultiplier 	= 0.5
SWEP.Primary.Damage					= 68
SWEP.Primary.HullSize 				= 0

SWEP.FireModes = {
	"Auto"
}

SWEP.IronRecoilMultiplier			= 0.45
SWEP.CrouchRecoilMultiplier			= 0.3
SWEP.JumpRecoilMultiplier			= 1.6
SWEP.WallRecoilMultiplier			= 1.15
SWEP.ChangeStateRecoilMultiplier	= 1.4
SWEP.CrouchAccuracyMultiplier		= 0.7
SWEP.ChangeStateAccuracyMultiplier	= 1.25
SWEP.JumpAccuracyMultiplier			= 2.5
SWEP.WalkAccuracyMultiplier			= 1.3
SWEP.NearWallTime 					= 0.25
SWEP.ToCrouchTime 					= 0.25
SWEP.WeaponLength 					= 42
SWEP.SprintFOVOffset 				= 0
SWEP.ProjectileVelocity 			= 0

SWEP.ProjectileEntity 				= nil
SWEP.ProjectileModel 				= nil

-- SYN's original T-21, not the GCH repack's synbf3/c_t21. The repack ships that mesh
-- without its T_T21_C material, and SYN's t21_base texture is UV'd for THIS mesh only.
-- v_t21 is an old-style viewmodel with the arms baked in, so UseHands must be false
-- and the FOV is 50 (SYN's own value); c_hands FOVs around 70 look wrong on it.
-- Models and materials are vendored in addons/gch_t21_content so this does not
-- depend on "Star Wars Weapons" (workshop 183549197) staying subscribed.
SWEP.ViewModel						= "models/weapons/v_t21.mdl"
SWEP.WorldModel						= "models/weapons/w_t21.mdl"
SWEP.ViewModelFOV					= 50
SWEP.ViewModelFlip					= false
SWEP.MaterialTable 					= nil
SWEP.UseHands 						= false
SWEP.HoldType 						= "ar2"

SWEP.ShowWorldModel = true

-- Blowback is OFF deliberately. TFA accumulates BlowbackCurrent in the viewmodel
-- render path; in third person the viewmodel is not drawn, so it never decays and
-- the residual offset oscillates when you switch back to first person.
-- v_t21 does have ACT_VM_PRIMARYATTACK, so the fire animation carries the firing feel.
SWEP.BlowbackEnabled 				= false
SWEP.BlowbackVector 				= Vector(0, 0, 0)
SWEP.BlowbackCurrentRoot			= 0
SWEP.BlowbackCurrent 				= 0
SWEP.BlowbackBoneMods 				= nil
SWEP.Blowback_Only_Iron 			= false
SWEP.Blowback_PistolMode 			= false
SWEP.Blowback_Shell_Enabled 		= false
SWEP.Blowback_Shell_Effect 			= "None"

SWEP.DoMuzzleFlash 					= false
SWEP.CustomMuzzleFlash 				= true
SWEP.MuzzleFlashEffect 				= "tfa_muzzleflash_gauss"
SWEP.Tracer							= 0
SWEP.TracerName 					= "rw_sw_laser_blue"
SWEP.TracerCount 					= 1
SWEP.TracerLua 						= false
SWEP.ImpactEffect 					= "rw_sw_impact_blue"
SWEP.ImpactDecal 					= "FadingScorch"

SWEP.VMPos = Vector(0, 0, 0)
SWEP.VMAng = Vector(0, 0, 0)

SWEP.IronSightTime 					= 0.45
SWEP.Primary.KickUp					= 0.55
SWEP.Primary.KickDown				= 0.22
SWEP.Primary.KickHorizontal			= 0.18
SWEP.Primary.StaticRecoilFactor 	= 0.1
SWEP.Primary.Spread 				= 0.016
SWEP.Primary.IronAccuracy 			= 0.002
SWEP.Primary.SpreadMultiplierMax 	= 2.5
SWEP.Primary.SpreadIncrement 		= 0.35
SWEP.Primary.SpreadRecovery 		= 3
SWEP.MoveSpeed 						= 0.8
SWEP.IronSightsMoveSpeed 			= 0.5
SWEP.Primary.DisplayFalloff         = nil

-- SYN's own value for this mesh. Was -2.26 -3.5 0.72, tuned for the c_ model.
SWEP.IronSightsPos 					= Vector(-4.6, -4, -2)
SWEP.IronSightsAng 					= Vector(0, 0, 0)
SWEP.RunSightsPos 					= Vector(3.5, -2, 0)
SWEP.RunSightsAng 					= Vector(-22, 35, -22)
SWEP.InspectEnabled 				= true
SWEP.InspectPos 					= Vector(8, -6, -2)
SWEP.InspectAng 					= Vector(15, 40, 5)

-- v_t21.mdl has 9 sequences: ACT_VM_DRAW, ACT_VM_IDLE, ACT_VM_IDLE_EMPTY,
-- ACT_VM_PRIMARYATTACK, ACT_VM_SECONDARYATTACK, ACT_VM_RELOAD, ACT_VM_HAND_SIGNAL.
-- It HAS a real reload, so procedural reload must stay off or the two fight each other.
-- It has NO holster animation, so procedural holster stays on.
SWEP.ProceduralHolsterPos = Vector(12, 0, 8)
SWEP.ProceduralHolsterAng = Vector(-40, 0, 0)
SWEP.DoProceduralReload = false

SWEP.ViewModelBoneMods = nil

-- Attachments and Customization
SWEP.VElements = {}
SWEP.WElements = {}

SWEP.ThirdPersonReloadDisable		= false
SWEP.Primary.DamageType = bit.bor(DMG_ENERGYBEAM, DMG_BULLET)
SWEP.DamageType = bit.bor(DMG_ENERGYBEAM, DMG_BULLET)

SWEP.RTScopeAttachment				= -1
SWEP.Scoped_3D 						= false
SWEP.Secondary.ScopeTable 			= nil

DEFINE_BASECLASS( SWEP.Base )
