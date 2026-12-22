-- Weapon Throw 0.41.5 for GTA VI (game build 1.0.2.1), a Luau script for VISE 0.9.0 or newer.
-- MIT licence, see weapon_throw/LICENSE.txt. The table of weapon names comes from Kerosene (MIT), see the same file.
--
--   Hold aim (right click / LT) and press T : throw the gun, bat or tool in your hands.
--
-- It arcs toward the aim point and flies straight at vehicle occupants.
-- A head hit knocks people down. Some get up again, others are knocked out, and a bigger
-- weapon may kill. A small weapon (pistol, revolver, flare gun, stun gun) to
-- the body makes them stumble, anything bigger knocks them down too, with more force and damage. Then they run off or
-- fight back. It breaks glass
-- and bounces off walls. Knives, grenades and balls are left alone: the game's own throw stays as it is.
-- Your own weapons (what you carried when the game loaded, or marked in the menu) are set aside while they are away:
-- gone from your body and the wheel, but still yours with everything fitted to them. Close by, the key and their name show on them. They
-- come back after a cooldown or
-- when you pick them up.
-- Any other weapon stays on the floor; pick it up the game's own way.
--
-- Settings: VISE menu (F4 / Insert), window "Weapon Throw": keys, cooldown, damage, how people react, sounds and more.
-- They are saved in scripts/.data/weapon_throw.json. The list of all settings with their defaults is SETTINGS below.
-- Saving this file reloads it in game. Its pictures are in the folder weapon_throw next to this file.

local NAMES: { [number]: string } = {
    [0x63701876] = "Duke 1922",
    [0x29EB8AE0] = "Fairview Kalinga .50",
    [0x362C337E] = "Girardi ES9",
    [0xB46F4EFE] = "Girardi ES18",
    [0x5875B5DC] = "Klose K17",
    [0x58A6DAA2] = "Klose K17 MCD",
    [0x9FCAD864] = "Schlamm DRX",
    [0xA0F6D6A7] = "Scorpio Nipper .38",
    [0x63900E61] = "Duke Mustang .357",
    [0xB0942FB7] = "Hawk & Little .38",
    [0x796A1F2A] = "Hawk & Little Morgan",
    [0xA96D4140] = "Scorpio Akulus",
    [0x40C2BFB8] = "Wortham WCR1",
    [0x78F78BAD] = "AdB PD-90",
    [0x5EA6E528] = "BZI Vatra",
    [0x3B209582] = "Deever Tech DSG",
    [0x42A2194A] = "Schlamm DW-9",
    [0x9B877501] = "Vom Feuer VF5",
    [0xEDDA1BF8] = "Vom Feuer VF5C",
    [0x241C85A2] = "Wortham W-10",
    [0x817F229B] = "Zhang Wu Type 9",
    [0xD20C3144] = "AdB FRA",
    [0x298D4E30] = "Duke 556",
    [0x1CDD313E] = "Hillinger Heathen",
    [0x01B42DD9] = "Kozlov Hind",
    [0x5DD5E66D] = "Kozlov KZ-59",
    [0xB371B958] = "Vom Feuer VF-G1",
    [0xE685E32F] = "Hawk & Little Mediator",
    [0xACBF3E81] = "Hillinger M306",
    [0xCF339C0D] = "Hillinger M306 TMR",
    [0x77080F3E] = "Wortham W-14",
    [0x5694B416] = "Wortham W-22",
    [0x73C0E6BD] = "Fortune & Son Gorse 425",
    [0xF238661C] = "Fortune & Son Moreland 850",
    [0x2E40179C] = "Girardi AZ1200",
    [0xA4C51AAE] = "Girardi Super400",
    [0x218CBD7D] = "Girardi Verro",
    [0x8A47693C] = "Goodwin Comshot 12",
    [0x62315124] = "Kozlov KVGA-12",
    [0x6EE185AC] = "Mason & Keen Longshot",
    [0xDD26FA33] = "Mason & Keen Shortstraw",
    [0x3A7F4DE1] = "Shrewsbury Drifter",
    [0xF6A49C8C] = "Shrewsbury Hobo",
    [0xF6F083A9] = "Fairview FF-50",
    [0x2F824957] = "Fairview FF-SR",
    [0x13A8DC79] = "Fortune & Son Laird 350",
    [0x3DB03763] = "Shrewsbury SM-69",
    [0xC4E9D4ED] = "Shrewsbury SMS-01",
    [0xD1882243] = "AdB M350",
    [0xF2FB85F4] = "Goodwin LMG 6",
    [0x7115D13A] = "Deever Tech GLR40",
    [0x1FEF3CBD] = "Hauners H-AT",
    [0x9A605B86] = "Hillinger Boomer",
    [0x9C7767FE] = "Arras Bullhead",
    [0xCECD88AB] = "Arras Flasher",
    [0xF591E1D5] = "Coil Shocker",
    [0xA856495A] = "Aluminum Bat",
    [0x29E48687] = "Baseball Bat",
    [0x304358ED] = "Baton",
    [0xE9578D10] = "Brass Knuckles",
    [0x3BB4EDF6] = "Claw Hammer",
    [0x573FE73A] = "Claw Hammer #2",
    [0xF59F9D17] = "Claw Hammer #3",
    [0x92B24A47] = "Club Hammer",
    [0xD39BACD9] = "Crowbar",
    [0x72E7B75C] = "Mallet",
    [0x2EDAFB4B] = "Pipe",
    [0x2ADA4BA0] = "Pipe Wrench",
    [0xDC972F17] = "Pipe Wrench #2",
    [0x25DCBACC] = "Pool Cue",
    [0xFB1F3128] = "Shovel",
    [0x57DF654F] = "Shovel #2",
    [0xCD41EFD4] = "Shovel #3",
    [0x027DF103] = "Sledgehammer",
    [0x44B3E022] = "Spade",
    [0xC64CC482] = "Torque Wrench",
    [0x535741A4] = "Wrench",
    [0x6531E559] = "Wrench #2",
}
-- Pistols, revolvers, flare gun and stun gun: only a hit to the head knocks people down.
local SMALL: { [number]: boolean } = { [0x63701876] = true, [0x29EB8AE0] = true, [0x362C337E] = true, [0xB46F4EFE] = true, [0x5875B5DC] = true, [0x58A6DAA2] = true, [0x9FCAD864] = true, [0xA0F6D6A7] = true, [0x63900E61] = true, [0xB0942FB7] = true, [0x796A1F2A] = true, [0xA96D4140] = true, [0x40C2BFB8] = true, [0xCECD88AB] = true, [0xF591E1D5] = true, [0x7F0243FE] = true }
-- How heavy: 0 = like a pistol, 1 = a rifle or shotgun, more = machine guns and launchers.
local HEFT: { [number]: number } = { [0x78F78BAD] = 0.4, [0x5EA6E528] = 0.4, [0x3B209582] = 0.4, [0x42A2194A] = 0.4, [0x9B877501] = 0.4, [0xEDDA1BF8] = 0.4, [0x241C85A2] = 0.4, [0x817F229B] = 0.4, [0xD20C3144] = 1, [0x298D4E30] = 1, [0x1CDD313E] = 1, [0x01B42DD9] = 1, [0x5DD5E66D] = 1, [0xB371B958] = 1, [0xE685E32F] = 1, [0xACBF3E81] = 1, [0xCF339C0D] = 1, [0x77080F3E] = 1, [0x5694B416] = 1, [0x73C0E6BD] = 1, [0xF238661C] = 1, [0x2E40179C] = 1, [0xA4C51AAE] = 1, [0x218CBD7D] = 1, [0x8A47693C] = 1, [0x62315124] = 1, [0x6EE185AC] = 1, [0xDD26FA33] = 1, [0x3A7F4DE1] = 1, [0xF6A49C8C] = 1, [0xF6F083A9] = 1, [0x2F824957] = 1, [0x13A8DC79] = 1, [0x3DB03763] = 1, [0xC4E9D4ED] = 1, [0xD1882243] = 1.5, [0xF2FB85F4] = 1.5, [0x7115D13A] = 1.5, [0x1FEF3CBD] = 1.5, [0x9A605B86] = 1.5, [0x9C7767FE] = 0.4, [0xA856495A] = 0.4, [0x29E48687] = 0.4, [0x304358ED] = 0.4, [0xE9578D10] = 0.4, [0x3BB4EDF6] = 0.4, [0x573FE73A] = 0.4, [0xF59F9D17] = 0.4, [0x92B24A47] = 0.4, [0xD39BACD9] = 0.4, [0x72E7B75C] = 0.4, [0x2EDAFB4B] = 0.4, [0x2ADA4BA0] = 0.4, [0xDC972F17] = 0.4, [0x25DCBACC] = 0.4, [0xFB1F3128] = 0.4, [0x57DF654F] = 0.4, [0xCD41EFD4] = 0.4, [0x027DF103] = 0.4, [0x44B3E022] = 0.4, [0xC64CC482] = 0.4, [0x535741A4] = 0.4, [0x6531E559] = 0.4 }
-- Knives and real throwables: never thrown by this script.
local NOT_OURS: { [number]: boolean } = { [0x82ACE2D4] = true, [0xC24E18BF] = true, [0x517AB3F0] = true, [0x25EAE03C] = true, [0x8D6185FC] = true, [0x98E79C22] = true, [0xD5B28DE0] = true, [0x4969611C] = true, [0xEC26DA4A] = true, [0xBB98E9A9] = true, [0x1F1A340C] = true, [0x6B992EEE] = true, [0xED6E6008] = true, [0xA17B7528] = true, [0x3DEF9F33] = true, [0x8A545EC9] = true, [0x665A20B5] = true, [0xB77A8708] = true, [0x300AEA9F] = true, [0x9BFBEA47] = true, [0xC35C9BF1] = true, [0x48281305] = true }
-- The game's list of handling sounds for each gun.
local GUN_SOUNDS: { [number]: number } = { [0x63701876] = 0xB6FCF003, [0x29EB8AE0] = 0xB6FCF003, [0x362C337E] = 0x7CDE72E7, [0xB46F4EFE] = 0x7CDE72E7, [0x5875B5DC] = 0x7CDE72E7, [0x58A6DAA2] = 0x7CDE72E7, [0x9FCAD864] = 0xB6FCF003, [0xA0F6D6A7] = 0x7CDE72E7, [0x63900E61] = 0x4841E4EF, [0xB0942FB7] = 0x4841E4EF, [0x796A1F2A] = 0x4841E4EF, [0xA96D4140] = 0x4841E4EF, [0x40C2BFB8] = 0x4841E4EF, [0x78F78BAD] = 0x38BBF4FF, [0x5EA6E528] = 0x75A265B0, [0x3B209582] = 0xC8005BF1, [0x42A2194A] = 0xBC9FB69D, [0x9B877501] = 0xBA28E52B, [0xEDDA1BF8] = 0xBA28E52B, [0x241C85A2] = 0xE76E7840, [0x817F229B] = 0x1C08A89A, [0xD20C3144] = 0x951967DA, [0x298D4E30] = 0x540F4059, [0x1CDD313E] = 0x32A7C2DD, [0x01B42DD9] = 0x1AD94747, [0x5DD5E66D] = 0x1AD94747, [0xB371B958] = 0x540F4059, [0xE685E32F] = 0x540F4059, [0xACBF3E81] = 0x32A7C2DD, [0xCF339C0D] = 0x32A7C2DD, [0x77080F3E] = 0x540F4059, [0x5694B416] = 0x1AD94747, [0x73C0E6BD] = 0x736B49B2, [0xF238661C] = 0x736B49B2, [0x2E40179C] = 0xA4E5BE8A, [0xA4C51AAE] = 0x213692DA, [0x218CBD7D] = 0xA4E5BE8A, [0x8A47693C] = 0xA4E5BE8A, [0x62315124] = 0x39C67F85, [0x6EE185AC] = 0x213692DA, [0xDD26FA33] = 0x213692DA, [0x3A7F4DE1] = 0x213692DA, [0xF6A49C8C] = 0x213692DA, [0xF6F083A9] = 0x84AC95B3, [0x2F824957] = 0x4D4695AC, [0x13A8DC79] = 0xEFC0D90B, [0x3DB03763] = 0xE7969768, [0xC4E9D4ED] = 0xE7969768, [0xD1882243] = 0xFF5B3642, [0xF2FB85F4] = 0xFF5B3642, [0x7115D13A] = 0x964622DD, [0x1FEF3CBD] = 0xAEFA9C94, [0x9A605B86] = 0x40D26162, [0x9C7767FE] = 0x7D794381, [0xCECD88AB] = 0xCAFC8758, [0xA13BCF8E] = 0x540F4059, [0x5DDF8E20] = 0xAEFA9C94, [0x7F0243FE] = 0xB6FCF003 }
-- What some lists have instead of a sound they lack (revolvers have no slide, pump shotguns no magazine).
local INSTEAD: { [number]: { [number]: number } } = { [0xA4E5BE8A] = { [0x259D363D] = 0x34BBE055, [0x68BD4C54] = 0xC66583A6 }, [0xAEFA9C94] = { [0x94BCF7C7] = 0x205A97F7 }, [0x736B49B2] = { [0x259D363D] = 0x34BBE055, [0x68BD4C54] = 0xC66583A6 }, [0xCAFC8758] = { [0x94BCF7C7] = 0x340431D4, [0xB9B5C1B8] = 0xC66583A6, [0x259D363D] = 0x34BBE055, [0x68BD4C54] = 0xC66583A6 }, [0x213692DA] = { [0x259D363D] = 0x34BBE055, [0x68BD4C54] = 0xC66583A6 }, [0x964622DD] = { [0x94BCF7C7] = 0x205A97F7 }, [0x4841E4EF] = { [0x94BCF7C7] = 0x340431D4 } }
-- What the game writes next to the key when you can pick one up.
local Prompt: any = { titles = { [0x63701876] = "DUKE 1922 PISTOL", [0x29EB8AE0] = "KALINGA .50 PISTOL", [0x362C337E] = "GIRARDI ES9 PISTOL", [0xB46F4EFE] = "GIRARDI ES18 PISTOL", [0x5875B5DC] = "KLOSE K17 PISTOL", [0x58A6DAA2] = "KLOSE K17 MCD PISTOL", [0x9FCAD864] = "SCHLAMM DRX PISTOL", [0xA0F6D6A7] = "NIPPER .38 PISTOL", [0x63900E61] = "DUKE MUSTANG .357 REVOLVER", [0xB0942FB7] = "H&L .38 REVOLVER", [0x796A1F2A] = "H&L MORGAN REVOLVER", [0xA96D4140] = "SCORPIO AKULUS REVOLVER", [0x40C2BFB8] = "WCR1 COMPACT REVOLVER", [0x78F78BAD] = "PD-90 SMG", [0x5EA6E528] = "VATRA SMG", [0x3B209582] = "DEEVER TECH DSG SMG", [0x42A2194A] = "SCHLAMM DW-9 SMG", [0x9B877501] = "VF5 SMG", [0xEDDA1BF8] = "VF5C SMG", [0x241C85A2] = "W-10 SMG", [0x817F229B] = "TYPE 9 SMG", [0xD20C3144] = "FRA ASSAULT RIFLE", [0x298D4E30] = "DUKE 556 ASSAULT RIFLE", [0x1CDD313E] = "HEATHEN ASSAULT RIFLE", [0x01B42DD9] = "KOZLOV HIND ASSAULT RIFLE", [0x5DD5E66D] = "KZ-59 ASSAULT RIFLE", [0xB371B958] = "VF-G1 ASSAULT RIFLE", [0xE685E32F] = "H&L MEDIATOR RIFLE", [0xACBF3E81] = "M306 RIFLE", [0xCF339C0D] = "M306 TMR RIFLE", [0x77080F3E] = "W-14 RIFLE", [0x5694B416] = "W-22 SMALL GAME RIFLE", [0x73C0E6BD] = "GORSE 425 SHOTGUN", [0xF238661C] = "MORELAND 850 SHOTGUN", [0x2E40179C] = "GIRARDI AZ1200 SHOTGUN", [0xA4C51AAE] = "GIRARDI SUPER400 SHOTGUN", [0x218CBD7D] = "GIRARDI VERRO SHOTGUN", [0x8A47693C] = "COMSHOT 12 SHOTGUN", [0x62315124] = "KVGA-12 SHOTGUN", [0x6EE185AC] = "MK LONGSHOT SHOTGUN", [0xDD26FA33] = "MK SHORTSTRAW SHOTGUN", [0x3A7F4DE1] = "SHREWSBURY DRIFTER SHOTGUN", [0xF6A49C8C] = "SHREWSBURY HOBO SHOTGUN", [0xF6F083A9] = "FF-50 SNIPER", [0x2F824957] = "FF-SR SNIPER", [0x13A8DC79] = "LAIRD 350 SNIPER", [0x3DB03763] = "SM-69 SNIPER", [0xC4E9D4ED] = "SMS-01 SNIPER", [0xD1882243] = "M350 LMG", [0xF2FB85F4] = "LMG 6 MACHINE GUN", [0x7115D13A] = "GLR40 LAUNCHER", [0x1FEF3CBD] = "H-AT LAUNCHER", [0x9A605B86] = "BOOMER LAUNCHER", [0x9C7767FE] = "BULLHEAD SPEARGUN", [0xCECD88AB] = "FLASHER FLARE GUN", [0xF591E1D5] = "SHOCKER STUN GUN", [0xA856495A] = "BASEBALL BAT", [0x29E48687] = "BASEBALL BAT", [0x3BB4EDF6] = "HAMMER", [0x573FE73A] = "HAMMER", [0xF59F9D17] = "HAMMER", [0x92B24A47] = "HAMMER", [0x72E7B75C] = "HAMMER", [0x2ADA4BA0] = "WRENCH", [0xDC972F17] = "WRENCH", [0xC64CC482] = "WRENCH", [0x535741A4] = "WRENCH", [0x6531E559] = "WRENCH" } }
local LIST: { number } = {}
for w in NAMES do
    table.insert(LIST, w)
end

local UNARMED = 0x5595784F
local NOBODY = string.rep("\0", 16)
local SHOT = 0x362C337E -- the Girardi ES9: whose bullet marks, sounds and breaks an impact
local LUCIA, JASON = 0xD058819F, 0x072B3FF4
local LOAD_WAIT_S = 0.5 -- the first throw waits this long for the game to load the animation
-- The weapon leaves the hand by then, whatever the arm did. In game (19 Dec) the arm was still going back 0.6 s in.
local SWING_MAX_S = 1.8
local SWING_FROM_S = 0.6 -- the throw itself comes at about 1.05 s of the animation, never before this
local BLIND_MAX_S = 0.8 -- the same when the weapon in the hand can't be followed
local PEOPLE_S = 0.15 -- how often the people around a flying weapon are listed again
local PICK_PAD, PICK_M = "LB", 1.8 -- the game's own pick-up button on a controller, and from how far
local REACH_M, AIMED_REACH_M = 0.6, 1.0 -- how close to a body (head, back, legs) it must pass to hit someone; the one you aimed at
local FORGET_M = 150.0
local MAX_TRACKED = 8
local YOURS_S = 90 -- what you carry this long after the game loads (or you switch character) is yours

-- The throws of the game's own sports: upper body only, so you can move while you throw.
local STYLES = {
    { name = "Football pass", dict = "gameplay@sports@am_football@proto@shots@quick_shots@med",
        female = "gameplay@sports@am_football@proto_female@shots@quick_shots@med", clip = "shot_fwd_0" },
    { name = "Hard football pass", dict = "gameplay@sports@am_football@proto@shots@quick_shots@aggressive", clip = "shot_fwd_0" },
    { name = "Frisbee", dict = "gameplay@sports@flyingdisc@proto@shots@quick_shots@med", clip = "shot_fwd_0" },
    { name = "Basketball throw", dict = "gameplay@sports@basketball@proto@release_sweep_throw_no_prime", clip = "release_med_0" },
}

-- ---- settings ----------------------------------------------------------------------------------

-- What it sounds like when it hits something: the game's own handling sounds of that gun (GUN_SOUNDS above is the
-- game's sound list of each gun, these are the sounds in it).
local CHARGE_1, CHARGE_2, MAG_1, MAG_2 = 0x94BCF7C7, 0xB9B5C1B8, 0x259D363D, 0x68BD4C54
local TRIGGER = vise.joaat("dry_fire")
local TONES: { { name: string, parts: { number } } } = {
    { name = "Gun being charged", parts = { CHARGE_1, CHARGE_2 } },
    { name = "Charged, first click", parts = { CHARGE_1 } },
    { name = "Charged, second click", parts = { CHARGE_2 } },
    { name = "Trigger click", parts = { TRIGGER } },
    { name = "Magazine, first click", parts = { MAG_1 } },
    { name = "Magazine, second click", parts = { MAG_2 } },
    { name = "None", parts = {} },
}
-- What a surface sounds like when something hits it: the game's own list for it. The names are the game's materials.
local SURFACES: { { what: string, hit: number, foot: number?, names: string } } = {
    { what = "car", hit = 0xD6963901, foot = 0xF114CA00, names = "veh_body_carbon_fibre veh_body_fibreglass veh_body_metal veh_body_plastic veh_body_wood veh_chassis veh_engine veh_rotor_carbon_fibre veh_rotor_metal veh_wheel_hub_metal veh_wheel_hub_plastic veh_wheel_hub_wood" },
    { what = "car window", hit = 0x58F6C16E, foot = 0xD53F38E0, names = "veh_body_perspex veh_glass_bulletproof_clear veh_glass_bulletproof_opaque veh_glass_laminated_clear veh_glass_laminated_opaque veh_glass_tempered_clear veh_glass_tempered_opaque veh_interior_perspex" },
    { what = "rubber", hit = 0x3E036AE5, names = "road_rubberised struct_roofing_rubber veh_rubber veh_body_vinyl veh_body_vinyl_window veh_wheel_tyre veh_wheel_tyre_motor_bike veh_wheel_tyre_truck veh_wheel_tyre_bicycle obj_plastic_inflated obj_rubber obj_rubber_inflated obj_rubber_hard obj_rubber_hard_bouncy phys_tennis_ball phys_volleyball phys_basketball phys_football" },
    { what = "cloth", hit = 0x3F588731, names = "int_carpet_floorboard int_carpet_stone int_cloth int_curtains int_bedding int_foam int_leather int_mattress int_slatted_blinds int_upholstery carcass_bone carcass_meat_dried carcass_meat_fresh carcass_meat_rotten carcass_leather_hide carcass_pelt_fur veh_interior_carpet veh_interior_fabric veh_interior_leather veh_interior_plastic veh_interior_wood obj_fabric_cloth obj_fabric_cloth_no_ptfx obj_fabric_cloth_awning obj_fabric_cloth_cover obj_fabric_cloth_vinyl_cover obj_fabric_hemp obj_fabric_hemp_soft obj_leather_cover obj_leather_vinyl_cover obj_plastic_vinyl_cover obj_gasebo_cover obj_polythene obj_polythene_soft obj_tarpaulin obj_wicker" },
    { what = "glass", hit = 0x93A8D631, names = "struct_fibreglass_transparent glass_bulletproof_clear glass_broken glass_bulletproof_opaque glass_clear glass_covered glass_opaque glass_tempered_clear glass_tempered_opaque weapon_glass obj_perspex obj_plastic_transparent obj_tv_screen vfx_glass_electrified emissive_glass" },
    { what = "wire", hit = 0xBDF07233, names = "metal_chainlink metal_chainlink_non_see_through metal_chicken_wire phys_barbed_wire phys_electric_fence" },
    { what = "grate", hit = 0x1FEE86A0, names = "road_metal_grating metal_grating metal_grating_solid" },
    { what = "thin metal", hit = 0xC63F5EFC, names = "road_metal_corrugated_iron metal_ac_unit metal_cladding metal_corrugated_iron metal_covered metal_ducting metal_garage_door metal_coated_utilities metal_hollow_canister metal_sheet_roof metal_shipping_container metal_storage_tank obj_tin_can vfx_metal_water_tower" },
    { what = "post", hit = 0x7EB28682, names = "metal_railing metal_road_barrier metal_sign metal_sign_upole metal_sign_cpole metal_struts_small metal_struts_large" },
    { what = "pipe", hit = 0x07AEC106, names = "metal_pipe_small metal_pipe_large" },
    { what = "metal", hit = 0x0FE9A769, names = "road_metal_hollow_generic road_metal_manhole_cover road_metal_solid_generic railroad_rail metal_heavy_duty_panel metal_hollow_generic metal_manhole_cover metal_rebar metal_solid_generic metal_high_friction metal_tread_plate weapon_carbon_fibre weapon_metal obj_breachable_door_metal vfx_metal_spikes vfx_metal_electrified vfx_metal_flame vfx_metal_steam vfx_metal_pressurised_air vfx_metal_pressurised_water vfx_mtlptfx_metal_electrified vfx_mtlptfx_metal_flame vfx_mtlptfx_metal_steam vfx_mtlptfx_metal_pressurised_steam vfx_mtlptfx_metal_water vfx_mtlptfx_metal_pressurised_water vfx_mtlexp_metal_pressurised_steam vfx_mtlexp_metal_pressurised_water phys_machinery phys_electric_transformer phys_basketball_hoop_ring_plastic" },
    { what = "floorboards", hit = 0x7BA596CE, names = "terrain_woodchips_mini_golf terrain_woodchips track_woodchips stunt_woodchips railroad_sleeper wood_decking wood_decking_dilapidated wood_floorboard wood_floorboard_burnt wood_floorboard_dilapidated wood_floorboard_rotten wood_pier wood_pier_dilapidated wood_plywood_laminated int_laminate" },
    { what = "wood", hit = 0xB899A28A, names = "veg_sapling veg_sapling_pine veg_tree_trunk veg_tree_trunk_bark veg_tree_trunk_palm struct_roofing_wood wood_beam_burnt wood_beam_large wood_beam_small wood_beam_rotten wood_chipboard wood_frictionless_golf_railing wood_hollow_generic wood_lattice wood_plywood wood_solid_generic wood_solid_highfriction weapon_wood obj_breachable_door_wood vfx_wood_beer_barrel vfx_mtlptfx_wood_beer phys_veh_stop_block_wood" },
    { what = "mud", hit = 0xDD876388, names = "terrain_rock_moss terrain_clay_soft terrain_marsh terrain_mossy terrain_mud_hard terrain_mud_soft terrain_periphyton_hard terrain_sand_wet terrain_seaweed terrain_slush pom_sand_wet pom_gravel_muddy pom_mud pom_marsh deform_quicksand deform_algae deform_algae_thick deform_periphyton_soft deform_seaweed deform_tar_pit deform_sand_wet deform_mud_dry deform_mud_sticky deform_mud_wet deform_mud_grass veg_spanish_moss submerged_mud track_mud_hard track_mud_soft stunt_mud_hard stunt_mud_soft obj_manure" },
    { what = "sand", hit = 0x298C643C, names = "terrain_sand_loose terrain_sand_compact terrain_sand_shell terrain_mixed_sand_dirt terrain_mixed_sand_grass terrain_mixed_sand_gravel pom_sand_dry pom_mixed_sand_dirt pom_mixed_sand_grass pom_mixed_sand_gravel deform_sand_dry deform_sand_shell deform_sand_sticky submerged_sand path_sand_track road_sand_track road_sand_track_loose track_sand_compact track_mixed_sand_dirt track_mixed_sand_grass track_mixed_sand_gravel track_sand_loose stunt_sand_compact stunt_mixed_sand_dirt stunt_mixed_sand_grass stunt_mixed_sand_gravel stunt_sand_loose" },
    { what = "gravel", hit = 0xB6F1652D, names = "terrain_mixed_gravel_grass terrain_mixed_gravel_dirt terrain_gravel_small terrain_gravel_medium terrain_gravel_large terrain_gravel_trap terrain_mixed_scree_small_grass terrain_mixed_scree_medium_grass terrain_mixed_scree_large_grass terrain_mixed_scree_small_dirt terrain_mixed_scree_medium_dirt terrain_mixed_scree_large_dirt terrain_scree_small terrain_scree_medium terrain_scree_large pom_gravel pom_mixed_gravel_dirt pom_mixed_gravel_grass deform_rubbish deform_gravel deform_gravel_large deform_gravel_trap submerged_gravel path_gravel road_gravel road_gravel_loose track_gravel_large track_gravel_medium track_gravel_small track_mixed_gravel_dirt track_mixed_gravel_grass stunt_gravel_large stunt_gravel_medium stunt_gravel_small stunt_mixed_gravel_dirt stunt_mixed_gravel_grass railroad_gravel obj_ash obj_coal obj_trash obj_waste_pile" },
    { what = "grass", hit = 0xF9650659, names = "terrain_mixed_dirt_grass terrain_grass_golf terrain_grass_golf_fairway terrain_grass_golf_green terrain_grass_mini_golf terrain_grass_mini_golf_red terrain_grass_mini_golf_black terrain_grass_mini_golf_white terrain_grass_short terrain_grass_long terrain_grass_lush terrain_grass_dead deform_bagasse veg_crop_husk veg_hay track_grass_dead track_grass_long track_grass_lush track_grass_short track_mixed_dirt_grass stunt_grass_dead stunt_grass_long stunt_grass_lush stunt_grass_short stunt_mixed_dirt_grass" },
    { what = "bushes", hit = 0x28B188CF, names = "terrain_twigs veg_bushes_dead veg_bushes_dense veg_bushes_flowers veg_bushes_sparse veg_cactus veg_cactus_sparse veg_flower_bed veg_fruit veg_hedge veg_leaves_caladium veg_leaves_palm veg_leaves_tropical veg_leaves_tropical_poison veg_leaves_tropical_red veg_twigs" },
    { what = "leaves", hit = 0x0EB4B424, names = "terrain_leaves terrain_leaves_dead terrain_mulch terrain_mulch_brown terrain_mulch_orange terrain_pine_needles pom_mulch deform_plastic_mulch veg_leaves veg_leaves_poison veg_leaves_dead veg_pine_needles track_leaves track_leaves_dead track_pine_needles stunt_leafy stunt_leaves_dead stunt_pine_needles" },
    { what = "dirt", hit = 0xCB7C2C81, names = "terrain_clay_hard terrain_dirt_burnt terrain_dirt_loose terrain_dirt_compact terrain_snow_loose terrain_snow_compact terrain_soil pom_snow_compact pom_dirt_track pom_soil deform_clay deform_dirt_compact deform_dirt_loose deform_snow path_dirt_track road_dirt_track road_dirt_track_loose track_dirt_compact track_dirt_logging track_dirt_loose track_soil stunt_dirt_compact stunt_dirt_loose stunt_soil obj_food_penetrable obj_food" },
    { what = "cardboard", hit = 0x5BB800C7, names = "obj_cardboard obj_cardboard_soft obj_cardboard_box_bottles obj_cardboard_box_full obj_paper_penetrable obj_paper" },
    { what = "china", hit = 0x846CC9C4, names = "obj_ceramic obj_porcelain obj_terracotta" },
    { what = "plastic", hit = 0x2F2FDE88, names = "struct_fibreglass struct_fibreglass_rough struct_plastic_sheet struct_plastic_sheet_corrugated int_linoleum int_plastic weapon_plastic obj_breachable_door_fibreglass obj_plastic_penetrable obj_plastic obj_plastic_high_friction obj_plastic_speedbump obj_plastic_hollow obj_plastic_small obj_plastic_ramp_boat obj_polystyrene emissive_plastic phys_caster phys_golf_ball phys_mini_golf_ball phys_basketball_hoop_backboard phys_basketball_hoop_backboard_plastic phys_pool_ball" },
    { what = "stone", hit = 0x9C425436, names = "default terrain_rock_hard terrain_rock_brittle terrain_coral terrain_concrete_mini_golf terrain_concrete_mini_golf_out_of_bounds terrain_ice terrain_limestone veg_coral submerged_rock path_brick path_concrete path_tarmac path_paving_stone road_brick road_cobblestone road_concrete road_concrete_grooved road_concrete_marking road_concrete_seam road_concrete_new road_concrete_old road_concrete_rumble_strip road_concrete_slabs road_concrete_stormdrain road_damage road_expansion_joint road_oil road_pothole road_reflector road_tarmac road_tarmac_new road_tarmac_old road_tarmac_marking road_tarmac_rumble_strip road_tarmac_rumble_strip_note_c road_tarmac_rumble_strip_note_csharp road_tarmac_rumble_strip_note_dsharp road_tarmac_rumble_strip_note_e road_tarmac_rumble_strip_note_f road_tarmac_rumble_strip_note_gsharp road_tarmac_seam track_rock_brittle stunt_rock_brittle struct_breeze_block struct_brick struct_ceramic struct_concrete struct_concrete_mini_golf struct_concrete_rough concrete_frictionless_golf_railing struct_marble struct_plaster_board struct_roofing_felt struct_roofing_tile struct_roofing_slate struct_sandstone struct_stone struct_stucco glass_floor_uplight int_tile_ceramic int_tile_ceiling obj_concrete_speedbump obj_stone obj_stone_boulder phys_blocker phys_dynamic_cover_bound phys_veh_stop_block_concrete phys_cover_no_mass" },
}
local SURFACE_OF: { [number]: any } = {}
for _, f in SURFACES do
    for name in string.gmatch(f.names, "%S+") do
        SURFACE_OF[vise.joaat(name)] = f
    end
end
local CAR, STONE = SURFACES[1], SURFACES[#SURFACES]
local KNOCK = vise.joaat("default_impact") -- in the list of things hitting a surface; the rest in that of a foot or body
local CAR_SOUNDS: { { name: string, knock: boolean, foot: string? } } = {
    { name = "Kick and knock", knock = true, foot = "foot" },
    { name = "Kick", knock = false, foot = "foot" },
    { name = "Knock", knock = true },
    { name = "Thump", knock = false, foot = "body" },
    { name = "None", knock = false },
}
local WAIT_S = 0.4 -- a list that isn't loaded yet gets this long
local PART_S = 0.13 -- from the first click to the second
local SOUND_S = 2.0 -- over by then
local LIST_S = 15.0 -- a list stays open this long after its last use

-- What a small weapon (pistol, revolver, flare gun, stun gun) does when it hits the body.
local STUMBLE, FLINCH, FALL = 1, 2, 3
local SMALL_HITS = { "they stumble", "they flinch", "they fall over", "only hurts" }
local PAD_BUTTONS = { "off", "A", "B", "X", "Y", "RB", "LS", "RS", "DPAD_UP", "DPAD_DOWN", "DPAD_LEFT", "DPAD_RIGHT" }
-- Keys you can choose. Not the mouse buttons for aiming and shooting, Esc, or the keys that open the VISE menu.
local KEYS = string.split("A B C D E F G H I J K L M N O P Q R S T U V W X Y Z 0 1 2 3 4 5 6 7 8 9 F1 F2 F3 F5 F6 F7 F8 F9 F10 F11 F12 "
    .. "SPACE SHIFT CTRL ALT TAB CAPSLOCK BACKSPACE ENTER UP DOWN LEFT RIGHT HOME END PAGEUP PAGEDOWN DELETE MMB MOUSE4 MOUSE5 "
    .. "NUMPAD0 NUMPAD1 NUMPAD2 NUMPAD3 NUMPAD4 NUMPAD5 NUMPAD6 NUMPAD7 NUMPAD8 NUMPAD9", " ")

local function names_in(list: { { name: string } }): { string }
    local out = {}
    for _, e in list do
        table.insert(out, e.name)
    end
    return out
end

-- Every setting, in the order of the menu: its name in the saved file, what it is until you change it, its limits
-- and its label. Change them in the menu (window "Weapon Throw"); they are saved in scripts/.data/weapon_throw.json,
-- and only what differs from the list below.
type Setting = {
    key: string, start: any, label: string, more: boolean?, -- more: behind "More settings"
    lo: number?, hi: number?, whole: boolean?, choices: { string }?, pick: boolean?, pad: boolean?, -- pick: a key, pad: a controller button
    title: string?, -- a heading above it
}
local SETTINGS: { Setting } = {
    { key = "enabled", start = true, label = "On" },
    { key = "throw_key", start = "T", pick = true, label = "Throw key", title = "Keys" },
    { key = "throw_pad", start = 1, choices = PAD_BUTTONS, pad = true, label = "Throw button, controller" },
    { key = "pick_key", start = "TAB", pick = true, label = "The game's pick-up key" },
    { key = "cooldown", start = 15, lo = 1, hi = 300, whole = true, label = "Your weapon comes back (s)", title = "Your weapons" },
    { key = "fetch", start = false, label = "Back sooner if you walk up to it" },
    { key = "equip", start = true, label = "Picked up: into your hand" },
    { key = "pick_anim", start = true, label = "Pick-up animation" },
    { key = "icon", start = true, label = "Show gun names on the floor" },
    { key = "far_icon", start = false, label = "From afar too, with an arrow" },
    { key = "blocked", start = true, label = "Icon when a gun isn't back yet" },
    { key = "damage", start = 40, lo = 0, hi = 300, whole = true, label = "Damage, body", title = "People" }, -- health points: people have 100 to 150
    { key = "damage_head", start = 100, lo = 0, hi = 300, whole = true, label = "Damage, head" },
    { key = "big_damage", start = 1.5, lo = 1, hi = 4, label = "Rifle: damage x pistol" }, -- see HEFT
    { key = "big_force", start = 1.8, lo = 1, hi = 4, label = "Rifle: force x pistol" },
    { key = "small", start = STUMBLE, choices = SMALL_HITS, label = "Small weapon, body" },
    { key = "nap_small", start = 35, lo = 0, hi = 100, whole = true, label = "Pistol, head: out for a while (%)" }, -- the rest only falls
    { key = "ko_small", start = 35, lo = 0, hi = 100, whole = true, label = "Pistol, head: out for good (%)" },
    { key = "kill_small", start = 3, lo = 0, hi = 100, whole = true, label = "Pistol, head: dies (%)" },
    { key = "ko_big", start = 100, lo = 0, hi = 100, whole = true, label = "Bigger, head: out for good (%)" }, -- the rest for a while
    { key = "kill_big", start = 25, lo = 0, hi = 100, whole = true, label = "Bigger, head: dies (%)" },
    { key = "fatal", start = 2, lo = 0, hi = 100, whole = true, label = "Bigger, body: fatal blow (%)" }, -- pistols: a quarter of it
    { key = "nap", start = 12, lo = 3, hi = 60, whole = true, label = "Out for a while: about (s)", more = true },
    { key = "down", start = 3, lo = 0, hi = 10, label = "Stay on the ground (s), 0 = never" },
    { key = "respond", start = true, label = "Run off or fight back" },
    { key = "fight", start = 25, lo = 0, hi = 100, whole = true, label = "Fight back (%)" },
    { key = "no_slow", start = true, label = "No slow motion from other mods" },
    { key = "tone", start = 1, choices = names_in(TONES), label = "Impact sound", title = "Sound" },
    { key = "head_loud", start = 2, lo = 0, hi = 3, whole = true, label = "Head hit close by: louder" },
    { key = "car", start = 1, choices = names_in(CAR_SOUNDS), label = "Car hit by it" },
    { key = "surface", start = true, label = "Walls, floor, glass hit by it" },

    { key = "speed", start = 32, lo = 15, hi = 60, label = "Throw speed (m/s)", more = true, title = "Flight" },
    { key = "straight", start = 12, lo = 0, hi = 60, label = "Flies straight for (m)", more = true }, -- all the way to someone you aim at, if near enough
    { key = "drop", start = 1.5, lo = 0.5, hi = 4, label = "Drop after that, 1 = real", more = true },
    { key = "tire", start = 1, lo = 0, hi = 3, label = "Bigger ones slow down sooner, 0 = not", more = true },
    { key = "bounce", start = 0.3, lo = 0, hi = 1, label = "Bounce", more = true },
    { key = "spin", start = 9, lo = 0, hi = 40, label = "Spin", more = true },
    { key = "reach", start = 1, lo = 0.5, hi = 2, label = "Aim help, 1 = normal", more = true }, -- how close it must pass to hit someone
    { key = "impacts", start = true, label = "Breaks glass, pushes loose things" },
    { key = "dent", start = 1, lo = 0, hi = 4, label = "Dents in cars" },
    { key = "head", start = 2, lo = 0, hi = 6, label = "Push, head hit (m/s)", more = true, title = "Force" }, -- chest and hips a bit slower
    { key = "push", start = 1, lo = 0, hi = 10, label = "Push, body hit (m/s)", more = true },
    { key = "jolt", start = 1.2, lo = 0, hi = 6, label = "Push, someone on the ground (m/s)", more = true },
    { key = "stumble", start = 1.6, lo = 0, hi = 3, label = "Push, stumble (m/s)", more = true },
    { key = "anim", start = true, label = "Throw animation", more = true, title = "Animation" },
    { key = "style", start = 1, choices = names_in(STYLES), label = "Style", more = true },
    { key = "pick_rate", start = 1.5, lo = 0.5, hi = 3, label = "Pick-up speed", more = true },
    { key = "anim_rate", start = 1.8, lo = 0.5, hi = 2.5, label = "Animation speed", more = true },
    { key = "let_go", start = 0, lo = 0, hi = 1.8, label = "Let go after (s), 0 = auto", more = true },
    { key = "icon_m", start = 45, lo = 5, hi = 100, whole = true, label = "Name visible from (m)", more = true, title = "Other" },
    { key = "messages", start = true, label = "Messages on screen", more = true },
}

-- What was saved, if it still makes sense; else what the list says.
local function sane(s: Setting, v: any): any
    if type(v) ~= type(s.start) then
        return s.start
    elseif s.pick then
        return if table.find(KEYS, v) then v else s.start
    elseif type(v) == "number" then
        local lo, hi = s.lo or 1, s.hi or #(s.choices or {})
        if v ~= v then
            return s.start
        end
        v = math.clamp(v, lo, hi)
        return if s.whole or s.choices then math.floor(v + 0.5) else v
    end
    return v
end

local cfg: any, saved: any = {}, {}
for _, s in SETTINGS do
    saved[s.key] = vise.storage.get(s.key)
    cfg[s.key] = sane(s, saved[s.key])
end
local cfg_changed: number? = nil -- when: saved a moment later, so a slider doesn't write the file in every frame
local marks_changed = false
local catching: { key: string?, pad: boolean?, till: number, held: { [string]: boolean }? }? = nil -- the menu waits for a key

-- Marked by hand in the menu: ["0x1234ABCD"] = true (yours, comes back) / false. Not listed = the script decides.
local marks: { [string]: boolean } = {}
do
    local v = vise.storage.get("permanent")
    if type(v) == "table" then
        for k, on in v do
            if type(k) == "string" and type(on) == "boolean" then
                marks[k] = on
            end
        end
    end
end

-- ---- state (kept when this file is saved while the game runs) ------------------------------------

type Thrown = {
    h: string, -- the weapon on the ground (entity handle)
    ped: string, -- whoever threw it
    weapon: number,
    at: number,
    landed: boolean,
    launched: number?, -- when it was sent on its way
    pushes: number,
    hit: boolean,
    vx: number,
    vy: number,
    vz: number,
    sp: number,
    dx: number, -- the way it flies, straight, until something stops it
    dy: number,
    dz: number,
    straight: boolean,
    gone: number,
    reach: number,
    tire: number, -- how much sooner it slows down, 0 = a pistol
    kept: boolean, -- still in your inventory: only its object was thrown
    id: string?, -- its entry in your inventory
    touches: number, -- how often it was heard on the floor
    hung: number?, -- for how many frames it should have been falling and wasn't
    heavy: boolean?, -- made heavy for a car it hits
    calm: number?, -- since when it lies down instead of hopping on
    vzp: number, -- how fast it was falling a frame ago
    impacts: number,
    impact_at: number?,
    was: number?, -- how fast it was when it hit someone
    ix: number?, -- where it last hit something, and which way that faces
    iy: number,
    iz: number,
    nx: number,
    ny: number,
    nz: number,
    x: number,
    y: number,
    z: number,
    tx: number,
    ty: number,
    tz: number,
    speed: number,
    rest: number,
    target: string?, -- whoever you aimed at
    meet: { who: string, at: number, lies: boolean? }?, -- about to hit them
    lx: number?, -- where it touches someone lying down
    ly: number?,
    lz: number?,
    people: { string }?,
    passing: { [string]: boolean }, -- whoever it can't bump into any more
    riders: { string }?, -- in or on a vehicle it flies towards
    smashed: string?, -- the car whose window it just broke
    through: { car: string, who: string, bone: number, at: number, sp: number, last: number? }?, -- inside that car, on its way to them
    no_car: string?, -- it doesn't touch that car any more
    slow: number?, -- for how many frames it has been too slow, and since when
    slow_at: number?,
    floor: number?, -- how high the ground under it is, from where it began to fall
    floor_at: { number }?,
    people_at: number?,
    closest: number?, -- how near it came to anyone, for the log
    top: number?,
    palm: {number}?, -- standing throw, retained for a delayed detach
    arc: number?, -- how fast it falls on the straight part (m/s each second)
    v0: number?, -- the speed it left the hand at
}
type Owed = { weapon: number, who: string, at: number?, ready: number, h: string?, tries: number, kept: boolean?, put_at: number?, clear: boolean?, wanted: boolean?, again: boolean?, blocked: string?, no_block: boolean?,
    id: string?, phase: string?, phase_at: number?, picked: boolean?, twin: boolean?, hidden: { [number]: boolean }? }
type Aside = { weapon: number, id: string, who: string, loads: number }
type Away = { weapon: number, who: string? }
type Windup = {
    owner: string, firearm: boolean, layered: boolean?, grip: boolean?, checkedGrip: boolean?,
    toss: number?, -- time to reach extension on a coordinated sliding throw
    let_go: boolean?, -- Slide's whip has got to the point of letting go
    led: boolean?, -- Slide guides the arm on this toss and says when to let go
    overhand: boolean?, cast: any, opts: any?, -- opts: how its clip was started
    off: number?, -- how far you were from facing the target
    weapon: number, at: number, playing: boolean, dict: string, clip: string,
    seen: boolean?, plain: boolean?, -- its move was seen running; it isn't in the second place
    down: boolean?, -- your hips are near the ground
    dx: number, dy: number, f: number?, low: number, vmax: number, path: { string }, hx: number?, hy: number, hz: number,
}
type Check = { who: string, at: number, before: number, damage: number }
type Part = { bone: number, goal: number, gain: number, x: number?, y: number, at: number, top: number, was: number, add: number, idle: number } -- pushed until it moves at this speed
type Fall = {
    who: string, at: number, fastest: number, hp: number, limp: boolean, watch: boolean, pushed: number, told: boolean, rider: boolean, again: boolean,
    dx: number, dy: number, -- the way the weapon flew
    push: number, -- m/s, the whole body at once
    parts: { Part }, goal: number, push_s: number, -- or some parts of it, for this long
    stiff: boolean, try_at: number, -- still on their legs: limp a moment later
    hips: number?, -- how far along the way their hips were
    fate: string, -- "up": they get up again; "nap": later; "out": knocked out for good; "dead"
    limp_at: number?, -- when their body really let go: up to half a second after the hit (seen 19 Dec)
    lie: number, -- how long they stay down
    nap: boolean, wakes: number, stumbles: boolean,
    held: number?, -- how hard the hips were held back in this frame
    whole: boolean?, -- the parts didn't move, so all of them was pushed at once
    x: number, y: number, hz: number?, -- where they stood, and how high the head was
}

local function to_hex(id: string): string
    return (string.gsub(id, ".", function(c)
        return string.format("%02X", string.byte(c))
    end))
end
local function from_hex(t: any): string?
    if type(t) ~= "string" or #t ~= 32 or string.find(t, "%X") then
        return nil
    end
    return (string.gsub(t, "..", function(c)
        return string.char(tonumber(c, 16) :: number)
    end))
end

local state = vise.hot.take()
if type(state) ~= "table" or state.version ~= 4 then
    state = { version = 4, thrown = {}, owed = {}, away = {}, mine = {}, last = 0, ped = "", who = "", since = 0, index = 0 }
    -- Your weapons still away when the game was closed come back after one cooldown.
    local v = vise.storage.get("owed")
    if type(v) == "table" then
        for _, o in v do
            if type(o) == "table" and type(o.weapon) == "number" and type(o.who) == "string" then
                table.insert(state.owed, { weapon = o.weapon, who = o.who, ready = vise.time.clock() + cfg.cooldown, tries = 0 })
            end
        end
    end
    v = vise.storage.get("away")
    if type(v) == "table" then
        for _, a in v do
            if type(a) == "table" and type(a.weapon) == "number" then
                table.insert(state.away, { weapon = a.weapon, who = if type(a.who) == "string" then a.who else nil })
            end
        end
    end
end
if type(state.aside) ~= "table" then
    state.aside = {}
    local v = vise.storage.get("aside")
    if type(v) == "table" then
        for _, a in v do
            local id = if type(a) == "table" then from_hex(a.id) else nil
            if id and type(a.weapon) == "number" and type(a.who) == "string" then
                table.insert(state.aside, { weapon = a.weapon, id = id, who = a.who, loads = tonumber(a.loads) or 0, kind = tonumber(a.kind) })
            end
        end
    end
end
vise.hot.keep(function()
    return state
end)

local windup: Windup? = nil
local kit: { at: number, thrown: number, had: { number } }? = nil -- what you carried just before a throw
local checks: { Check } = {}
local falls: { Fall } = {}
type Answer = { who: string, at: number, up: number?, told: number?, dazed: boolean? } -- hit: do they do something about it?
local answers: { Answer } = {}
local giving: { weapon: number, at: number }? = nil
local want_back: number? = nil -- a "Bring back" button, done on the next tick
local picked_at = -9.0 -- when you last pressed the key that picks things up
local mark_changed = false -- the menu's "mine" box: the last thrown weapon follows it on the next tick
local away_at = 0.0
-- Where your thrown weapons lie on the screen (0 to 1), made in every tick and drawn over the game.
type Icon = { x: number, y: number, size: number, alpha: number, name: string }
local icons: { Icon }, icons_at = {}, 0
local message, message_until = "", 0.0
local returned: { weapon: number, at: number, empty: number?, draw: boolean?, from: number?, drew: number?, tries: number?,
    up_at: number?, in_at: number?, put: number?, fast: boolean? }? = nil -- fast: it was in the hand already
local at_weapon = false -- you stand at a weapon of yours: there Tab picks it up and does nothing else
type Watch = { weapon: number, at: number, till: number, extra: { [string]: number }, told: boolean, back: boolean }
local watches: { Watch } = {} -- weapons just thrown or returned: never more than one of each on you
local watched_at = 0.0
local playing: { { id: number, at: number, heard: boolean, what: string } } = {} -- sounds that were started
local clicks: { { at: number, h: string, item: number, list: number, x: number, y: number, z: number } } = {} -- to be heard in a moment
local open_lists: { [number]: { id: number, used: number } } = {} -- the game's sound lists in use
local preview: string? = nil

-- ---- helpers -----------------------------------------------------------------------------------

local LOG_DETAILS = false -- true: every throw, hit and sound is written to vise.log, with numbers. For finding faults

local function note(text: string)
    if LOG_DETAILS then
        vise.log("weapon_throw: " .. text)
    end
end

local logged: { [string]: boolean } = {}
local function log_once(text: string)
    if not logged[text] then
        logged[text] = true
        vise.log("weapon_throw: " .. text) -- something doesn't work: always told, once
    end
end

-- A native that fails is logged once and answers nil.
local function call(name: string, sig: string, ...: any): (any, any, any)
    local ok, a, b, c = pcall(vise.native.call, name, sig, ...)
    if not ok then
        log_once(name .. " failed: " .. tostring(a))
        return nil, nil, nil
    end
    return a, b, c
end

-- vise.anim answers from its own service: what it can't do is logged once, and the throw goes on without it.
local function anim(what: string, ...: any): any
    local ok, r = pcall(vise.anim[what], ...)
    if not ok then
        log_once("animation " .. what .. " failed: " .. tostring(r))
        return nil
    end
    return r
end

-- Seconds, slowed down along with the game: the throw's move and the flight get slower in slow motion, so this has to.
local Time: any = { lag = 0, at = nil, real = 1, game = 1 }
local function now(): number
    return vise.time.clock() - Time.lag
end

local function say(text: string, seconds: number?)
    if not cfg.messages then
        return
    end
    message, message_until = text, now() + (seconds or 2.5)
end

-- You picked a weapon that isn't back yet: its picture, crossed out, for a moment.
local NotYet: any = { size = 64 }
do
    local BLOCKED_S, FADE_S = 1.4, 0.35
    local from, till, kind = -9.0, -9.0, "pistol"

    function NotYet.show(weapon: number)
        if now() > till then
            from = now()
        end
        till = now() + BLOCKED_S
        kind = if SMALL[weapon] then "pistol" elseif GUN_SOUNDS[weapon] or not NAMES[weapon] then "long" else "tool"
    end

    -- How visible it is right now, 0 to 1.
    function NotYet.alpha(): number
        if not cfg.blocked or now() >= till then
            return 0
        end
        return math.clamp(math.min((now() - from) / 0.12, (till - now()) / FADE_S), 0, 1)
    end

    function NotYet.picture(name: string?): string
        return "weapon_throw/blocked_" .. (name or kind) .. ".png"
    end
end

-- Something you have to know: as one of the game's own notices, since what VISE draws doesn't show everywhere.
local function tell(text: string)
    say(text, 5.0)
    local ui = vise.gameui
    if cfg.messages and ui and ui.notice then
        pcall(ui.notice, "tip", "Weapon Throw", text, nil, 5)
    end
end

local function key_of(weapon: number): string
    return string.format("0x%08X", weapon)
end

local function name_of(weapon: number): string
    return NAMES[weapon] or ("Weapon " .. key_of(weapon))
end

local function valid(h: any): boolean
    return type(h) == "string" and #h == 16 and vise.native.handle_valid(h) == true
end

local function exists(h: any): boolean
    return valid(h) and call("ENTITY::DOES_ENTITY_EXIST", "h->b", h) == true
end

local function coords(h: string): (number?, number, number)
    local x, y, z = call("ENTITY::GET_ENTITY_COORDS", "h,b->v3", h, false)
    if type(x) ~= "number" or (x == 0 and y == 0 and z == 0) then
        return nil, 0, 0
    end
    return x, y, z
end

local function dist(ax: number, ay: number, az: number, bx: number, by: number, bz: number): number
    return math.sqrt((ax - bx) ^ 2 + (ay - by) ^ 2 + (az - bz) ^ 2)
end

local function set_velocity(h: string, x: number, y: number, z: number)
    call("ENTITY::SET_ENTITY_VELOCITY", "h,v3->", h, x, y, z)
end

local function in_vehicle(h: string): boolean
    return call("PED::IS_PED_IN_ANY_VEHICLE", "h,b,b,b->b", h, false, false, false) == true
end

local function dead(h: string): boolean
    return call("PED::IS_PED_DEAD_OR_DYING", "h,b->b", h, true) == true or call("ENTITY::IS_ENTITY_DEAD", "h->b", h) == true
end

local function health(h: string): number
    return call("ENTITY::GET_ENTITY_HEALTH", "h->i32", h) or 0
end

local function set_health(h: string, v: number, by: string)
    call("ENTITY::SET_ENTITY_HEALTH", "h,i32,h,b,b->", h, math.floor(v), by, false, false)
end

local function held_weapon(ped: string): number
    local out = buffer.create(16)
    if call("WEAPON::GET_CURRENT_PED_WEAPON", "h,buf,i32,b->b", ped, out, 0, false) ~= nil then
        local w = buffer.readu32(out, 0)
        if w ~= 0 then
            return w
        end
    end
    return call("WEAPON::GET_SELECTED_PED_WEAPON", "h->u32", ped) or 0
end

local function on_body(ped: string, weapon: number): boolean
    return call("WEAPON::IS_PED_CARRYING_WEAPON", "h,u32->b", ped, weapon) == true
end

local function put_away(ped: string)
    call("WEAPON::SET_CURRENT_PED_WEAPON", "h,u32,b,i32,b,b,i32->", ped, UNARMED, true, 0, false, false, 0)
end

-- The game's own way: the arm goes for it and brings it out.
local function draw(ped: string, weapon: number, at_once: boolean)
    call("WEAPON::SET_CURRENT_PED_WEAPON", "h,u32,b,i32,b,b,i32->", ped, weapon, at_once, 0, false, false, 0)
end

-- What you picked in the wheel. It changes before the arm moves; held_weapon() changes when the weapon is out.
local function picked_weapon(ped: string): number
    return call("WEAPON::GET_SELECTED_PED_WEAPON", "h->u32", ped) or 0
end

local function remove_object(h: any)
    if exists(h) then
        call("ENTITY::DELETE_ENTITY", "buf->", buffer.fromstring(h))
    end
end

local Dent: any = { list = {}, blocks = {} } -- dents in cars; blocks: the hidden ones that make them, no look may see those

-- The first thing on a line: where, which way it faces, what it is, its material. Options 7 looks through glass, 4 doesn't.
local no_material = false
local function probe(ax: number, ay: number, az: number, bx: number, by: number, bz: number, ignore: string, options: number): (number?, number, number, number, number, number, string, number)
    local test = call("SHAPETEST::START_EXPENSIVE_SYNCHRONOUS_SHAPE_TEST_LOS_PROBE", "v3,v3,i32,h,i32->i32", ax, ay, az, bx, by, bz, -1, ignore, options)
    if type(test) == "number" and test > 0 then
        local hit, pos, normal, ent = buffer.create(16), buffer.create(16), buffer.create(16), buffer.create(16)
        local material, status = buffer.create(16), nil
        if not no_material then
            status = call("SHAPETEST::GET_SHAPE_TEST_RESULT_INCLUDING_MATERIAL", "i32,buf,buf,buf,buf,buf->u32", test, hit, pos, normal, material, ent)
            no_material = type(status) ~= "number"
        end
        if no_material then
            status = call("SHAPETEST::GET_SHAPE_TEST_RESULT", "i32,buf,buf,buf,buf,b->u32", test, hit, pos, normal, ent, false)
        end
        if status == 2 and buffer.readu8(hit, 0) ~= 0 then
            local what = buffer.readstring(ent, 0, 16)
            if Dent.blocks[what] then -- on from a bit further
                local dx, dy, dz = bx - ax, by - ay, bz - az
                local all = math.max(math.sqrt(dx * dx + dy * dy + dz * dz), 0.001)
                local k = (math.sqrt((buffer.readf32(pos, 0) - ax) ^ 2 + (buffer.readf32(pos, 4) - ay) ^ 2 + (buffer.readf32(pos, 8) - az) ^ 2) + 0.03) / all
                if k >= 1 then
                    return nil, 0, 0, 0, 0, 0, NOBODY, 0
                end
                return probe(ax + dx * k, ay + dy * k, az + dz * k, bx, by, bz, ignore, options)
            end
            return buffer.readf32(pos, 0), buffer.readf32(pos, 4), buffer.readf32(pos, 8), buffer.readf32(normal, 0), buffer.readf32(normal, 4),
                buffer.readf32(normal, 8), what, buffer.readu32(material, 0)
        end
    end
    return nil, 0, 0, 0, 0, 0, NOBODY, 0
end

-- Only where there is room: nothing you carry is ever swapped out or dropped for it.
local function give(ped: string, weapon: number)
    call("VISE::_GIVE_ITEM_TO_PED", "h,u32,i32,i32->i32", ped, weapon, 1, 0)
end

-- Where the camera looks: radians on this build, degrees on others.
local function camera_angles(): (number?, number)
    local rx, _, rz = call("CAMERA::GET_GAMEPLAY_CAM_ROT", "i32->v3", 2)
    if type(rx) ~= "number" then
        return nil, 0
    end
    if math.abs(rx) > 1.6 or math.abs(rz) > 6.4 then
        rx, rz = math.rad(rx), math.rad(rz)
    end
    return rx, rz
end

-- Someone a weapon can hit: a living ped that isn't you, on foot.
local function can_hit(ped: string, h: any): boolean
    return h ~= ped and exists(h) and call("ENTITY::IS_ENTITY_A_PED", "h->b", h) == true and not dead(h)
end

-- A list the game made: how many at +0x08, how big one is at +0x10, then 16-byte handles from +0x28.
-- Every handle is checked before it is used.
local function handles_at(at: number?): { string }
    local out = {}
    if not at or at < 65536 or not vise.memory then
        return out
    end
    local head = vise.memory.read(at, 0x28)
    if not head or buffer.readu32(head, 0x10) ~= 16 then
        return out
    end
    local count = buffer.readu32(head, 8)
    if count == 0 or count > 4096 then
        return out
    end
    count = math.min(count, 200)
    local list = vise.memory.read(at + 0x28, count * 16)
    if list then
        for i = 0, count - 1 do
            table.insert(out, buffer.readstring(list, i * 16, 16))
        end
    end
    return out
end

local function listed_peds(ped: string): { string }
    local ref = buffer.create(64)
    call("PED::GET_PED_NEARBY_PEDS", "h,buf,i32->", ped, ref, -1)
    return handles_at(buffer.readu32(ref, 0) + buffer.readu32(ref, 4) * 4294967296)
end

-- ---- whose weapon is it --------------------------------------------------------------------------
-- Dropping a weapon takes it out of the game's inventory, so the game can't say afterwards that it was yours.
-- The script looks before: what you carry when the game has just loaded is yours, what you pick up later isn't.

local function look_at_yours(ped: string)
    if ped ~= state.ped then -- loaded, respawned or switched character
        state.ped, state.who, state.since, state.index = ped, tostring(call("ENTITY::GET_ENTITY_MODEL", "h->u64", ped)), now(), 0
    end
    if now() - state.since > YOURS_S then
        return
    end
    local mine = state.mine[state.who]
    if not mine then
        mine = {}
        state.mine[state.who] = mine
    end
    for _ = 1, 4 do -- a few a frame
        state.index = state.index % #LIST + 1
        local w = LIST[state.index]
        if not mine[key_of(w)] and on_body(ped, w) then
            mine[key_of(w)] = true
            note("yours: " .. name_of(w))
        end
    end
end

local function is_yours(weapon: number): boolean
    local mark = marks[key_of(weapon)]
    if mark ~= nil then
        return mark
    end
    local mine = state.mine[state.who]
    return now() - state.since <= YOURS_S or (mine ~= nil and mine[key_of(weapon)] == true)
end

local function save_lists()
    local owed, away = {}, {}
    for _, o in state.owed do
        if not o.kept then -- those never left your inventory
            table.insert(owed, { weapon = o.weapon, who = o.who })
        end
    end
    for _, a in state.away do
        table.insert(away, { weapon = a.weapon, who = a.who })
    end
    vise.storage.set("owed", owed)
    vise.storage.set("away", away)
end

local function owed_for(weapon: number): Owed?
    for _, o in state.owed do
        if o.weapon == weapon and o.who == state.who then
            return o
        end
    end
    return nil
end

-- The game's own list of weapons someone may not use (0x144AA4200). Its wheel looks there, and it is not part of the
-- inventory: nothing about the weapon changes, and nothing of it gets into a save.
local function block(ped: string, o: Owed, on: boolean)
    if on and not o.blocked and not o.no_block then
        o.blocked = ped
        call("WEAPON::_SET_ALLOW_WEAPON_FOR_PED", "h,u32,b->", ped, o.weapon, false)
    elseif not on and o.blocked then
        if exists(o.blocked) then
            call("WEAPON::_SET_ALLOW_WEAPON_FOR_PED", "h,u32,b->", o.blocked, o.weapon, true)
        end
        o.blocked = nil
    end
end

-- ---- setting a weapon aside ----------------------------------------------------------------------
-- Every weapon you have is an entry in the game's inventory with its own id, its parts and a "carried" mark. The wheel,
-- your body and IS_PED_CARRYING_WEAPON only look at marked ones (0x141AEEA70). Without the mark it is still yours, with
-- everything fitted to it, but you don't have it with you. _TOGGLE_PED_WEAPON_BY_GUID (0x144A998D0) turns the mark over;
-- putting it back on fails as long as there is no room.

-- Where the game keeps guns on you: the hands, the belt and the back.
local POINTS: { { at: number, name: string } } = {
    { at = 0, name = "hand" }, { at = 1, name = "other hand" }, { at = 2, name = "belt right" }, { at = 3, name = "belt left" },
    { at = 9, name = "back" }, { at = 10, name = "back, second" },
}
local NO_ID = string.rep("\0", 16)

local function weapon_of(ped: string, id: string): number
    return (call("WEAPON::_GET_WEAPONTYPE_OF_PED_WEAPON_GUID", "h,buf->i32", ped, buffer.fromstring(id)) or 0) % 4294967296
end

-- The id an object on you was made for.
local function id_on(h: any): string
    local out = buffer.create(16)
    if valid(h) then
        call("WEAPON::_GET_WEAPON_OBJECT_GUID", "h,buf->", h, out)
    end
    return buffer.tostring(out)
end

-- The id in one of your holsters. Two are kept for each; the hand is not one of them.
local function id_in(ped: string, point: number, second: boolean): string?
    local out = buffer.create(16)
    if call("WEAPON::GET_PED_WEAPON_GUID_AT_ATTACH_POINT", "h,buf,i32,b->b", ped, out, point, second) == true then
        return buffer.tostring(out)
    end
    return nil
end

local function toggle(ped: string, id: string)
    call("WEAPON::_TOGGLE_PED_WEAPON_BY_GUID", "h,buf->", ped, buffer.fromstring(id))
end

local function weapon_at(ped: string, point: number): number
    local out = buffer.create(16)
    if call("WEAPON::GET_CURRENT_PED_WEAPON", "h,buf,i32,b->b", ped, out, point, false) == true then
        return buffer.readu32(out, 0)
    end
    return 0
end

-- What the inventory calls a weapon isn't what the rest of the game calls it (VF5: 9B877501, its entry: 92D62A42; seen
-- 19 Dec). Learned from the weapon in your hand.
local kinds: { [number]: number } = {}

local function is_entry(ped: string, id: string, weapon: number): boolean
    local w = weapon_of(ped, id)
    return w ~= 0 and (w == weapon or w == kinds[weapon])
end

-- The entry of the weapon in your hand, or else any of that kind you have. Nil if none of the game's answers is that
-- weapon.
local function id_of(ped: string, weapon: number): string?
    local tried = {}
    local in_hand = weapon_at(ped, 0) == weapon
    local function is_it(from: string, id: string?): boolean
        if not id or id == NO_ID then
            table.insert(tried, from .. " nothing")
            return false
        end
        local w = weapon_of(ped, id)
        if in_hand and w ~= 0 and (from == "hand" or from == "object") then
            kinds[weapon] = w -- it is the one in your hand, whatever the entry calls it
        elseif w ~= weapon and w ~= kinds[weapon] then
            table.insert(tried, string.format("%s %s = %08X", from, to_hex(id), w))
            return false
        end
        return w ~= 0
    end
    local out = buffer.create(16)
    call("WEAPON::_GET_CURRENT_PED_WEAPON_GUID", "h,buf->b", ped, out)
    local id: string? = buffer.tostring(out)
    if is_it("hand", id) then
        return id
    end
    id = id_on(call("WEAPON::GET_CURRENT_PED_WEAPON_ENTITY_INDEX", "h,i32->h", ped, 0))
    if is_it("object", id) then
        return id
    end
    for point = 0, 17 do
        for _, second in { false, true } do
            id = id_in(ped, point, second)
            if id and is_entry(ped, id, weapon) then
                return id
            end
        end
    end
    local inventory = call("INVENTORY::_INVENTORY_GET_INVENTORY_ID_FROM_PED", "h->i32", ped)
    for _, name in if inventory then { weapon, kinds[weapon] } else {} do
        local raw = call("INVENTORY::_INVENTORY_FIND_GUID_FROM_ITEMID", "i32,u32->h", inventory, name)
        if type(raw) == "string" and #raw == 16 then
            -- This one answers in the game's own order; the others swap the halves of each half (0x141079700).
            id = string.sub(raw, 5, 8) .. string.sub(raw, 1, 4) .. string.sub(raw, 13, 16) .. string.sub(raw, 9, 12)
            if is_it("list", id) then
                return id
            end
        end
    end
    note("no id for " .. name_of(weapon) .. ": " .. table.concat(tried, ", "))
    return nil
end

-- Is this very one on you? (Not just any of its kind.)
local function has_id(ped: string, id: string): boolean
    local out = buffer.create(16)
    if call("WEAPON::_GET_CURRENT_PED_WEAPON_GUID", "h,buf->b", ped, out) == true and buffer.tostring(out) == id then
        return true
    end
    for _, p in POINTS do
        if id_on(call("WEAPON::GET_CURRENT_PED_WEAPON_ENTITY_INDEX", "h,i32->h", ped, p.at)) == id then
            return true
        end
    end
    for point = 0, 17 do
        if id_in(ped, point, false) == id or id_in(ped, point, true) == id then
            return true
        end
    end
    return false
end

local function save_aside()
    local out = {}
    for _, a in state.aside do
        table.insert(out, { weapon = a.weapon, id = to_hex(a.id), who = a.who, loads = a.loads, kind = a.kind })
    end
    if #out > 0 then
        vise.storage.set("aside", out)
    else
        vise.storage.remove("aside")
    end
end

-- Written down before the weapon is set aside, and kept until a loaded game has it: the game may save in between.
local function remember(weapon: number, id: string)
    for i = #state.aside, 1, -1 do
        if state.aside[i].id == id then
            table.remove(state.aside, i)
        end
    end
    table.insert(state.aside, { weapon = weapon, id = id, who = state.who, loads = 0, kind = kinds[weapon] })
    while #state.aside > 20 do
        table.remove(state.aside, 1)
    end
    save_aside()
end

-- A game saved while a weapon was set aside: after loading it, the weapon is put back at once.
local function check_loaded(ped: string)
    if state.looked == ped or now() - state.since < 3 or ped ~= state.ped then
        return
    end
    state.looked = ped
    for i = #state.aside, 1, -1 do
        local a = state.aside[i]
        if a.who == state.who and not owed_for(a.weapon) then
            local id: string? = a.id
            kinds[a.weapon] = kinds[a.weapon] or a.kind
            if on_body(ped, a.weapon) then
                id = nil -- this game has it
            elseif not is_entry(ped, a.id, a.weapon) then
                id = id_of(ped, a.weapon) -- loading may have given it another id
            end
            if id and a.loads < 3 then
                a.loads += 1
                note(name_of(a.weapon) .. " was set aside in this saved game: putting it back")
                table.insert(state.owed, { weapon = a.weapon, who = state.who, at = now(), ready = now(), tries = 0, kept = true, id = id, phase = "away" })
            else
                table.remove(state.aside, i)
            end
        end
    end
    save_aside()
end

-- The game's own switch for each of those places. Only the thrown weapon's place is hidden, and only while it is away.
local function hide(ped: string, o: Owed, on: boolean)
    local hidden = o.hidden or {}
    for _, p in POINTS do
        if p.at > 0 then
            local want = on and weapon_at(ped, p.at) == o.weapon
            if want ~= (hidden[p.at] == true) then
                hidden[p.at] = if want then true else nil
                call("WEAPON::_SET_PED_WEAPON_ATTACH_POINT_VISIBILITY", "h,i32,b->", ped, p.at, not want)
            end
        end
    end
    o.hidden = hidden
end

-- Everything of that kind fixed to you: what the game has in its places, and anything beyond that.
local function watch(weapon: number, back: boolean)
    for i = #watches, 1, -1 do
        if watches[i].weapon == weapon then
            table.remove(watches, i)
        end
    end
    table.insert(watches, { weapon = weapon, at = now(), till = now() + 6, extra = {}, told = false, back = back })
end

local function update_watches(ped: string)
    if #watches == 0 or now() - watched_at < 0.2 then
        return
    end
    watched_at = now()
    local fixed = handles_at(tonumber(call("ENTITY::_GET_ALL_ATTACHED_ENTITIES", "h->u64", ped)))
    for i = #watches, 1, -1 do
        local w = watches[i]
        local have, all, placed, names, ids = on_body(ped, w.weapon), {}, {}, {}, {}
        for _, h in fixed do
            if valid(h) and (call("WEAPON::_GET_WEAPON_TYPE_FROM_OBJECT", "h->i32", h) or 0) % 4294967296 == w.weapon then
                table.insert(all, h)
            end
        end
        local known = false
        for _, p in POINTS do
            if weapon_at(ped, p.at) == w.weapon then
                local h = call("WEAPON::GET_CURRENT_PED_WEAPON_ENTITY_INDEX", "h,i32->h", ped, p.at)
                if valid(h) then
                    local id, first = id_on(h), true
                    if id ~= NO_ID then
                        first, ids[id] = not ids[id], true
                    end
                    if first then
                        placed[h] = true -- the same entry a second time is an extra one; another entry is another weapon
                    end
                    known = known or table.find(all, h) ~= nil
                    table.insert(names, p.name)
                end
            end
        end
        local extra: { [string]: number } = {}
        for _, h in all do
            -- With the weapon away nothing of it belongs on you. Otherwise only if the list speaks of the same objects.
            if not have or (known and not placed[h]) then
                extra[h] = w.extra[h] or now()
                if now() - extra[h] > (if have then 1.0 else 0.4) then
                    remove_object(h)
                    extra[h] = nil
                    note("one " .. name_of(w.weapon) .. " too many on you: removed")
                end
            end
        end
        w.extra = extra
        if not w.told and now() - w.at > 1.5 then
            w.told = true
            note(string.format("%s %s: %s, %d of %d things on you%s", name_of(w.weapon), if w.back then "back" else "thrown",
                if have then "carried" else "not carried", #all, #fixed, if #names > 0 then " (" .. table.concat(names, ", ") .. ")" else ""))
        end
        if now() > w.till then
            table.remove(watches, i)
        end
    end
end

local function drop_owed(weapon: number)
    for i = #state.owed, 1, -1 do
        local o = state.owed[i]
        if o.weapon == weapon and o.who == state.who then
            if o.id then
                o.ready = now() -- set aside: first it has to be back
            else
                block(state.ped, o, false)
                if o.kept then
                    remove_object(o.h)
                end
                table.remove(state.owed, i)
            end
        end
    end
    save_lists()
end

local function make_owed(t: Thrown)
    local o = owed_for(t.weapon)
    if not o then
        o = { weapon = t.weapon, who = state.who, ready = 0, tries = 0 }
        table.insert(state.owed, o)
    end
    block(state.ped, o, false)
    o.no_block = nil
    o.at, o.ready, o.h, o.tries, o.kept, o.put_at = t.at, t.at + cfg.cooldown, t.h, 0, t.kept, nil
    o.clear, o.wanted = nil, nil
    if o.hidden then
        hide(state.ped, o, false)
    end
    o.id, o.phase, o.phase_at, o.picked, o.twin, o.hidden, o.again = t.id, nil, nil, nil, nil, nil, nil
    save_lists()
end

-- Every weapon you threw and don't have: the menu can bring back any of them.
local function add_away(weapon: number)
    for _, a in state.away do
        if a.weapon == weapon then
            a.who = state.who
            return
        end
    end
    table.insert(state.away, { weapon = weapon, who = state.who })
end

local function update_away(ped: string)
    if now() - away_at < 1.0 then
        return
    end
    away_at = now()
    for i = #state.away, 1, -1 do
        local a = state.away[i]
        if (a.who == nil or a.who == state.who) and on_body(ped, a.weapon) then
            table.remove(state.away, i)
            note("you have " .. name_of(a.weapon) .. " again")
            save_lists()
        end
    end
end

local function carried(ped: string): { number }
    local out = {}
    for _, w in LIST do
        if on_body(ped, w) then
            table.insert(out, w)
        end
    end
    return out
end

-- A throw takes one weapon off you. If another one went with it, that one is given back at once.
local function update_kit(ped: string)
    local k = kit
    if not k or now() - k.at < 1.0 then
        return
    end
    kit = nil
    for _, w in k.had do
        if w ~= k.thrown and not on_body(ped, w) then
            note(name_of(w) .. " went missing with the throw: giving it back")
            add_away(w)
            give(ped, w)
        end
    end
    save_lists()
end

-- ---- throwing ----------------------------------------------------------------------------------

-- Where you aim: the first thing on the camera's line, or a point 40 m out, and who it is if it's someone.
-- The game's numbers for parts of the body: the hash of the name, as a signed number.
local function part_id(name: string): number
    local h = vise.joaat(name)
    return if h >= 0x80000000 then h - 0x100000000 else h
end
local HEAD, CHEST, HIPS = part_id("SKEL_Head"), part_id("SKEL_Spine3"), part_id("SKEL_Pelvis")
local KNEE = part_id("SKEL_L_Calf")
local Soft: any = { -- seconds, unless it says otherwise
    STEADY = 0.8, -- hit in the body by a small weapon: they can't fall for this long
    STUMBLE = 0.3, -- and they stumble for this long
    STUMBLE_RUN = 0.22, -- the same for somebody running: long enough to be seen, short enough to stay up
    RUNNING = 2.2, -- m/s: faster than walking, somebody who stumbles would fall
    HOLD = 0.15, -- after a hit to the head they stay on their legs this long
    CARRY = 0.5, -- how much of the push the whole body may keep: the rest only tips them over
}
local BODY_LEFT = 25 -- and it never takes the last of their health
local BODY_M = 0.25 -- from the middle of a body to where the weapon touches it
local DROP = 1.5 -- m/s: how fast it falls right after a hit
local HEAD_M = 0.28 -- this close to the middle of the head is a hit to the head

-- A push needs the number of a part of the limp body, not that of a bone (read in the game's code, 0x143C36D50: a number
-- it doesn't have becomes 0, the hips). Everybody on two legs has the same 28 parts (read in the running game, 19 Dec).
local PART_OF = { [HEAD] = 22, [CHEST] = 13, [HIPS] = 0 }

local function bone_at(who: string, bone: number): (number?, number, number)
    local x, y, z = call("PED::GET_PED_BONE_COORDS", "h,i32,v3->v3", who, bone, 0.0, 0.0, 0.0)
    local px, py, pz = coords(who)
    if type(x) == "number" and px and dist(x, y, z, px, py, pz) < 2.5 then
        return x, y, z
    end
    return nil, 0, 0
end

local Cabin: any = { list = {}, LEFT = 90 } -- people in cars: behind their windows, and what a hit does to them; filled in further down

-- On something you sit on, not in. The game's own question about the person says no when two people share a motorcycle
-- (seen 20 Dec: three hits in a row did nothing), so the vehicle is asked too.
function Cabin.bike(who: string): boolean
    if call("PED::IS_PED_ON_ANY_BIKE", "h->b", who) == true then
        return true
    end
    local on = call("PED::GET_VEHICLE_PED_IS_USING", "h,b->h", who, false)
    local model = if exists(on) then call("ENTITY::GET_ENTITY_MODEL", "h->u64", on) else nil
    if not model then
        return false
    end
    return call("VEHICLE::IS_THIS_MODEL_A_BIKE", "u64->b", model) == true or call("VEHICLE::IS_THIS_MODEL_A_QUADBIKE", "u64->b", model) == true
        or call("VEHICLE::_IS_THIS_MODEL_A_JETSKI", "u64->b", model) == true
end

-- Can something flying from here reach them? On foot and on a bike always; in a car only where nothing covers them
-- (bodywork and glass both stop this look).
local function exposed(x: number, y: number, z: number, ignore: string, who: string): boolean
    if not in_vehicle(who) or Cabin.bike(who) then
        return true
    end
    for _, bone in { HEAD, CHEST } do
        local bx, by, bz = bone_at(who, bone)
        if bx then
            local hx, hy, hz, _, _, _, e = probe(x, y, z, bx, by, bz, ignore, 4)
            if not hx or e == who or dist(hx, hy, hz, bx, by, bz) < 0.2 then
                return true
            end
        end
    end
    return false
end

-- Whoever sits in or on it.
local function riders(ped: string, vehicle: any): { string }
    local out = {}
    if exists(vehicle) and call("ENTITY::IS_ENTITY_A_VEHICLE", "h->b", vehicle) == true then
        for seat = -1, 4 do
            local who = call("VEHICLE::GET_PED_IN_VEHICLE_SEAT", "h,i32->h", vehicle, seat)
            if type(who) == "string" and can_hit(ped, who) then
                table.insert(out, who)
            end
        end
    end
    return out
end

local function aim_point(ped: string, px: number, py: number, pz: number): (number?, number, number, string?)
    local cx, cy, cz = call("CAMERA::GET_GAMEPLAY_CAM_COORD", "->v3")
    local rx, rz = camera_angles()
    if type(cx) ~= "number" or not rx then
        return nil, 0, 0, nil
    end
    -- Another camera may show the picture (a wider view, say): then what counts is where that one stands.
    local ex, ey, ez = call("CAMERA::GET_FINAL_RENDERED_CAM_COORD", "->v3")
    if type(ex) == "number" then
        local off = dist(ex, ey, ez, cx, cy, cz)
        if off > 0.3 and off < 3 then
            cx, cy, cz = ex, ey, ez
        end
    end
    local dx, dy, dz = -math.sin(rz) * math.cos(rx), math.cos(rz) * math.cos(rx), math.sin(rx)
    local fx, fy, fz = cx + dx * 40, cy + dy * 40, cz + dz * 40
    local hx, hy, hz, _, _, _, e = probe(cx, cy, cz, cx + dx * 80, cy + dy * 80, cz + dz * 80, ped, 7)
    if not (hx and can_hit(ped, e)) then
        local who, wx, wy, wz = Cabin.aimed(ped, px, py, pz, cx, cy, cz, dx, dy, dz)
        if who then
            return wx, wy, wz, who
        end
    end
    -- Something between the camera and you doesn't count.
    if hx and (hx - px) * dx + (hy - py) * dy + (hz - pz) * dz > 1.0 then
        if can_hit(ped, e) then
            return hx, hy, hz, e
        end
        -- On their bike or car, right next to them: them.
        local best, best_d, bx, by, bz = nil, 1.2, 0, 0, 0
        for _, who in riders(ped, e) do
            local x, y, z = bone_at(who, CHEST)
            if x and dist(x, y, z, hx, hy, hz) < best_d and exposed(cx, cy, cz, ped, who) then
                best, best_d, bx, by, bz = who, dist(x, y, z, hx, hy, hz), x, y, z
            end
        end
        if best then
            return bx, by, bz, best
        end
        return hx, hy, hz, nil
    end
    return fx, fy, fz, nil
end

-- A pistol is 1. The two settings say what a rifle is; lighter and heavier ones lie in between and beyond.
local function times(weapon: number, rifle: number, part: number?): number
    return 1 + (rifle - 1) * (if SMALL[weapon] then 0 else HEFT[weapon] or 0.4) * (part or 1)
end

-- How fast it leaves the hand: a pistol at the set speed, a rifle at about 20 m/s with the speeds set at first, heavier
-- ones slower still ("Bigger ones slow down sooner" at 0: all alike). It hits as hard: see strike().
local function launch_speed(weapon: number): number
    return cfg.speed / (1 + 0.6 * (if SMALL[weapon] then 0 else HEFT[weapon] or 0.4) * cfg.tire)
end

local function push_launch(t: Thrown)
    t.pushes += 1
    set_velocity(t.h, t.vx, t.vy, t.vz)
    local flat = math.max(0.01, math.sqrt(t.vx * t.vx + t.vy * t.vy))
    call("ENTITY::SET_ENTITY_ANGULAR_VELOCITY", "h,v3->", t.h, -t.vy / flat * cfg.spin, t.vx / flat * cfg.spin, 0.0)
end

-- Send it on its way from where it is now, straight at the aimed point. After some metres it slows down and drops; the
-- script does that too, until something stops it: then it is the game's.
local DRAG = 1.0 -- part of the speed lost each second
local NEAR_M = 25 -- what you aim at within this far is hit in a straight line

local Grip: any = { dict = "gameplay@combat@weapon@grip@primary@pistol@2h@normal@default@rh", clip = "grip_mid",
    hand = part_id("SKEL_R_Hand"), shoulder = part_id("SKEL_R_UpperArm"), slideGun = 0, expires = -1 }

-- The football clip has its own ball track. Once it separates from the
-- hand, the weapon entity is no longer a reliable guide to the wrist.
function Grip.reach(ped: string, sx: number, sy: number, sz: number, x: number, y: number, z: number)
    local k = 0.615 / math.max(0.615, math.sqrt(x*x + y*y + z*z))
    call("PED::SET_IK_TARGET", "h,i32,h,i32,v3,i32,i32,i32->", ped, 4, NOBODY, -1,
        sx + k*x, sy + k*y, sz + k*z, 2, 55, 160)
end

function Grip.curve(t: number,a: number,b: number,c: number,d: number): number
    local u=1-t
    return u*u*u*a+3*u*u*t*b+3*u*t*t*c+t*t*t*d
end

-- In the shoulder frame the hand travels out around the elbow, behind the
-- ear, then forward. Match the upward tangents at the join. The elbow stays
-- bent on the way back and extends only as the hand passes the face.
function Grip.arc(c: any,phase: number): (number,number,number)
    local h=c.ear
    if phase<0.61 then
        local t=math.clamp((phase-0.15)/0.46,0,1)
        return Grip.curve(t,c.front,c.front-0.10,-0.19,-0.19),
            Grip.curve(t,c.side,c.side+0.14,0.29,0.25),
            Grip.curve(t,c.up,c.up-0.035,h-0.12,h)
    end
    local t=math.clamp((phase-0.61)/0.39,0,1)
    return Grip.curve(t,-0.19,-0.19,0.25,0.53),
        Grip.curve(t,0.25,0.216,0.105,0.055),
        Grip.curve(t,h,h+0.102,h+0.15,h+0.05)
end

function Grip.sweep(ped: string, w: Windup, phase: number): boolean?
    if not w.overhand or phase < 0.15 then return nil end
    local sx, sy, sz = bone_at(ped, Grip.shoulder)
    local x, y, z = bone_at(ped, Grip.hand)
    local headX, _, head = bone_at(ped, HEAD)
    if not sx or not x or not headX or dist(sx,sy,sz,x,y,z) > 0.85 then
        w.cast = nil
        return nil
    end
    if not w.cast then
        w.cast = {front=(x-sx)*w.dx+(y-sy)*w.dy,side=(x-sx)*w.dy-(y-sy)*w.dx,
            up=z-sz,ear=math.clamp(head-sz+0.04,0.215,0.28)}
    end
    local c = w.cast
    local front,side,up=Grip.arc(c,phase)
    Grip.reach(ped,sx,sy,sz,w.dx*front+w.dy*side,w.dy*front-w.dx*side,up)
    local ahead = (x-sx)*w.dx + (y-sy)*w.dy
    c.palm = {x,y,z}
    c.height = z-head
    c.offset = {x-sx,y-sy,z-sz}
    -- Hold through the backswing. Release on measured forward travel, not
    -- simply because the palm has reached its highest point.
    local advancing=c.ahead and ahead>c.ahead+0.001
    if c.ahead and phase>0.75 then c.reversal=math.max(c.reversal or 0,c.ahead-ahead) end
    c.ahead=ahead
    return phase>=0.86 and z>=head+0.035 and ahead>=0.30 and (advancing or phase>=0.99)
end

-- After the weapon leaves the hand the arm goes on: first out along the way the weapon flies, then down across the
-- body to the other hip. Ahead, right and up of the shoulder, in metres; the first two points keep the hand on the
-- weapon's line, so arm and weapon are seen to part there.
function Grip.follow_at(f: any, t: number): (number, number, number)
    local e = 1 - (1 - t) ^ 2.2 -- fast at first, as fast as the hand that let go, then slowing down
    local s, d = f.start, f.way
    return Grip.curve(e, s[1], s[1] + 0.30 * d[1], 0.62, 0.30),
        Grip.curve(e, s[2], s[2], -0.10, -0.26),
        Grip.curve(e, s[3], s[3] + 0.30 * d[3], math.clamp(-0.12 + 0.3 * d[3], -0.3, 0.05), -0.40)
end

-- Every frame of the follow-through. Taking the weapon out of the hand switches you to bare hands, and that can end the
-- throw's clip at once: in game (20 Dec) the arm hung by the side in the very next frame. Then the clip goes on from
-- where it was, so the arm finishes the throw instead of dropping.
function Grip.follow(ped: string)
    local f = Grip.following
    if not f then return end
    local age = now() - f.at
    local t = age / f.duration
    if ped ~= f.owner or t >= 1 or windup or Grip.slideGun ~= 0 or call("PED::IS_PED_RAGDOLL", "h->b", ped) == true then
        Grip.end_follow(if t >= 1 then "to the end" else "cut short", windup ~= nil)
        return
    end
    if f.dict then
        local on = call("ENTITY::IS_ENTITY_PLAYING_ANIM", "h,u32,u32,i32->b", ped, vise.joaat(f.dict), vise.joaat(f.clip), 3)
        table.insert(f.seen, if on == true then "+" elseif on == false then "-" else "?")
        if on == false and not f.again and f.phase and age < 0.2 then
            f.again = true
            local o = table.clone(f.opts)
            o.start_phase = math.clamp(f.phase * (1 + age / f.since), 0, 0.97)
            o.blend_in = 0.03
            local r = anim("play", ped, f.dict, f.clip, o)
            f.restarted = string.format("%.2f, %s", o.start_phase, if type(r) == "table" then tostring(r.status) else "no answer")
        end
    end
    if not f.start then return end
    local sx, sy, sz = bone_at(ped, Grip.shoulder)
    if not sx then return end
    local a, b, c = Grip.follow_at(f, t)
    Grip.reach(ped, sx, sy, sz, f.dx * a + f.dy * b, f.dy * a - f.dx * b, c)
    local x, y, z = bone_at(ped, Grip.hand)
    if x then
        local ha, hb, hc = (x - sx) * f.dx + (y - sy) * f.dy, (x - sx) * f.dy - (y - sy) * f.dx, z - sz
        f.miss += math.sqrt((ha - a) ^ 2 + (hb - b) ^ 2 + (hc - c) ^ 2)
        f.n += 1
        if f.n % 2 == 1 then
            table.insert(f.hand, string.format("%.0f/%.0f/%.0f", ha * 100, hb * 100, hc * 100))
        end
    end
end

-- The follow-through is over and the hand is let go. After an overhand throw the clip blends out (a stop takes the
-- rate, 1 / seconds); the other styles end their clip on their own, as before. keep: a new move is starting.
function Grip.end_follow(how: string, keep: boolean?)
    local f = Grip.following
    if not f then return end
    Grip.following = nil
    if f.start and not keep and exists(f.owner) then
        anim("stop", f.owner, f.dict, f.clip, 1 / 0.22)
    end
    note(string.format("follow-through %.2f of %.2f s, %s: clip in each frame %s%s", now() - f.at, f.duration, how,
        table.concat(f.seen), if f.restarted then ", started again at " .. f.restarted else ""))
    if f.n > 0 then
        note(string.format("follow-through hand, cm ahead/right/up of the shoulder: %s; %.0f cm from where it was led on average",
            table.concat(f.hand, " "), 100 * f.miss / f.n))
    end
end

function Grip.origin(ped: string, t: Thrown, x: number, y: number, z: number): (number,number,number)
    local a = t.palm
    t.palm = nil
    -- Only a weapon taken out of the hand: a dropped one moved by the script is put on the ground by the game in the next
    -- frame (every overhand throw of a dropped rifle, 0.40.4 to 0.40.8). Left where the game dropped it, it flew.
    if not a or not t.kept or t.ped ~= ped or now()-t.at > 0.15 or dist(x,y,z,a[1],a[2],a[3]) < 0.10 then return x,y,z end
    local px,py,pz = coords(ped)
    if px and dist(px,py,pz,a[1],a[2],a[3]) < 1.75 and call("ENTITY::IS_ENTITY_ATTACHED", "h->b", t.h) == false then
        call("ENTITY::SET_ENTITY_COORDS_NO_OFFSET", "h,v3,b,b,b,f32->", t.h, a[1],a[2],a[3],false,false,false,0.0)
        local nx,ny,nz = coords(t.h)
        if nx then return nx,ny,nz end
    end
    return x,y,z
end

-- A dropped weapon flies at once from where the game dropped it, as up to 0.40.3: waiting a frame for the game didn't
-- help, it was the script moving it to the palm that put it on the ground (see Grip.origin).
function Grip.defer(t: Thrown): boolean
    return false
end

local function launch(ped: string, t: Thrown, x: number, y: number, z: number)
    local dx, dy, dz = t.tx - x, t.ty - y, t.tz - z
    local d = math.max(0.1, math.sqrt(dx * dx + dy * dy + dz * dz))
    t.sp, t.dx, t.dy, t.dz = launch_speed(t.weapon), dx / d, dy / d, dz / d
    t.v0 = t.sp
    if t.target and in_vehicle(t.target) then
        Cabin.sets(t.target)
    end
    t.vx, t.vy, t.vz = t.dx * t.sp, t.dy * t.sp, t.dz * t.sp
    t.x, t.y, t.z = x, y, z
    local far = cfg.straight * (1 - math.clamp(t.dz, 0, 0.7)) -- thrown upwards it drops sooner
    t.tire = (if SMALL[t.weapon] then 0 else HEFT[t.weapon] or 0.4) * cfg.tire -- a rifle 1, a machine gun more
    local near = NEAR_M / (1 + 0.25 * t.tire)
    far /= 1 + 0.7 * t.tire
    if exists(t.target) then
        far = math.max(far, math.min(d + 1, near))
    elseif d < near + 15 then -- something to hit, not just the sky: straight to it, less and less so for 15 m more
        far += math.max(0, math.min(d + 1, near) - far) * math.clamp((near + 15 - d) / 15, 0, 1)
    end
    t.launched, t.straight, t.gone, t.reach = now(), true, 0, far
    t.arc = nil
    if not (t.target and in_vehicle(t.target)) then -- into a car it goes in a line, through the window
        -- A thrown weapon goes in an arc, not in a line: higher the slower it is. It leaves a little upward and falls back
        -- onto the line to the aimed point where the straight part ends, so it still gets there (at a person: right at them).
        local flat = math.sqrt(t.vx * t.vx + t.vy * t.vy)
        local g = 9.8 * cfg.drop
        if flat > 5 and far > 1 then
            local time = math.min(math.min(far, d) / t.sp, 1.2) -- to where the straight part ends
            t.vz += 0.5 * g * time
            local sp = math.sqrt(t.vx * t.vx + t.vy * t.vy + t.vz * t.vz)
            t.sp, t.dx, t.dy, t.dz = sp, t.vx / sp, t.vy / sp, t.vz / sp
            t.arc = g
        end
    end
    call("ENTITY::SET_ENTITY_NO_COLLISION_ENTITY", "h,h,b->", t.h, ped, false)
    call("ENTITY::FREEZE_ENTITY_POSITION", "h,b->", t.h, false)
    call("ENTITY::SET_ENTITY_DYNAMIC", "h,b->", t.h, true)
    call("PHYSICS::ACTIVATE_PHYSICS", "h->", t.h)
    call("ENTITY::SET_ENTITY_HAS_GRAVITY", "h,b->", t.h, false)
    push_launch(t)
end

-- Past the straight part: slower, and down.
local function bend(t: Thrown, dt: number)
    local keep = math.exp(-DRAG * (1 + 2 * t.tire) * dt)
    t.vx, t.vy, t.vz = t.vx * keep, t.vy * keep, t.vz * keep - 9.8 * cfg.drop * (1 + 0.5 * t.tire) * dt
    local sp = math.sqrt(t.vx * t.vx + t.vy * t.vy + t.vz * t.vz)
    if sp > 0.5 then
        t.sp, t.dx, t.dy, t.dz = sp, t.vx / sp, t.vy / sp, t.vz / sp
    end
end

local function end_straight(t: Thrown)
    t.straight = false
    call("ENTITY::SET_ENTITY_HAS_GRAVITY", "h,b->", t.h, true)
end

-- ---- sounds --------------------------------------------------------------------------------------
-- The game's own sounds, played where the weapon is: so it is the game that makes them quieter with the distance.
-- A list (a "sound bank") has to be opened and loaded first; the game has room for 40 lists and 100 sounds at a time,
-- so both are given back when they are over.

-- Guns this script doesn't know sound like a rifle; bats and tools have no gun sounds.
local function sounds_of(weapon: number): number?
    return GUN_SOUNDS[weapon] or if NAMES[weapon] then nil else 0x32A7C2DD
end

local function open_list(hash: number): number?
    local l = open_lists[hash]
    if l then
        l.used = now()
        return l.id
    end
    local id = call("AUDIO::_AUDIO_SOUNDBANK_CREATE", "u32,b->i32", hash, false)
    if type(id) ~= "number" or id < 0 then
        log_once("no room for the gun's sounds")
        return nil
    end
    call("AUDIO::_AUDIO_SOUNDBANK_LOAD", "i32->", id)
    open_lists[hash] = { id = id, used = now() }
    return id
end

local function end_sound(p: any)
    call("AUDIO::_AUDIO_SOUNDBANK_SOUND_CLEANUP", "i32->", p.id)
end

local function click(list: number, item: number, x: number, y: number, z: number)
    local bank = open_list(list)
    if not bank then
        return
    end
    if #playing >= 8 then
        end_sound(table.remove(playing, 1))
    end
    local how = buffer.create(0x20) -- +0x08 whose sound (nobody's), +0x18: 2 = always a new one
    buffer.writeu32(how, 0x18, 2)
    local id = call("AUDIO::_AUDIO_SOUNDBANK_SOUND_CREATE", "i32,u32,sbuf->i32", bank, item, how)
    if type(id) ~= "number" or id < 0 then
        log_once("no room for the sound")
        return
    end
    local where = buffer.create(0x50) -- +0x08: 2 = at a place in the world, +0x28 that place, +0x44 as +0x18 above
    buffer.writeu32(where, 0x08, 2)
    buffer.writef32(where, 0x28, x)
    buffer.writef32(where, 0x2C, y)
    buffer.writef32(where, 0x30, z)
    buffer.writeu32(where, 0x44, 2)
    call("AUDIO::_AUDIO_SOUNDBANK_SOUND_PLAY", "i32,sbuf->", id, where)
    table.insert(playing, { id = id, at = now(), heard = false, what = string.format("%08X of %08X", item, list) })
end

local function update_sounds(all: boolean?)
    for i = #clicks, 1, -1 do
        local c = clicks[i]
        local id = if not all and now() >= c.at then open_list(c.list) else nil
        if id and now() < c.at + WAIT_S and call("AUDIO::_AUDIO_SOUNDBANK_IS_LOADED", "i32->b", id) == false then
            continue
        end
        if all or now() >= c.at then
            table.remove(clicks, i)
            if not all then
                local x, y, z = nil, 0, 0
                if c.h then
                    x, y, z = coords(c.h)
                end
                if x then
                    c.x, c.y, c.z = x, y, z
                end
                click(c.list, c.item, c.x, c.y, c.z)
            end
        end
    end
    for i = #playing, 1, -1 do
        local p = playing[i]
        if not p.heard and not all and call("AUDIO::_AUDIO_SOUNDBANK_SOUND_IS_PLAYING", "i32->b", p.id) == true then
            p.heard = true
            note(string.format("sound %s started after %.2f s", p.what, now() - p.at))
        end
        if all or now() - p.at > SOUND_S then
            if not p.heard and not all then
                note("sound " .. p.what .. " never started")
            end
            end_sound(table.remove(playing, i))
        end
    end
    for hash, l in open_lists do
        if all or now() - l.used > LIST_S then
            open_lists[hash] = nil
            call("AUDIO::_AUDIO_SOUNDBANK_CLEANUP", "i32->", l.id)
        end
    end
end

local function sound(h: string, weapon: number)
    local list = sounds_of(weapon)
    local x, y, z = coords(h)
    if not list or not x then
        return
    end
    for i, item in TONES[cfg.tone].parts do
        local this = if INSTEAD[list] then INSTEAD[list][item] or item else item
        table.insert(clicks, 1, { at = now() + (i - 1) * PART_S, h = h, item = this, list = list, x = x, y = y, z = z })
    end
    update_sounds()
end

-- What was hit. Everything on a car that has no name of its own is its body.
local function surface_at(material: number, ent: string): any
    local f = SURFACE_OF[material]
    if (not f or not (f.foot or f.what == "rubber" or f.what == "cloth")) and exists(ent) and call("ENTITY::IS_ENTITY_A_VEHICLE", "h->b", ent) == true then
        return CAR
    end
    return f or STONE
end

-- Only makes sure its lists are there (play = false), or plays it.
local function surface_sound(f: any, x: number, y: number, z: number, play: boolean)
    local c = CAR_SOUNDS[cfg.car]
    local function one(list: number, item: number)
        if play then
            table.insert(clicks, 1, { at = now(), h = nil, item = item, list = list, x = x, y = y, z = z })
        else
            open_list(list)
        end
    end
    if f.foot and c.foot then
        one(f.foot, vise.joaat(c.foot))
    end
    if if f.foot then c.knock else cfg.surface then
        one(f.hit, KNOCK)
    end
    if play then
        update_sounds()
    end
end

-- ---- impacts -------------------------------------------------------------------------------------
-- A thrown gun behaves like a brick. Where it hits glass, a silent bullet that nobody fired breaks it. Nowhere else:
-- the game answers a bullet with sparks.

local function silent_shot(ax: number, ay: number, az: number, bx: number, by: number, bz: number, damage: number, gun: number)
    call("MISC::SHOOT_SINGLE_BULLET_BETWEEN_COORDS", "v3,v3,i32,b,u32,h,b,f32,b->", ax, ay, az, bx, by, bz, damage, true, gun, NOBODY, false, 300.0, false)
end

local Glass: any = {}
do
    -- Glass that breaks and glass that doesn't, by the game's own names for them.
    local BREAKS: { [number]: boolean } = {}
    local TOUGH: { [number]: boolean } = {}
    for name in string.gmatch("glass_broken glass_clear glass_covered glass_opaque glass_tempered_clear glass_tempered_opaque "
        .. "veh_glass_laminated_clear veh_glass_laminated_opaque veh_glass_tempered_clear veh_glass_tempered_opaque", "%S+") do
        BREAKS[vise.joaat(name)] = true
    end
    for name in string.gmatch("glass_bulletproof_clear glass_bulletproof_opaque veh_glass_bulletproof_clear veh_glass_bulletproof_opaque", "%S+") do
        TOUGH[vise.joaat(name)] = true
    end
    -- The game's numbers for a car's windows, from 0: left and right front, rear and middle ones, windscreen, rear window.
    local WINDOWS = { "window_lf", "window_rf", "window_lr", "window_rr", "window_lm", "window_rm", "windscreen", "windscreen_r" }
    local panes: { { at: number, ent: string, window: number?, list: { number }?, car: boolean, tries: number, shot: number, ignore: string, a: { number }, b: { number }, p: { number } } } = {}

    -- Which window of a car was hit: the side it faces says which ones it can be, the nearest of those it is.
    local function window_at(car: string, x: number, y: number, z: number, nx: number, ny: number, nz: number): (number?, { number }?)
        local ax, ay = call("ENTITY::GET_OFFSET_FROM_ENTITY_GIVEN_WORLD_COORDS", "h,v3->v3", car, x, y, z)
        local bx, by = call("ENTITY::GET_OFFSET_FROM_ENTITY_GIVEN_WORLD_COORDS", "h,v3->v3", car, x + nx, y + ny, z + nz)
        if type(ax) ~= "number" or type(bx) ~= "number" then
            return nil
        end
        local side, ahead = bx - ax, by - ay
        local can = if math.abs(side) < math.abs(ahead) then (if ahead > 0 then { 6 } else { 7 }) elseif side < 0 then { 0, 2, 4 } else { 1, 3, 5 }
        local best, best_d = nil, 99
        for _, i in can do
            local bone = call("ENTITY::GET_ENTITY_BONE_INDEX_BY_NAME", "h,u32->i32", car, vise.joaat(WINDOWS[i + 1]))
            if type(bone) == "number" and bone >= 0 then
                local wx, wy, wz = call("ENTITY::GET_WORLD_POSITION_OF_ENTITY_BONE", "h,i32->v3", car, bone)
                local d = if type(wx) == "number" then dist(wx, wy, wz, x, y, z) else 98
                if d < best_d then
                    best, best_d = i, d
                end
            end
        end
        if not best then -- no such window by name (trucks): the numbers it could have, one after the other
            local list = { can[1], 8, 9, 10, 11 }
            for k = 2, #can do
                table.insert(list, can[k])
            end
            note(string.format("no window found by name: %s, hit on its %s", tostring(call("ENTITY::GET_ENTITY_MODEL", "h->u64", car)),
                if can[1] == 6 then "front" elseif can[1] == 7 then "back" elseif can[1] == 0 then "left" else "right"))
            return nil, list
        end
        return best, nil
    end

    function Glass.smash(t: Thrown, ent: string, hx: number, hy: number, hz: number, nx: number, ny: number, nz: number, ax: number, ay: number, az: number, bx: number, by: number, bz: number)
        local window: number?, list: { number }?, car = nil, nil, false
        if exists(ent) then
            if call("ENTITY::IS_ENTITY_A_VEHICLE", "h->b", ent) == true then
                car = true
                window, list = window_at(ent, hx, hy, hz, nx, ny, nz)
                if list then
                    window = table.remove(list, 1)
                end
                if window then
                    call("VEHICLE::SMASH_VEHICLE_WINDOW", "h,i32->", ent, window)
                end
            end
            call("PHYSICS::BREAK_ENTITY_GLASS", "h,v3,f32,v3,f32,i32,b->", ent, hx, hy, hz, 0.6, t.dx * 8, t.dy * 8, t.dz * 8, 100.0, 1, false)
        end
        table.insert(panes, { at = now(), ent = ent, window = window, list = list, car = car, tries = 1, ignore = t.h, a = { ax, ay, az }, b = { bx, by, bz }, p = { hx, hy, hz },
            shot = if (HEFT[t.weapon] or 0) <= 1 and sounds_of(t.weapon) then t.weapon else SHOT }) -- never that of a launcher
    end

    -- A moment later: did it break? If not, once more and harder.
    function Glass.update()
        for i = #panes, 1, -1 do
            local p = panes[i]
            if now() - p.at > (if p.list then 0.05 else 0.15) then
                local whole
                if p.window and not p.list then
                    whole = exists(p.ent) and call("VEHICLE::IS_VEHICLE_WINDOW_INTACT", "h,i32->b", p.ent, p.window) == true
                else
                    local x, y, z, _, _, _, _, material = probe(p.a[1], p.a[2], p.a[3], p.b[1], p.b[2], p.b[3], p.ignore, 4)
                    whole = x ~= nil and dist(x, y, z, p.p[1], p.p[2], p.p[3]) < 0.1 and not TOUGH[material] and (BREAKS[material] == true or not p.car)
                end
                local more = if p.list then #p.list > 0 else p.tries < 3
                if whole and more and exists(p.ent) then
                    p.tries += 1
                    p.at = now()
                    if p.list then
                        p.window = table.remove(p.list, 1)
                    end
                    if p.window then
                        call("VEHICLE::SMASH_VEHICLE_WINDOW", "h,i32->", p.ent, p.window)
                    elseif p.tries == 2 or p.car then
                        call("PHYSICS::BREAK_ENTITY_GLASS", "h,v3,f32,v3,f32,i32,b->", p.ent, p.p[1], p.p[2], p.p[3], 1.2, (p.b[1] - p.a[1]) * 30, (p.b[2] - p.a[2]) * 30, (p.b[3] - p.a[3]) * 30, 1000.0, 1, false)
                    else -- the last resort, one only: it looks and sounds like a shot. A gun the game hasn't loaded wouldn't fire.
                        silent_shot(p.a[1], p.a[2], p.a[3], p.b[1], p.b[2], p.b[3], 60, p.shot)
                    end
                else
                    note(string.format("the glass%s %s after %d tries", if p.window then string.format(" (window %d)", p.window) else "",
                        if whole then "is still whole" else "broke", p.tries))
                    table.remove(panes, i)
                end
            end
        end
    end

    -- Its name says so, or a look that goes through glass finds nothing there.
    function Glass.is(material: number, seen_through: () -> boolean): boolean
        return not TOUGH[material] and (BREAKS[material] == true or seen_through())
    end
end

-- Someone in a car (a motorcycle is another matter: nothing covers them there).
function Cabin.sits(who: string): boolean
    return in_vehicle(who) and not Cabin.bike(who)
end

-- Head or chest: which of them a line passes closer to, how far from it, and how far along.
function Cabin.nearest(who: string, x: number, y: number, z: number, dx: number, dy: number, dz: number, only: number?): (number?, number, number, number, number, number)
    local best: number?, least, far, bx, by, bz = nil, 99, 0, 0, 0, 0
    for _, bone in { HEAD, CHEST } do
        local ax, ay, az = bone_at(who, bone)
        if ax and (not only or only == bone) then
            local k = (ax - x) * dx + (ay - y) * dy + (az - z) * dz
            local miss = dist(ax, ay, az, x + dx * k, y + dy * k, z + dz * k)
            if k > 0 and miss < least then
                best, least, far, bx, by, bz = bone, miss, k, ax, ay, az
            end
        end
    end
    return best, least, far, bx, by, bz
end

-- Nothing in between, or only glass that breaks.
function Cabin.open(x: number, y: number, z: number, bx: number, by: number, bz: number, ignore: string, who: string): boolean
    local hx, hy, hz, _, _, _, e, material = probe(x, y, z, bx, by, bz, ignore, 4)
    if not hx or e == who or dist(hx, hy, hz, bx, by, bz) < 0.2 then
        return true
    end
    local function behind(): boolean
        local gx, gy, gz, _, _, _, g = probe(x, y, z, bx, by, bz, ignore, 7)
        return not gx or g == who or dist(gx, gy, gz, bx, by, bz) < 0.35
    end
    return Glass.is(material, behind) and behind()
end

-- Whoever in a car you aim at, also through its windows: the one closest to the line you look along.
function Cabin.aimed(ped: string, px: number, py: number, pz: number, x: number, y: number, z: number, dx: number, dy: number, dz: number): (string?, number, number, number)
    local hx, _, _, _, _, _, car = probe(x, y, z, x + dx * 80, y + dy * 80, z + dz * 80, ped, 4)
    local best: string?, least, wx, wy, wz = nil, 0.45, 0, 0, 0
    if hx then
        for _, who in riders(ped, car) do
            if Cabin.sits(who) then
                for _, part in { HEAD, CHEST } do -- the chest is often behind the door
                    local bone, miss, _, bx, by, bz = Cabin.nearest(who, x, y, z, dx, dy, dz, part)
                    if bone and miss < least and (bx - px) * dx + (by - py) * dy + (bz - pz) * dz > 1.0 and Cabin.open(x, y, z, bx, by, bz, ped, who) then
                        best, least, wx, wy, wz = who, miss, bx, by, bz
                    end
                end
            end
        end
    end
    return best, wx, wy, wz
end

-- The window is broken (or was open): the weapon goes on to whoever sits in its way. A broken window still stops it for a
-- moment (seen 20 Dec: it always fell down outside), so from here it doesn't touch the car any more.
function Cabin.enter(t: Thrown, x: number, y: number, z: number, car: string, people: { string }, most: number)
    if t.through or t.hit then
        return
    end
    local best: string?, bone, least, off = nil, HEAD, 99, 0
    for _, who in people do
        if Cabin.sits(who) then
            local b, miss, far = Cabin.nearest(who, x, y, z, t.dx, t.dy, t.dz)
            if b and far < 4 and miss < (if who == t.target then 1.0 else most) * cfg.reach then
                local score = math.max(miss - 0.3, 0) * 3 + far * 0.5 - (if who == t.target then 1 else 0)
                if score < least then
                    best, bone, least, off = who, b, score, miss
                end
            end
        end
    end
    if not best then
        return
    end
    t.through = { car = car, who = best, bone = bone, at = now(), sp = math.max(t.sp, 8) }
    t.no_car = car
    call("ENTITY::SET_ENTITY_NO_COLLISION_ENTITY", "h,h,b->", t.h, car, false)
    call("ENTITY::SET_ENTITY_NO_COLLISION_ENTITY", "h,h,b->", t.h, best, false)
    Cabin.sets(best)
    note(string.format("into the car, to someone's %s, %.2f m beside the line", if bone == HEAD then "head" else "chest", off))
end

-- Another mod may slow time down on a hit. After a hit of yours it goes on at normal speed, and only then is it looked at.
local Slow: any = { till = -9, low = 1, n = 0 }

function Slow.hit()
    local v = call("MISC::_GET_SCRIPT_TIME_SCALE", "->f32")
    if Slow.till < 0 and type(v) == "number" and v < 0.98 then
        return -- slow already before the hit: that is yours
    end
    Slow.till = now() + 0.6
end

function Slow.update()
    if Slow.till < 0 then
        return
    elseif now() > Slow.till or not cfg.no_slow then
        if Slow.n > 0 then
            note(string.format("time was slowed down to %.2f after the hit: set back %d times", Slow.low, Slow.n))
        end
        Slow.till, Slow.low, Slow.n = -9, 1, 0
        return
    end
    local v = call("MISC::_GET_SCRIPT_TIME_SCALE", "->f32")
    if type(v) == "number" and v > 0.001 and v < 0.98 then
        Slow.n += 1
        Slow.low = math.min(Slow.low, v)
        call("MISC::SET_TIME_SCALE", "f32->", 1.0)
    end
end

function Time.step(dt: number): number
    local frame, real = call("MISC::GET_FRAME_TIME", "->f32"), vise.time.clock()
    local passed = real - (Time.at or real)
    Time.at = real
    if type(frame) ~= "number" or frame <= 0 or frame > 0.5 then
        return dt
    elseif passed > 0 and passed < 0.5 then -- over about ten frames: single ones are uneven
        Time.real += (passed * 60 - Time.real) * 0.15
        Time.game += (frame * 60 - Time.game) * 0.15
        local slow = Time.game / math.max(Time.real, 0.01)
        if slow < 0.85 then
            Time.lag += passed * (1 - slow)
        end
    end
    return frame
end

-- The game loads a gun as soon as it is in your hand with nothing in the magazine, and has a move for it. A gun you pick
-- up was loaded when you threw it: its magazine is filled from your ammo at once, and for a moment it needs no loading.
-- Filled first: while the magazine can't run empty, the game fills it without taking the rounds from you (read in its
-- code, 0x1412E1F80). And that ends with the first pull of the trigger, so no shot is free either.
Time.Load = { till = -9, seen = nil, weapon = 0, at = 0, mine = nil }

function Time.Load.guard(ped: string, weapon: number)
    Time.Load.open()
    Time.Load.till, Time.Load.weapon, Time.Load.at, Time.Load.seen = now() + 1.5, weapon, now(), nil
    Time.Load.full = call("WEAPON::_REFILL_AMMO_IN_CURRENT_PED_WEAPON", "h->b", ped)
    if call("WEAPON::_GET_PED_UNLIMITED_AMMO_CLIP", "h->b", ped) == false then
        Time.Load.mine = ped -- it was off: it goes off again afterwards
        call("WEAPON::_SET_PED_INFINITE_AMMO_CLIP", "h,b->", ped, true)
    end
end

-- The magazine runs empty again like any other. For whoever it was: you may be playing someone else by now.
function Time.Load.open()
    local who = Time.Load.mine
    Time.Load.mine = nil
    if who and exists(who) then
        call("WEAPON::_SET_PED_INFINITE_AMMO_CLIP", "h,b->", who, false)
    end
end

function Time.Load.update(ped: string)
    if Time.Load.till < 0 then
        return
    end
    if not Time.Load.seen and call("PED::IS_PED_RELOADING", "h->b", ped) == true then
        Time.Load.seen = now() - Time.Load.at
    end
    if Time.Load.mine and (Time.Load.mine ~= ped or vise.input.is_down("LMB") or vise.input.pad_is_down("RT")) then
        Time.Load.open()
    end
    if now() > Time.Load.till then
        Time.Load.till = -9
        Time.Load.open()
        note(string.format("loading: %s, magazine filled: %s", if Time.Load.seen then string.format("the game loads it after %.2f s", Time.Load.seen) else "no loading seen", tostring(Time.Load.full)))
    end
end

-- A dent is the game's own: it comes from the weight that hits the car and from how soft the car is (its dent scale, 1 for
-- every car). So for the moment of the hit the weapon is heavy and the car soft. "boost" grows while hits leave no dent.

function Dent.read(car: string): (number, number)
    return call("VEHICLE::_GET_VEHICLE_PERMANENT_DEFORMATION", "h->f32", car) or 0, call("VEHICLE::GET_VEHICLE_BODY_HEALTH", "h->f32", car) or 0
end

-- A safety catch: a note is stored before one of these ways is tried for the first time, and taken away two seconds later.
-- If the game dies in between, that way is left out from the next start on.
do
    local out, bad = vise.storage.get("left_out"), vise.storage.get("trying")
    if type(bad) == "string" and bad ~= "" then
        out = bad
        vise.storage.set("left_out", bad)
        vise.storage.set("trying", "")
    end
    Dent.bad = out
    Dent.fine, Dent.late = {}, {}
end

-- A concrete block that nobody sees. (Bullets do it too, but are heard as gunshots.)
Dent.WAYS = { "block" }

-- What this hit leaves on the car: how fast the block is (m/s), how soft the car, if it goes away at once. What you see are the marks
-- it leaves: they are never wiped off.
function Dent.mix(d: any)
    local r, big = math.random(), not SMALL[d.gun]
    local function from(a: number, b: number): number
        return a + (b - a) * math.random()
    end
    if r < (if big then 0.15 else 0.3) then
        d.kind, d.v, d.soft = "only a mark", from(8, 11), 0.3
    elseif r < 0.94 then
        d.kind, d.v, d.soft, d.brief = "a dent", from(12, 16), from(0.7, 1 + 0.4 * cfg.dent), true
    else
        d.kind, d.v, d.soft = "a bigger dent", from(15, 17), 1 + 0.6 * cfg.dent
    end
    d.v *= if big then 1.1 else 1
    d.turn = from(-3.1, 3.1) -- a corner, an edge or a side
end
Dent.BLOCK = vise.mm3_64("prop_am_breezeblock_01a")

function Dent.trying(way: string)
    if not Dent.fine[way] then
        Dent.fine[way] = now()
        vise.storage.set("trying", way)
    end
end

-- Where it hit, wherever the car is by now, and how fast the car goes.
function Dent.spot(d: any): (number?, number, number, number, number, number)
    local x, y, z = coords(d.car)
    if not x then
        return nil, 0, 0, 0, 0, 0
    end
    local vx, vy, vz = call("ENTITY::GET_ENTITY_VELOCITY", "h,i32->v3", d.car, -1)
    return d.x + x - d.cx, d.y + y - d.cy, d.z + z - d.cz, vx or 0, vy or 0, vz or 0
end

function Dent.find_block(x: number, y: number, z: number, far: number): string?
    local h = call("OBJECT::GET_CLOSEST_OBJECT_OF_TYPE", "v3,f32,u64,u64,b->h", x, y, z, far, Dent.BLOCK, 0, true)
    if not exists(h) then
        h = call("OBJECT::GET_CLOSEST_OBJECT_OF_TYPE", "v3,f32,u64,u64,b->h", x, y, z, far, Dent.BLOCK, 0, false)
    end
    return if exists(h) then h else nil
end

function Dent.remove(h: string?)
    if h then
        Dent.blocks[h] = nil
    end
    if h and exists(h) then
        call("ENTITY::DELETE_ENTITY", "buf->", buffer.fromstring(h))
    end
end

-- Starts a way; false: it can't be done here.
function Dent.start(d: any, way: string): boolean
    local x, y, z = Dent.spot(d)
    if not x then
        return false
    end
    local ax, ay, az = x, y, z + 30 -- out of sight: it can be seen until it is hidden
    if Dent.find_block(ax, ay, az, 3) then
        return false -- there is a real one
    end
    Dent.trying(way)
    d.ax, d.ay, d.az = ax, ay, az
    return (call("VISE::_CREATE_OBJECT", "u64,v3,b->i32", Dent.BLOCK, ax, ay, az, true) or 0) ~= 0
end

-- Is the block there? Then it is hidden at once.
function Dent.come(d: any): boolean
    local h = Dent.find_block(d.ax, d.ay, d.az, 1.5)
    if not h then
        return false
    end
    Dent.blocks[h] = true
    d.block, d.came, d.fast, d.hid = h, now(), 0, now()
    call("ENTITY::SET_ENTITY_VISIBLE", "h,b->", h, false)
    call("PHYSICS::SET_DISABLE_BREAKING", "h,b->", h, true) -- its pieces could be seen
    call("PHYSICS::SET_DISABLE_FRAG_DAMAGE", "h,b->", h, true)
    call("ENTITY::SET_ENTITY_NO_COLLISION_ENTITY", "h,h,b->", h, state.ped, false)
    call("ENTITY::SET_ENTITY_DYNAMIC", "h,b->", h, true)
    call("PHYSICS::ACTIVATE_PHYSICS", "h->", h)
    d.mass = call("ENTITY::_GET_ENTITY_MASS", "h->f32", h) or 0
    return true
end

-- The block takes a moment to come and to be hidden, and the dent was late by that. So with a car in your sight it is
-- fetched while your arm still swings, and waits high above the car.
function Dent.prepare(ped: string)
    local s = Dent.spare
    if s then
        s.began = now()
        return
    end
    local cx, cy, cz = call("CAMERA::GET_GAMEPLAY_CAM_COORD", "->v3")
    local rx, rz = camera_angles()
    if cfg.dent <= 0 or Dent.bad == "block" or type(cx) ~= "number" or not rx then
        return
    end
    local x, y, z, _, _, _, car = probe(cx, cy, cz, cx - math.sin(rz) * math.cos(rx) * 45, cy + math.cos(rz) * math.cos(rx) * 45, cz + math.sin(rx) * 45, ped, 4)
    if not x or not exists(car) or call("ENTITY::IS_ENTITY_A_VEHICLE", "h->b", car) ~= true then
        return
    end
    local ox, oy, oz = coords(car)
    local d: any = { car = car, cx = ox, cy = oy, cz = oz, x = x, y = y, z = z, began = now() }
    if ox and Dent.start(d, "block") then
        Dent.spare = d
    end
end

function Dent.hold(gone: boolean?)
    local s = Dent.spare
    if not s then
        return
    end
    if gone or now() - s.began > 3 then -- no car was hit
        if s.block then
            Dent.remove(s.block)
        else
            table.insert(Dent.late, { x = s.ax, y = s.ay, z = s.az, at = now() })
        end
        Dent.spare = nil
    elseif s.block or Dent.come(s) then
        call("ENTITY::SET_ENTITY_COORDS_NO_OFFSET", "h,v3,b,b,b,f32->", s.block, s.ax, s.ay, s.az, false, false, false, 0.0)
        set_velocity(s.block, 0, 0, 0)
    end
end

-- Each frame while a way is on. True: it is done and can be judged.
function Dent.step(d: any, way: string): boolean
    local age = now() - d.began
    if not d.block then
        if Dent.come(d) then
            call("PHYSICS::ACTIVATE_PHYSICS", "h->", d.car) -- a parked car sleeps: a knock does nothing to it then
        elseif age > 1.5 then
            d.how = "never came"
            table.insert(Dent.late, { x = d.ax, y = d.ay, z = d.az, at = now() })
            return true
        end
    end
    if d.hid and d.block and exists(d.block) then
        if now() - d.hid < 0.06 then
            return false -- hidden from the next picture on
        end
        d.shown = call("ENTITY::IS_ENTITY_VISIBLE", "h->b", d.block) == true
        local x, y, z = Dent.spot(d)
        if d.shown or not x then -- better no dent than a block in the picture
            d.how = if d.shown then "couldn't be hidden" else "the car is gone"
            Dent.remove(d.block)
            d.block = nil
            return true
        end
        local off = if d.thing then 0.55 else 0.75
        call("ENTITY::SET_ENTITY_COORDS_NO_OFFSET", "h,v3,b,b,b,f32->", d.block, x + d.nx * off, y + d.ny * off, z + d.nz * off + 0.1, false, false, false, 0.0)
        call("ENTITY::SET_ENTITY_HEADING", "h,f32->", d.block, d.turn or 0)
        if d.thing and exists(d.thing) then
            call("ENTITY::SET_ENTITY_NO_COLLISION_ENTITY", "h,h,b->", d.thing, d.block, false) -- the weapon is still right there
        end
        d.hid, d.came = nil, now()
    end
    if d.block and exists(d.block) then
        local bx, by, bz = coords(d.block)
        local x, y, z, vx, vy, vz = Dent.spot(d)
        if bx and x then
            if not d.near or now() - d.came < 0.04 then -- on its way
                local far = math.max(dist(bx, by, bz, x, y, z), 0.01)
                d.near = if far < 0.35 then now() else nil
                d.first = d.first or d.near
                local v = d.v
                set_velocity(d.block, vx + (x - bx) / far * v, vy + (y - by) / far * v, vz + (z - bz) / far * v)
            end
            if d.near then
                call("GRAPHICS::REMOVE_PARTICLE_FX_IN_RANGE", "v3,f32->", x, y, z, 0.6) -- its dust
            end
            local ux, uy, uz = call("ENTITY::GET_ENTITY_VELOCITY", "h,i32->v3", d.block, -1)
            d.fast = math.max(d.fast, math.sqrt((ux or 0) ^ 2 + (uy or 0) ^ 2 + (uz or 0) ^ 2))
        end
        if now() - d.came > 0.35 or d.brief and d.near and now() - d.near > 0.07 then
            d.how = string.format("%.0f kg, up to %.1f m/s, %s the spot", d.mass, d.fast, if d.near then "reached" else "didn't reach")
            if d.first and d.at then
                d.how ..= string.format(" %.2f s after the hit%s", d.first - d.at, if d.ready then ", was ready" else "")
            end
            Dent.remove(d.block)
            d.block = nil
            return true
        end
    elseif d.block then
        Dent.blocks[d.block] = nil
        d.how, d.block = "broke", nil
        return true
    end
    return false
end

function Dent.hit(t: Thrown, car: string)
    if cfg.dent <= 0 or t.heavy or not t.ix or call("ENTITY::IS_ENTITY_A_VEHICLE", "h->b", car) ~= true then
        return
    end
    t.heavy = true
    for _, o in Dent.list do
        if o.car == car then
            return -- still busy with it
        end
    end
    local cx, cy, cz = coords(car)
    if not cx then
        return
    end
    local ways = {}
    for _, w in Dent.WAYS do
        if w ~= Dent.bad then
            table.insert(ways, w)
        end
    end
    if #ways == 0 then
        return
    end
    table.insert(Dent.list, { car = car, gun = t.weapon, thing = t.h, at = now(), ways = ways, n = 0, cx = cx, cy = cy, cz = cz, x = t.ix, y = t.iy, z = t.iz, nx = t.nx or -t.dx, ny = t.ny or -t.dy, nz = t.nz or -t.dz, dx = t.dx, dy = t.dy, dz = t.dz })
end

function Dent.normal(d: any)
    if exists(d.car) then
        call("VEHICLE::_SET_VEHICLE_DEFORMATION_SCALE", "h,f32->", d.car, 1.0)
    end
end

function Dent.update()
    for w, at in Dent.fine do
        if type(at) == "number" and now() - at > 2 then
            Dent.fine[w] = true
            vise.storage.set("trying", "")
        end
    end
    for i = #Dent.late, 1, -1 do -- a block that came after all
        local l = Dent.late[i]
        local h = Dent.find_block(l.x, l.y, l.z, 1.5)
        if h or now() - l.at > 20 then
            Dent.remove(h)
            table.remove(Dent.late, i)
        end
    end
    Dent.hold()
    local seen = Dent.seen
    if seen and now() - seen.at > 1 then
        Dent.seen = nil
        if exists(seen.car) then
            note("a second later the car has marks: " .. tostring(call("VEHICLE::_DOES_VEHICLE_HAVE_DAMAGE_DECALS", "h->b", seen.car) == true))
        end
    end
    for i = #Dent.list, 1, -1 do
        local d = Dent.list[i]
        local way = d.ways[d.n]
        if not exists(d.car) then
            Dent.remove(d.block)
            table.remove(Dent.list, i)
        elseif way and d.began and not d.ended and not Dent.step(d, way) then
            continue
        else
            if way and d.skip then
                d.skip = nil
            elseif way then -- what did it do?
                local dents, body = Dent.read(d.car)
                local vx, vy = call("ENTITY::GET_ENTITY_VELOCITY", "h,i32->v3", d.car, -1)
                local bent = dents - d.dents > 0.0003 or d.body - body > 0.0002
                local jx, jy = call("ENTITY::GET_ENTITY_COORDS", "h,b->v3", d.car, false)
                d.moved = if jx then math.sqrt((jx - d.cx) ^ 2 + (jy - d.cy) ^ 2) else 0
                note(string.format("dent: %s (%.0f m/s, softness %.1f)%s, shows in the numbers: %s, bent %.4f -> %.4f, body health %.4f -> %.4f, marks %s -> %s, the car moves at %.2f m/s, moved %.3f m", d.kind, d.v, d.soft, if d.how then " (" .. d.how .. ")" else "", if bent then "YES" else "no", d.dents, dents, d.body, body,
                    tostring(d.marks), tostring(call("VEHICLE::_DOES_VEHICLE_HAVE_DAMAGE_DECALS", "h->b", d.car) == true), math.sqrt((vx or 0) ^ 2 + (vy or 0) ^ 2), d.moved))
                Dent.seen = { car = d.car, at = now() }
            end
            d.n += 1
            d.began, d.how, d.ended = nil, nil, nil
            way = d.ways[d.n]
            if not way then
                Dent.normal(d)
                table.remove(Dent.list, i)
            else
                Dent.mix(d)
                d.dents, d.body = Dent.read(d.car)
                d.marks = call("VEHICLE::_DOES_VEHICLE_HAVE_DAMAGE_DECALS", "h->b", d.car) == true
                call("VEHICLE::_SET_VEHICLE_DEFORMATION_SCALE", "h,f32->", d.car, d.soft)
                d.near, d.began = nil, now()
                local s = Dent.spare
                if s then
                    Dent.spare = nil
                    d.ax, d.ay, d.az, d.block, d.hid, d.came, d.fast, d.mass = s.ax, s.ay, s.az, s.block, s.hid, s.came, 0, s.mass
                    d.ready = s.block ~= nil
                    if d.block then
                        call("PHYSICS::ACTIVATE_PHYSICS", "h->", d.car)
                        d.ended = Dent.step(d, way)
                    end
                elseif not Dent.start(d, way) then
                    note("dent by " .. way .. ": not possible here")
                    d.began = nil
                    d.dents, d.body = 99, 99 -- nothing to judge: on to the next way
                    d.skip = true
                end
            end
        end
    end
end

local function impact(t: Thrown, x: number, y: number, z: number, hx: number, hy: number, hz: number, nx: number, ny: number, nz: number, ent: string, material: number)
    t.impacts += 1
    t.impact_at = now()
    t.ix, t.iy, t.iz, t.nx, t.ny, t.nz = hx, hy, hz, nx, ny, nz
    sound(t.h, t.weapon)
    local f = surface_at(material, ent)
    surface_sound(f, hx + nx * 0.05, hy + ny * 0.05, hz + nz * 0.05, true)
    local force = 4 * times(t.weapon, cfg.big_force)
    if not cfg.impacts then
        return
    end
    local off = math.min(0.25, dist(x, y, z, hx, hy, hz) * 0.4) -- in front of the weapon, or the bullet would hit that
    local ax, ay, az, bx, by, bz = hx - t.dx * off, hy - t.dy * off, hz - t.dz * off, hx + t.dx * 0.3, hy + t.dy * 0.3, hz + t.dz * 0.3
    local glass = Glass.is(material, function()
        return probe(ax, ay, az, bx, by, bz, t.h, 7) == nil
    end)
    if glass then
        Glass.smash(t, ent, hx, hy, hz, nx, ny, nz, ax, ay, az, bx, by, bz)
        t.smashed = ent
    end
    local what = if glass then "glass" else "the world"
    if exists(ent) then
        what = if glass then "glass of a thing" else "a thing"
        if not glass and not string.find(f.what, "window") and f.what ~= "glass" then
            Dent.hit(t, ent)
        end
        if call("ENTITY::IS_ENTITY_AN_OBJECT", "h->b", ent) == true then
            call("ENTITY::APPLY_FORCE_TO_ENTITY", "h,i32,v3,v3,i32,b,b,b,b,b->", ent, 1, t.dx * force, t.dy * force, t.dz * force, 0.0, 0.0, 0.0, 0,
                false, true, true, false, true)
        end
    end
    note(string.format("impact %d on %s (%s%s) after %.1f m", t.impacts, what, f.what, if SURFACE_OF[material] then "" else string.format(", material %08X", material), t.gone))
end

local Body: any = { list = {} } -- people lying on the ground; filled in further down

-- What it is about to hit: the impact comes a moment before the weapon, so broken glass lets it through.
local function look_ahead(t: Thrown, x: number, y: number, z: number, far: number)
    if t.impacts >= 4 then
        return
    end
    local hx, hy, hz, nx, ny, nz, ent, material = probe(x, y, z, x + t.dx * far, y + t.dy * far, z + t.dz * far, t.h, 4)
    if not hx or (t.ix and dist(hx, hy, hz, t.ix, t.iy, t.iz) < 0.4) then
        return -- nothing, or the same spot as in the last frame
    end
    if t.ix and nx * t.nx + ny * t.ny + nz * t.nz > 0.95
        and math.abs((hx - t.ix) * t.nx + (hy - t.iy) * t.ny + (hz - t.iz) * t.nz) < 0.15 then
        return -- further along the same wall or floor: slides() ends that
    end
    if exists(ent) and call("ENTITY::IS_ENTITY_A_PED", "h->b", ent) == true then
        Body.met(t, ent, hx, hy, hz) -- lying down
        return -- the others are looked after by strike()
    end
    local on_it = riders(t.ped, ent)
    if #on_it > 0 then
        t.riders, t.people_at = on_it, 0
        for _, who in on_it do
            local bx, by, bz = bone_at(who, CHEST)
            if bx and exposed(x, y, z, t.h, who) then
                local k = (bx - x) * t.dx + (by - y) * t.dy + (bz - z) * t.dz
                if k > 0 and dist(bx, by, bz, x + t.dx * k, y + t.dy * k, z + t.dz * k) < 0.9 * cfg.reach then
                    Cabin.enter(t, x, y, z, ent, { who }, 0.9)
                    return -- it gets to them first
                end
            end
        end
    end
    impact(t, x, y, z, hx, hy, hz, nx, ny, nz, ent, material)
    if #on_it > 0 and t.smashed == ent then
        Cabin.enter(t, x, y, z, ent, on_it, 0.6)
    end
end

-- Off the wall and down.
local function bounce(t: Thrown)
    local nx, ny, nz = t.nx, t.ny, t.nz
    local k = t.dx * nx + t.dy * ny + t.dz * nz
    if not t.ix or k >= 0 then
        nx, ny, nz, k = -t.dx, -t.dy, -t.dz, -1.0
    end
    -- Little comes back from the wall; at a shallow angle more is kept along it.
    local back, along = math.min(t.sp * 0.15, 5) * -k * cfg.bounce, math.min(t.sp * 0.2, 6) * (0.15 + 0.85 * cfg.bounce)
    end_straight(t)
    t.calm = now()
    set_velocity(t.h, (t.dx - k * nx) * along + nx * back, (t.dy - k * ny) * along + ny * back, (t.dz - k * nz) * along + nz * back + (if nz > 0.5 then 0.8 * cfg.bounce else -DROP * 0.6))
end

-- The ground between two heights, looking through people and vehicles: what moves or can be climbed on isn't ground.
function Cabin.ground(t: Thrown, x: number, y: number, from: number, to: number): number?
    for _ = 1, 10 do
        if from <= to then
            return nil
        end
        local gx, _, gz, _, _, _, ent = probe(x, y, from, x, y, to, t.h, 4)
        if not gx then
            return nil
        elseif not exists(ent) then
            return gz
        elseif call("ENTITY::IS_ENTITY_A_PED", "h->b", ent) == true then
            from = gz - 0.05
        elseif call("ENTITY::IS_ENTITY_A_VEHICLE", "h->b", ent) == true then
            from = gz - 0.15
        else
            return gz
        end
    end
    return nil
end

-- A gun is a lump of steel: after the first hit it drops and lies still, instead of hopping on like the game has it.
local function calm_down(t: Thrown, x: number, y: number, z: number, dt: number)
    if not t.calm then
        if not t.straight and t.vzp and t.vzp < -2 and (z - t.z) / math.max(dt, 0.001) > t.vzp + 2 then
            t.calm = now() -- it just touched the ground
        else
            return
        end
    end
    local vx, vy, vz = call("ENTITY::GET_ENTITY_VELOCITY", "h,i32->v3", t.h, -1)
    if type(vx) ~= "number" then
        return
    end
    if not t.floor_at then
        t.floor_at = { x, y }
        t.floor = Cabin.ground(t, x, y, z + 0.1, z - 25)
    elseif t.floor and z < t.floor - 1.0 then
        local at = t.floor_at :: { number }
        -- Lower than the ground was: off the edge of something, or through the ground? Only if there is ground above it now.
        if math.sqrt((x - at[1]) ^ 2 + (y - at[2]) ^ 2) < 1.5 and Cabin.ground(t, x, y, t.floor + 0.3, z + 0.1) then -- seen once, 63 m/s: back up
            note(string.format("it was %.1f m under the ground: put back", t.floor - z))
            call("ENTITY::SET_ENTITY_COORDS_NO_OFFSET", "h,v3,b,b,b,f32->", t.h, at[1], at[2], t.floor + 0.15, false, false, false, 0.0)
            set_velocity(t.h, 0, 0, 0)
            t.floor = nil
        else
            t.floor_at = { x, y }
            t.floor = Cabin.ground(t, x, y, z + 0.1, z - 25)
        end
        return
    end
    -- Right inside a head the game may put it to sleep: it hung there for a second (seen 19 Dec). Then it is made to fall.
    local since = now() - t.calm
    if t.hit and since > 0.06 and since < 3 and (t.hung or 0) >= 0 then
        local should = math.min(DROP + 9.8 * since, 8)
        if (t.hung or 0) > 5 or (t.z - z) / math.max(dt, 0.001) < should * 0.4 then -- once moved by hand, all the way down
            local gx, _, _, _, _, _, ent = probe(x, y, z, x, y, z - 0.25, t.h, 4)
            if gx and ent ~= t.no_car and not (exists(ent) and call("ENTITY::IS_ENTITY_A_PED", "h->b", ent) == true) then
                t.hung = -1 -- on the ground
            else
                t.hung = (t.hung or 0) + 1
                if t.hung == 2 then
                    note(string.format("it hung in the air %.2f s after the hit: made to fall", since))
                    call("PHYSICS::ACTIVATE_PHYSICS", "h->", t.h)
                    call("ENTITY::SET_ENTITY_HAS_GRAVITY", "h,b->", t.h, true)
                end
                if t.hung >= 2 then
                    set_velocity(t.h, vx, vy, -should)
                end
                if t.hung > 5 then -- it doesn't listen to that either: moved down by hand
                    call("ENTITY::SET_ENTITY_COORDS_NO_OFFSET", "h,v3,b,b,b,f32->", t.h, x, y, z - math.min(should * dt, 0.2), false, false, false, 0.0)
                end
                t.rest = 0
                return
            end
        elseif (t.hung or 0) > 0 then
            t.hung = 0
        end
    end
    local flat = math.sqrt(vx * vx + vy * vy)
    local most, up = 1 + 5 * cfg.bounce, 0.1 + 2 * cfg.bounce
    if now() - t.calm > 0.6 then
        most *= 0.4
    end
    if flat > most or vz > up then
        local k = if flat > most then most / flat else 1
        set_velocity(t.h, vx * k, vy * k, math.min(vz, up))
    end
end

-- It is past the spot where it hit, but not behind the surface: it slides along it. (Behind it: the glass broke.)
local function slides(t: Thrown, x: number, y: number, z: number): boolean
    if not t.ix then
        return false
    end
    local ox, oy, oz = x - t.ix, y - t.iy, z - t.iz
    local past = ox * t.dx + oy * t.dy + oz * t.dz
    local k = t.dx * t.nx + t.dy * t.ny + t.dz * t.nz
    return past > 0.2 and k < 0 and ox * t.nx + oy * t.ny + oz * t.nz > past * k * 0.5
end

local function fly(t: Thrown, x: number, y: number, z: number, moved: number, dt: number)
    local since = now() - (t.launched or 0)
    t.gone += moved * dt
    -- In its first moment it may only have lost the speed of the throw.
    local at_wall = t.ix ~= nil and dist(x, y, z, t.ix, t.iy, t.iz) < 0.6
    local slow = moved < t.sp * 0.5 and (since > 0.12 or at_wall) and (t.sp > 5 or at_wall or moved < 0.3)
    t.slow = if slow then (t.slow or 0) + 1 else 0
    if t.slow == 1 then
        t.slow_at = now()
    end
    if slow and not at_wall and (t.slow :: number) < 2 then
        push_launch(t) -- one slow frame is the game stuttering, or a bullet that hit it: on it goes
    elseif slow then
        if not at_wall then
            -- The look ahead is a thin line and the weapon isn't: it may have caught an edge or a pole. Look beside it too.
            local before, flat = t.impacts, math.max(0.01, math.sqrt(t.dx * t.dx + t.dy * t.dy))
            local sx, sy = -t.dy / flat * 0.15, t.dx / flat * 0.15
            for _, o in { { 0, 0, 0 }, { sx, sy, 0 }, { -sx, -sy, 0 }, { 0, 0, 0.15 }, { 0, 0, -0.15 } } do
                if t.impacts == before then
                    look_ahead(t, t.x + o[1], t.y + o[2], t.z + o[3], 1.2)
                end
            end
            if t.impacts == before and ((t.slow :: number) < 4 or now() - (t.slow_at or 0) < 0.07) then
                push_launch(t) -- nothing there: only if it stays slow did something stop it
                return
            end
            if t.through then
                return
            end
            if t.impacts == before then
                t.ix = nil -- it bounces straight back
                sound(t.h, t.weapon)
                note("it hit something the look ahead didn't see")
            end
        end
        note(string.format("stopped after %.1f m at %.0f m/s", t.gone, t.sp))
        bounce(t)
    elseif slides(t, x, y, z) then
        note(string.format("glanced off after %.1f m", t.gone))
        bounce(t)
    elseif since > 8 then
        end_straight(t)
    else
        if t.gone > t.reach then
            bend(t, dt)
        elseif t.arc then -- the arc: falling from the start, without slowing down (it left slower already)
            t.vz -= t.arc * dt
            local sp = math.sqrt(t.vx * t.vx + t.vy * t.vy + t.vz * t.vz)
            if sp > 0.5 then
                t.sp, t.dx, t.dy, t.dz = sp, t.vx / sp, t.vy / sp, t.vz / sp
            end
        elseif t.tire > 0 and t.gone > 8 then -- still straight, but losing speed already
            local keep = math.exp(-0.4 * t.tire * dt)
            t.sp, t.vx, t.vy, t.vz = t.sp * keep, t.vx * keep, t.vy * keep, t.vz * keep
        end
        look_ahead(t, x, y, z, t.sp * dt * 2 + 0.35)
        push_launch(t)
    end
end

-- Let go: the weapon leaves the hand and flies to where you aim right now.
local function release(ped: string, weapon: number, w: Windup?)
    local px, py, pz = coords(ped)
    if not px or held_weapon(ped) ~= weapon then
        return
    end
    -- How far through its clip the throw is, read while the weapon is still in the hand: the follow-through may need it.
    local clip_at = if w and w.playing then call("ENTITY::GET_ENTITY_ANIM_CURRENT_TIME", "h,u32,u32->f32", ped, vise.joaat(w.dict), vise.joaat(w.clip)) else nil
    local tx, ty, tz, aimed = aim_point(ped, px, py, pz)
    if not tx then
        return
    end
    local lead = 0
    if aimed then -- someone driving past is further on by the time it gets there
        local mover = if in_vehicle(aimed) then call("PED::GET_VEHICLE_PED_IS_USING", "h,b->h", aimed, false) else aimed
        local vx, vy, vz = call("ENTITY::GET_ENTITY_VELOCITY", "h,i32->v3", if exists(mover) then mover else aimed, -1)
        if type(vx) == "number" and vx * vx + vy * vy + vz * vz > 4 then
            local ax, ay, az = tx, ty, tz
            -- Where they and the weapon are at the same time: |way + v * s| = speed * s.
            local wx, wy, wz = ax - px, ay - py, az - pz
            local b, c = wx * vx + wy * vy + wz * vz, wx * wx + wy * wy + wz * wz
            local s, sp = 0, launch_speed(weapon)
            local v0 = sp
            local k = if in_vehicle(aimed) then 0.4 * (if SMALL[weapon] then 0 else HEFT[weapon] or 0.4) * cfg.tire else 0 -- an arc doesn't slow down
            for _ = 1, 4 do
                local a = sp * sp - (vx * vx + vy * vy + vz * vz)
                local root = b * b + a * c
                s = if a > 1 and root >= 0 then math.clamp((b + math.sqrt(root)) / a, 0, 2) else 0 -- someone faster than the weapon: aimed at as they are
                local slowing = s - 8 / v0
                if k == 0 or slowing <= 0 then
                    break
                end
                sp = (8 + v0 * (1 - math.exp(-k * slowing)) / k) / s -- on average, a heavy one gets slower on the way
            end
            tx, ty, tz = ax + vx * s, ay + vy * s, az + vz * s
            lead = dist(ax, ay, az, tx, ty, tz)
        end
    end
    local yours = is_yours(weapon)
    local had = carried(ped)
    local h: any, kept = nil, false
    local id: string? = nil
    if yours then
        id = if state.no_aside then nil else id_of(ped, weapon)
        -- Takes the object out of your hand and leaves the weapon in your inventory, with everything fitted to it
        -- (read in the game's code: dropping goes the same way, plus a step that removes it from there).
        h = call("WEAPON::GET_WEAPON_OBJECT_FROM_PED", "h->h", ped)
        kept = exists(h) and call("ENTITY::IS_ENTITY_ATTACHED", "h->b", h) ~= true
        if kept then
            put_away(ped)
        else
            note("the object didn't come out of the hand: dropped instead")
        end
    end
    if not kept then
        h = call("WEAPON::MAKE_PED_DROP_WEAPON", "h,b,i32,b,b->h", ped, true, 0, false, false)
    end
    if not valid(h) then
        say("The game won't let go of this weapon")
        note("no object from dropping " .. name_of(weapon))
        return
    end
    local t: Thrown = {
        h = h, ped = ped, weapon = weapon, at = now(), landed = false, launched = nil, pushes = 0, hit = false, kept = kept, id = if kept then id else nil,
        vx = 0, vy = 0, vz = 0, sp = 0, dx = 0, dy = 0, dz = 0, straight = false, gone = 0, reach = 0,
        touches = 0, vzp = 0, passing = {}, impacts = 0, ix = nil, iy = 0, iz = 0, nx = 0, ny = 0, nz = 0,
        x = px, y = py, z = pz, tx = tx, ty = ty, tz = tz, speed = 0, rest = 0, target = aimed,
    }
    table.insert(state.thrown, t)
    if w and w.cast and w.cast.palm then
        local palm = w.cast.palm
        t.palm = palm
        w.hx,w.hy,w.hz = palm[1],palm[2],palm[3]
    elseif w and w.toss and w.hx then
        t.palm={w.hx,w.hy,w.hz}
    end
    if #state.thrown > MAX_TRACKED then
        table.remove(state.thrown, 1) -- it stays in the world, the script only stops watching it
    end
    state.last = weapon
    returned = nil
    watch(weapon, false)
    kit = { at = now(), thrown = weapon, had = had }
    if not kept then
        add_away(weapon)
    end
    if yours then
        make_owed(t)
    else
        save_lists()
    end
    -- Often it is in the world at once: then it flies on from the hand without a pause.
    local deferred=Grip.defer(t)
    local off = if deferred then ", waiting for drop placement" else ""
    if not deferred and exists(h) then
        local x, y, z = coords(h)
        if x then
            -- A dropped weapon can be relocated by the game. Only correct a
            -- detached slide throw with a valid, nearby palm measurement.
            if w and w.toss and w.hx and dist(px,py,pz,w.hx,w.hy,w.hz) < 1.65
                and dist(x,y,z,w.hx,w.hy,w.hz) > 0.32 and call("ENTITY::IS_ENTITY_ATTACHED", "h->b", h) == false then
                call("ENTITY::SET_ENTITY_COORDS_NO_OFFSET", "h,v3,b,b,b,f32->", h, w.hx, w.hy, w.hz, false, false, false, 0.0)
                local nx, ny, nz = coords(h)
                if nx then x,y,z = nx,ny,nz end
            end
            x,y,z = Grip.origin(ped,t,x,y,z)
            launch(ped, t, x, y, z)
            -- The sounds of what is in the way, so they are loaded when it gets there.
            local hit, _, _, _, _, _, ent, material = probe(x, y, z, x + t.dx * 40, y + t.dy * 40, z + t.dz * 40, t.h, 4)
            if hit then
                surface_sound(surface_at(material, ent), 0, 0, 0, false)
            end
            look_ahead(t, x, y, z, t.sp / 30 + 0.35)
            if w and w.hx then
                off = string.format(", %.2f m from the hand", dist(x, y, z, w.hx, w.hy, w.hz))
            end
        end
    end
    -- The throw's clip plays on through the follow-through; it is not stopped here.
    if w and w.playing and not w.toss then
        local dx, dy, dz = if t.launched then t.dx else w.dx, if t.launched then t.dy else w.dy, if t.launched then t.dz else 0
        local flat = math.sqrt(dx * dx + dy * dy)
        if flat < 0.2 then
            dx, dy, dz, flat = w.dx, w.dy, 0, 1
        end
        local f: any = { owner = ped, dx = dx / flat, dy = dy / flat, way = { flat, 0, dz }, at = now(),
            duration = math.clamp(0.75 / cfg.anim_rate, 0.30, 0.60), dict = w.dict, clip = w.clip, opts = w.opts or {},
            since = math.max(0.05, t.at - w.at), seen = {}, hand = {}, miss = 0, n = 0 }
        if type(clip_at) == "number" and clip_at > 0.05 and clip_at < 0.95 then
            f.phase = clip_at
        end
        local c = w.cast
        if c and c.offset then -- the overhand grip led the hand: it goes on leading it, from where it let go
            local o = c.offset
            f.start = { o[1] * f.dx + o[2] * f.dy, o[1] * f.dy - o[2] * f.dx, o[3] }
        end
        Grip.following = f
        Grip.follow(ped)
        note(string.format("release: clip %s of the way through after %.2f s; %s",
            if f.phase then string.format("%.2f", f.phase) else tostring(clip_at), f.since,
            if c and c.offset then string.format("palm %.2f m from the head, %.2f m ahead of the shoulder, backswing after drive %.2f m", c.height, c.ahead, c.reversal or 0) else "the clip's own arm"))
    end
    note(string.format("threw %s (%s), %.0f m to the aim point%s%s", name_of(weapon), if kept then "yours" .. (if id then "" else ", no id for it") elseif yours then "yours" else "not yours",
        dist(px, py, pz, tx, ty, tz), if aimed then (if in_vehicle(aimed) then ", at someone in or on a vehicle" else ", at someone")
            .. (if lead > 0 then string.format(", %.1f m ahead of them", lead) else "") else "", off))
    local names = {}
    for _, c in had do
        table.insert(names, name_of(c))
    end
    note("you carried: " .. table.concat(names, ", "))
    if w and #w.path > 0 then
        note("arm, cm ahead of you each frame: " .. table.concat(w.path, " "))
    end
end

local function style_of(ped: string): (string, string)
    local s = STYLES[cfg.style] or STYLES[1]
    if s.female and call("PED::IS_PED_MALE", "h->b", ped) == false then
        return s.female, s.clip
    end
    return s.dict, s.clip
end

-- The sports clip supplies the swing. Keep the fingers around the gun until the existing release test fires.
if vise.events and vise.events.on then
    vise.events.on("slide:grip", function(gun: any)
        Grip.slideGun = if type(gun) == "number" then gun else 0
        Grip.expires = now() + 3
    end)
    -- Slide says when its whip gets to the point of letting go: it goes by the game's time, this script by the clock less
    -- slow motion, and the two drift apart in Focus. It says first that it guides the arm (slide:toss_taken, at once);
    -- without that the throw goes after toss, as before, and with it but no word after toss + 0.4 s.
    vise.events.on("slide:toss_taken", function(gun: any)
        Grip.taken = gun
    end)
    vise.events.on("slide:let_go", function(gun: any)
        local w = windup
        if w and w.toss and w.weapon == gun then
            w.let_go = true
        end
    end)
end

-- true: a throw takes the arms; false: given back; { released = true, gun = ... }: given back, the weapon has just left the
-- hand (Slide follows through then: the game may say for some frames that the gun is still in your hand).
function Grip.signal(active: any)
    if vise.events and vise.events.emit then
        pcall(vise.events.emit, "weapon_throw:windup", active)
    end
end

function Grip.open(w: Windup)
    if w.grip and exists(w.owner) then
        -- The fingers open as the weapon leaves them. A stop takes the rate, 1 / seconds: 0.065 here held them shut for
        -- most of a second after the throw.
        anim("stop", w.owner, Grip.dict, Grip.clip, 1 / 0.065)
    end
    w.grip = nil
end
function Grip.finish()
    local w = windup
    if w then
        windup = nil
        Grip.open(w)
        Grip.signal(false)
    end
end

-- Start the finger clip only after the primary swing is visible. The slide
-- needs the primary slot itself, so a low throw uses only the arms swing.
function Grip.close(w: Windup, since: number)
    if not w.layered or not w.seen or w.checkedGrip then return end
    if w.grip == nil then
        local r = anim("play", w.owner, Grip.dict, Grip.clip, {
            weight = 0.98, loop = true, blend_in = 0.055, blend_out = 0.065,
            filter = "rightarm_nospine_filter", secondary_flags = 1,
            duration_ms = math.ceil(1000 * math.max(SWING_MAX_S, cfg.let_go) / cfg.anim_rate) + 250,
        })
        w.grip = type(r) == "table" and (r.status == "playing" or r.status == "queued")
        if not w.grip then log_once("throw grip unavailable") end
    elseif w.grip and since >= 0.13 then
        w.checkedGrip = true
        local swing = call("ENTITY::IS_ENTITY_PLAYING_ANIM", "h,u32,u32,i32->b", w.owner, vise.joaat(w.dict), vise.joaat(w.clip), 3)
        local grip = call("ENTITY::IS_ENTITY_PLAYING_ANIM", "h,u32,u32,i32->b", w.owner, vise.joaat(Grip.dict), vise.joaat(Grip.clip), 3)
        note("throw grip " .. tostring(grip) .. ", primary swing " .. tostring(swing))
        if swing == false then Grip.open(w) end -- never rewind the throw
    end
end
local function start_throw(ped: string)
    local weapon = held_weapon(ped)
    if weapon == 0 or weapon == UNARMED then
        return
    end
    if NOT_OURS[weapon] or call("WEAPON::_IS_WEAPON_THROWABLE", "u32->b", weapon) == true then
        return -- knives, grenades, balls: the game has its own way with those
    end
    local o = owed_for(weapon)
    if o and o.kept then
        NotYet.show(weapon)
        return
    end
    local list = sounds_of(weapon)
    if list and #TONES[cfg.tone].parts > 0 then
        open_list(list) -- loaded by the time it hits something
        if cfg.surface then
            open_list(STONE.hit)
        end
    end
    if not cfg.anim or not vise.anim then
        local _, way = camera_angles()
        Dent.face(ped, -math.sin(way), math.cos(way), 9)
        release(ped, weapon, nil)
        return
    end
    Dent.prepare(ped)
    local dict, clip = style_of(ped)
    local _, rz = camera_angles()
    local firearm = GUN_SOUNDS[weapon] ~= nil and call("WEAPON::GET_WEAPONTYPE_GROUP", "u32->u32", weapon) ~= vise.joaat("GROUP_MELEE")
    if firearm and anim("has_dict_loaded", Grip.dict) ~= true then
        anim("request_dict", Grip.dict)
    end
    local toss = nil
    if firearm and weapon == Grip.slideGun and now() < Grip.expires and vise.events and vise.events.emit then
        local duration = (if cfg.let_go > 0 then cfg.let_go else 0.86) / cfg.anim_rate
        Grip.taken = nil
        local ok, count = pcall(vise.events.emit, "weapon_throw:windup", { gun = weapon, duration = duration })
        if ok and type(count) == "number" and count > 0 then
            toss = duration
            Grip.slideGun = 0
        end
    end
    if not toss then Grip.signal(true) end
    windup = {
        owner = ped, firearm = firearm, toss = toss, led = toss ~= nil and Grip.taken == weapon,
        weapon = weapon, at = now(), playing = false, dict = dict, clip = clip, dx = -math.sin(rz), dy = math.cos(rz),
        f = nil, low = 9, vmax = 0, path = {}, hx = nil, hy = 0, hz = 0,
    }
end

-- The weapon in your hand shows what the arm does: back, then forward. Let go as it passes your body on the way
-- forward: the game's sports clips carry it on along the ball's path, 4.6 m ahead of the hand (seen 19 Dec).
local function arm_let_go(ped: string, w: Windup, dt: number): boolean
    local e = call("WEAPON::GET_CURRENT_PED_WEAPON_ENTITY_INDEX", "h,i32->h", ped, 0)
    local px, py = coords(ped)
    if not px or not exists(e) then
        return false
    end
    local x, y, z = coords(e)
    if not x then
        return false
    end
    w.hx, w.hy, w.hz = x, y, z
    local f = (x - px) * w.dx + (y - py) * w.dy
    table.insert(w.path, tostring(math.floor(f * 100 + 0.5)))
    local before = w.f
    w.f = f
    w.low = math.min(w.low, f)
    if not before or now() - w.at < SWING_FROM_S / cfg.anim_rate then
        return false -- the arm is still on its way back; whatever it does before that is aiming or running
    end
    local v = (f - before) / math.max(dt, 0.001)
    w.vmax = math.max(w.vmax, v)
    local fast = 3.3 * cfg.anim_rate -- m/s: a throw reaches 10 and more at the usual 1.8, a running arm 4
    if v > fast and f > math.max(0.15, w.low + 0.25) then
        return true
    end
    return w.vmax > fast and v < w.vmax * 0.85 -- it was faster a moment ago: the swing is over
end

-- You turn to where you throw, or the weapon would fly past your own body. Returns how far you are from facing it.
function Dent.face(ped: string, dx: number, dy: number, most: number): number
    local fx, fy = call("ENTITY::GET_ENTITY_FORWARD_VECTOR", "h->v3", ped)
    local h = call("ENTITY::GET_ENTITY_HEADING", "h->f32", ped)
    if type(fx) ~= "number" or type(h) ~= "number" or fx * fx + fy * fy < 0.01 then
        return 0
    end
    local function short(a: number): number
        return (a + math.pi) % (2 * math.pi) - math.pi
    end
    local is = math.atan2(-fx, fy)
    local off = short(math.atan2(-dx, dy) - is)
    local unit = if math.abs(short(h - is)) < 0.1 then 1 elseif math.abs(short(math.rad(h) - is)) < 0.1 then 180 / math.pi else 0
    if math.abs(off) > 0.05 and unit > 0 then
        local step = math.clamp(off, -most, most)
        call("ENTITY::SET_ENTITY_HEADING", "h,f32->", ped, h + step * unit)
        off -= step
    end
    return math.abs(off)
end

local function update_windup(ped: string, dt: number)
    local w = windup
    if not w then
        return
    end
    if w.owner ~= ped or held_weapon(ped) ~= w.weapon then
        Grip.finish()
        return
    end
    if w.toss then
        -- Slide is already guiding the hand. Starting a sports clip here
        -- replaces its grip and brings the rifle across the character's face.
        if w.let_go or now() - w.at >= w.toss + (if w.led then 0.4 else 0) then
            w.hx, w.hy, w.hz = bone_at(ped, Grip.hand)
            windup = nil -- Grip.finish(), but Slide is told only after the throw: whether it left the hand
            Grip.open(w)
            note(string.format("slide sidearm release after %.2f s (%s), palm sampled %s", now() - w.at,
                if w.let_go then "when Slide's whip got there" elseif w.led then "Slide said nothing" else "Slide doesn't guide this one",
                tostring(w.hx ~= nil)))
            local before = kit
            release(ped, w.weapon, w)
            local thrown = kit ~= nil and kit ~= before and kit.thrown == w.weapon
            Grip.signal(if thrown then { released = true, gun = w.weapon } else false)
        end
        return
    end
    local off = Dent.face(ped, w.dx, w.dy, math.min(10, 3 + 60*(now()-w.at)) * dt)
    if not w.off then
        w.off = off
    end
    if not w.playing then
        if anim("has_dict_loaded", w.dict) == true then
            local _, _, pz = coords(ped)
            local hx, _, hz = bone_at(ped, HIPS)
            w.down = not w.plain and pz ~= nil and hx ~= nil and hz < pz - 0.4
            w.overhand = w.firearm and not w.down and not w.plain and cfg.style <= 2 and cfg.let_go == 0
            w.layered = w.firearm and not w.down and not w.plain and anim("has_dict_loaded", Grip.dict) == true
            local upper = if w.down then nil else true -- that one would stand you up
            w.opts = {
                upper_body = upper, secondary = if w.layered then nil else upper, filter = if upper then nil else "botharms_nospine_filter", blend_in = if w.layered then 0.13 else 0.08, blend_out = 0.2, rate = cfg.anim_rate,
                secondary_flags = if w.plain or w.layered then nil else 1, -- the game's second place: on top of what your body does
            }
            local r = anim("play", ped, w.dict, w.clip, table.clone(w.opts)) -- kept: the follow-through may start it again
            local status = if type(r) == "table" then r.status else "none"
            log_once("animation " .. w.dict .. ": " .. tostring(status))
            if status == "playing" or status == "queued" then
                w.playing, w.at = true, now()
                return
            end
        elseif now() - w.at < LOAD_WAIT_S and anim("request_dict", w.dict) ~= nil then
            return
        else
            log_once("animation " .. w.dict .. ": not loaded in time")
        end
        Grip.finish()
        release(ped, w.weapon, nil) -- no animation, but the throw still happens
        return
    end
    local since = now() - w.at
    if not w.seen and not w.plain then
        w.seen = call("ENTITY::IS_ENTITY_PLAYING_ANIM", "h,u32,u32,i32->b", ped, vise.joaat(w.dict), vise.joaat(w.clip), 3) == true
        if not w.seen and since > 0.12 then
            log_once("the arm's move didn't start on top of the body's")
            w.plain, w.playing, w.path, w.f, w.low, w.vmax = true, false, {}, nil, 9, 0
            return
        end
    end
    local swung = arm_let_go(ped, w, dt)
    local high = Grip.sweep(ped,w,since*cfg.anim_rate)
    local longest = if #w.path > 0 then SWING_MAX_S else BLIND_MAX_S
    local go = if cfg.let_go > 0 then since >= cfg.let_go / cfg.anim_rate else swung or since >= longest / cfg.anim_rate
    if high ~= nil then
        go = high or since*cfg.anim_rate >= 1.06
    end
    local turns = since < 0.35 or off < (w.off or 0) - 0.15 -- something else may hold your body: no use to wait then
    if go and off > 0.6 and since < 0.8 and turns then
        go = false -- not facing it yet
    end
    if go then
        Grip.finish()
        note(string.format("let go after %.2f s (%s), arm up to %.1f m/s%s", since,
            (if cfg.let_go > 0 then "your setting" elseif high then "palm above head" elseif swung then "the arm swung" else "the arm didn't swing") .. (if w.down then ", arms only" else ""), w.vmax,
            if (w.off or 0) > 0.6 then string.format(", you faced %.0f degrees away at first, %.0f now", math.deg(w.off or 0), math.deg(off)) else ""))
        release(ped, w.weapon, w)
    else
        Grip.close(w, since)
    end
end

-- ---- flight, hit and landing ---------------------------------------------------------------------

-- Everyone it could hit: the game's list around you, whoever you aimed at, and whoever is nearest to it now.
local function people_near(ped: string, t: Thrown, x: number, y: number, z: number): { string }
    local people, seen = t.people, {}
    if not people or now() - (t.people_at or 0) > PEOPLE_S then
        people = {}
        local function add(h: any)
            if type(h) == "string" and not seen[h] then
                seen[h] = true
                if can_hit(ped, h) then
                    table.insert(people, h)
                end
            end
        end
        add(t.target)
        for _, h in t.riders or {} do
            add(h)
        end
        for _, h in listed_peds(ped) do
            add(h)
        end
        local out = buffer.create(16)
        if call("PED::GET_CLOSEST_PED", "v3,f32,b,b,buf,b,b,b,b->b", x, y, z, 6.0, true, true, out, false, false, false, false) == true then
            add(buffer.readstring(out, 0, 16))
        end
        t.people, t.people_at = people, now()
    end
    return people
end

Body.cold = {} -- who is knocked out for good; the same list as further down

function Body.lies(who: string): boolean
    return Body.cold[who] ~= nil or dead(who) or call("PED::IS_PED_RAGDOLL", "h->b", who) == true
end

-- Where a straight way from a to b comes closest to somebody's body as it really is, standing or lying: how far off, the
-- spot on the body, how far along the way (0 to 1), and whether that spot is the head.
Body.BONES = { HEAD, CHEST, HIPS, KNEE, part_id("SKEL_L_Foot"), HIPS, part_id("SKEL_R_Calf"), part_id("SKEL_R_Foot") }
function Body.near(who: string, ax: number, ay: number, az: number, bx: number, by: number, bz: number): (number?, number, number, number, number, boolean)
    local sx, sy, sz = bx - ax, by - ay, bz - az
    local len2 = math.max(sx * sx + sy * sy + sz * sz, 0.0001)
    local best, ox, oy, oz, along, head = nil :: number?, 0, 0, 0, 1, false
    local lx: number?, ly, lz, found = nil, 0, 0, 0
    for i, bone in Body.BONES do
        local x, y, z = bone_at(who, bone)
        if x then
            for j = if lx then 1 else 3, 3 do -- three spots from the last bone to this one
                local px, py, pz = x, y, z
                if lx and j < 3 then
                    px, py, pz = lx + (x - lx) * j / 3, ly + (y - ly) * j / 3, lz + (z - lz) * j / 3
                end
                local k = math.clamp(((px - ax) * sx + (py - ay) * sy + (pz - az) * sz) / len2, 0, 1)
                local d = dist(px, py, pz, ax + sx * k, ay + sy * k, az + sz * k)
                if not best or d < best then
                    best, ox, oy, oz, along, head = d, px, py, pz, k, i == 1
                end
            end
            lx, ly, lz, found = x, y, z, found + 1
        end
    end
    if found < 3 then -- too little to go by (an animal, say): as if they stood there
        local x, y, z = coords(who)
        for i = if x then 1 else 4, 3 do
            local pz = z + 0.65 * (2 - i)
            local k = math.clamp(((x - ax) * sx + (y - ay) * sy + (pz - az) * sz) / len2, 0, 1)
            local d = dist(x, y, pz, ax + sx * k, ay + sy * k, az + sz * k)
            if not best or d < best then
                best, ox, oy, oz, along, head = d, x, y, pz, k, i == 1
            end
        end
    end
    return best, ox, oy, oz, along, head
end

-- It hits them: put right where it touches the body. At 31 m/s it is up to a metre short of it or past it in the one picture
-- and the next, and would drop in the air there. Returns whether it is the head.
function Body.touch(t: Thrown, who: string, x: number, y: number, z: number): boolean
    local gap, bx, by, bz, k, head = Body.near(who, x - t.dx * 2, y - t.dy * 2, z - t.dz * 2, x + t.dx * 2, y + t.dy * 2, z + t.dz * 2)
    local m = t.meet
    if m and m.lies and t.lx then
        gap, bx, by, bz, head = 0, t.lx, t.ly, t.lz, false -- the look ahead saw the very spot
    end
    if not gap then
        return false
    end
    local tx, ty, tz = bx - t.dx * 0.18, by - t.dy * 0.18, bz - t.dz * 0.18
    if not (m and m.lies) and gap > 0.02 then -- on the side it came past
        local k4 = k * 4 - 2
        local out = math.min(gap, 0.15) / gap
        tx += (x + t.dx * k4 - bx) * out
        ty += (y + t.dy * k4 - by) * out
        tz += (z + t.dz * k4 - bz) * out
    end
    local far = dist(tx, ty, tz, x, y, z)
    if far > 0.1 and far < 2.5 then
        call("ENTITY::SET_ENTITY_COORDS_NO_OFFSET", "h,v3,b,b,b,f32->", t.h, tx, ty, tz, false, false, false, 0.0)
    end
    note(string.format("its path came %.2f m from the body (%s), put there: %.2f m", gap, if m and m.lies then "lying" elseif head then "the head" else "not the head", far))
    return head and gap < 0.45
end

-- Someone within reach of the path from the last frame's spot to this one's.
-- Also how far from them it is, and if it is past them already.
local function find_hit(ped: string, t: Thrown, x: number, y: number, z: number): (string?, number, boolean)
    local best, best_d, past = nil, 99.0, false
    local sx, sy, sz = x - t.x, y - t.y, z - t.z
    local len2 = sx * sx + sy * sy + sz * sz
    for _, who in people_near(ped, t, x, y, z) do
        local qx, qy, qz = coords(who)
        if qx then
            local k = if len2 > 0.0001 then math.clamp(((qx - t.x) * sx + (qy - t.y) * sy + (qz - t.z) * sz) / len2, 0, 1) else 1
            local far = dist(t.x + sx * k, t.y + sy * k, t.z + sz * k, qx, qy, qz)
            t.closest = math.min(t.closest or 99, far)
            if far < 2.2 then
                if not t.passing[who] then -- bumping into each other would fling both: the push is up to strike()
                    t.passing[who] = true
                    call("ENTITY::SET_ENTITY_NO_COLLISION_ENTITY", "h,h,b->", t.h, who, false)
                end
                local gap, _, _, _, along = Body.near(who, t.x, t.y, t.z, x, y, z)
                local reach = if who == t.target then AIMED_REACH_M else REACH_M
                if Body.lies(who) then
                    reach *= 0.6 -- flat on the ground: it flies over them
                end
                if gap and gap <= reach * cfg.reach and gap < best_d and exposed(t.x, t.y, t.z, t.h, who) then
                    best, best_d, past = who, gap, along < 1
                end
            end
        end
    end
    return best, best_d, past
end

-- How far past the middle of the head the weapon flies, on a straight line from the last frame's spot to this one's.
local function head_miss(t: Thrown, who: string, x: number, y: number, z: number): number?
    local hx, hy, hz = bone_at(who, HEAD)
    if not hx then
        return nil
    end
    local dx, dy, dz = x - t.x, y - t.y, z - t.z
    local long = math.sqrt(dx * dx + dy * dy + dz * dz)
    if t.straight or long < 0.05 then
        dx, dy, dz = t.dx, t.dy, t.dz
    else
        dx, dy, dz = dx / long, dy / long, dz / long
    end
    local k = (hx - x) * dx + (hy - y) * dy + (hz - z) * dz
    return dist(hx, hy, hz, x + dx * k, y + dy * k, z + dz * k)
end

-- The game's own request to let someone's body go: what kind, then the shortest and longest time in milliseconds
-- (read in the game's code, 0x144BE4600). "relax": limp. "script": they fight to stay on their feet. They get up by
-- themselves. False when the game refuses.
local function let_go_of(who: string, kind: string, ms: number): boolean
    local ask = buffer.create(128)
    buffer.writeu32(ask, 0, vise.joaat(kind))
    buffer.writei32(ask, 4, math.floor(ms))
    buffer.writei32(ask, 8, math.floor(ms * 1.2))
    if kind == "script" then
        buffer.writeu32(ask, 12, 0xAEF795DB) -- which behaviour: the usual one
    end
    return call("PED::_REQUEST_RAGDOLL_FOR_PED", "h,buf->b", who, ask) == true
end

-- A small weapon to the body: they flinch (the game's own movement for a hit to the body) and stay on their feet.
-- For a moment they can't fall at all, or the weapon bumping into them could still tip them over.
local steady: { [string]: number } = {}
local stood: { { who: string, at: number } } = {}

local function flinch(who: string, x: number?, y: number, z: number): string
    if dead(who) then
        return "dies"
    elseif call("PED::IS_PED_RAGDOLL", "h->b", who) == true then
        return "was falling already"
    end
    call("PED::SET_PED_CAN_RAGDOLL", "h,b->", who, false)
    steady[who] = now() + Soft.STEADY
    if x then
        call("PED::_TRIGGER_PED_FLINCH_AT_COORD", "h,v3,i32->", who, x, y, z, 3) -- 3: the body
    end
    table.insert(stood, { who = who, at = now() })
    return "flinches"
end

function Soft.update_steady()
    for who, till in steady do
        local here = exists(who)
        if not here or now() > till or dead(who) then
            steady[who] = nil
            if here then
                call("PED::SET_PED_CAN_RAGDOLL", "h,b->", who, true)
            end
        end
    end
    for i = #stood, 1, -1 do
        local o = stood[i]
        if now() - o.at > 1.2 then
            table.remove(stood, i)
            if exists(o.who) then
                note("after 1.2 s: " .. (if dead(o.who) then "dead" elseif call("PED::IS_PED_RAGDOLL", "h->b", o.who) == true then "fell after all" else "still on their feet"))
            end
        end
    end
end

-- Knocked out for good: the game's own knockout, which leaves them 10 health. Its number is how much longer than usual
-- they lie there, in ms (read in the game's code, 0x1446952F0; the switch after it only picks another pose).
local KO_MS = 600000
local cold: { [string]: { at: number, tries: number, told: boolean } } = Body.cold

local function knock_out(who: string)
    local c = cold[who] or { at = 0, tries = 0, told = false }
    c.at, c.tries = now(), c.tries + 1
    cold[who] = c
    call("TASK::TASK_KNOCKED_OUT", "h,i32,b->", who, KO_MS, false)
end

function Soft.update_cold()
    for who, c in cold do
        if not exists(who) then
            cold[who] = nil
        elseif dead(who) then
            if not c.told then
                note("knocked out: dead after all")
            end
            cold[who] = nil
        elseif now() - c.at > 4 then
            local _, _, hz = bone_at(who, HEAD)
            local _, _, z = coords(who)
            local up = call("PED::IS_PED_RAGDOLL", "h->b", who) ~= true and hz and z and hz - z > 0.4
            if up and c.tries < 3 then
                note("knocked out, but got up: again")
                knock_out(who)
            elseif up then
                note("knocked out, but got up")
                cold[who] = nil
            else
                if not c.told then
                    c.told = true
                    note(string.format("knocked out: still down after %.0f s, health %d", now() - c.at, health(who)))
                end
                c.at = now()
            end
        end
    end
end

function Soft.new_fall(who: string, left: number, dx: number, dy: number): Fall
    local x, y = coords(who)
    local hx, _, hz = bone_at(who, HEAD)
    local px, py = bone_at(who, HIPS)
    return {
        who = who, at = now(), hp = left, limp = true, watch = false, pushed = 0, fastest = 0, told = false, rider = false, again = false,
        dx = dx, dy = dy, push = 0, parts = {}, goal = 0, push_s = 0, stiff = false, try_at = 0,
        fate = "up", limp_at = nil, lie = cfg.down, nap = false, wakes = 0, stumbles = false, hips = if px then px * dx + py * dy else nil, x = x or 0, y = y, hz = if hx then hz else nil,
    }
end

-- True if they were down already: pushed again, and their time starts again.
function Soft.add_fall(f: Fall): boolean
    for i, o in falls do
        if o.who == f.who then
            f.hz = o.hz or f.hz
            if f.fate == "up" and o.fate ~= "" then
                f.fate = o.fate -- what the first hit did still comes
            end
            if o.nap and f.fate ~= "dead" and f.fate ~= "out" then
                f.nap, f.lie = true, math.max(f.lie, o.lie - (now() - o.at))
            end
            falls[i] = f
            return true
        end
    end
    table.insert(falls, f)
    return false
end

-- What is pushed: which bone, how fast it should go (part of f.goal), how hard the first frame tries.
function Soft.add_parts(f: Fall, list: { { number } })
    for _, p in list do
        table.insert(f.parts, { bone = p[1], goal = f.goal * p[2], gain = p[3], x = nil, y = 0, at = 0, top = 0, was = 0, add = 0, idle = 0 })
    end
end

-- A small weapon to the body: they lose their balance for a moment (the game's own stumbling, with a light push to the
-- chest) and catch themselves. Half a second of it tipped one person in two over (19 Dec): this is shorter and lighter.
function Soft.stumble(who: string, left: number, x: number?, y: number, z: number, dx: number, dy: number): string
    if dead(who) then
        return "dies"
    elseif call("PED::IS_PED_RAGDOLL", "h->b", who) == true then
        return "was falling already"
    end
    local vx, vy = call("ENTITY::GET_ENTITY_VELOCITY", "h,i32->v3", who, -1)
    local running = type(vx) == "number" and math.sqrt(vx * vx + vy * vy) > Soft.RUNNING
    steady[who] = nil
    call("PED::SET_PED_CAN_RAGDOLL", "h,b->", who, true)
    local f = Soft.new_fall(who, left, dx, dy) -- where they stood, before anything moves
    if not let_go_of(who, "script", (if running then Soft.STUMBLE_RUN else Soft.STUMBLE) * 1000) then
        return flinch(who, x, y, z)
    end
    f.goal, f.push, f.push_s, f.stumbles = cfg.stumble, cfg.stumble, if running then Soft.STUMBLE_RUN else Soft.STUMBLE, true
    -- All of them at once, which takes a runner's speed away too; then the chest a bit more. The chest alone would tip
    -- them over.
    Soft.add_parts(f, { { CHEST, 1.05, 0.06 }, { HIPS, 1.0, 0.06 } })
    Soft.add_fall(f)
    return if running then "stumbles, was running" else "stumbles"
end

-- Somebody who just stands or walks there: the game's own moves for a punch to the body show it best (clips read in the
-- running game, 20 Dec). They only show in the game's second place, over what the person is doing. Nobody falls from them.
Soft.SET = "gameplay@melee@unarmed@hit_reacts@knockback"
Soft.MOVES = { -- by the side it came from
    front = { "hit_torso_front_medium_v1", "hit_torso_front_medium_knockback_v1" },
    back = { "hit_torso_back_stumble_v1", "hit_medium_torso_d2_back_impact_front_v1" },
    left = { "hit_turn_torso_d2_left_v1", "hit_from_front_torso_impact_left_heavy_v1" },
    right = { "hit_turn_torso_d2_right_v1", "hit_from_front_torso_impact_right_heavy_v1" },
}
Soft.reels = {} :: { any }

function Soft.reel(who: string, left: number, x: number?, y: number, z: number, dx: number, dy: number): string
    local function stumble(why: string): string
        note("no move for a punch: " .. why)
        return Soft.stumble(who, left, x, y, z, dx, dy)
    end
    for i = #Soft.reels, 1, -1 do
        if Soft.reels[i].who == who then
            table.remove(Soft.reels, i) -- again: the new one takes over
        end
    end
    local vx, vy = call("ENTITY::GET_ENTITY_VELOCITY", "h,i32->v3", who, -1)
    local _, _, hips = bone_at(who, HIPS)
    local _, _, knee = bone_at(who, KNEE)
    if not vise.anim or dead(who) or call("PED::IS_PED_RAGDOLL", "h->b", who) == true then
        return Soft.stumble(who, left, x, y, z, dx, dy)
    elseif type(vx) ~= "number" or math.sqrt(vx * vx + vy * vy) > Soft.RUNNING then
        return stumble("running")
    elseif not hips or not knee or hips - knee < 0.25 then
        return stumble("not standing")
    elseif anim("has_dict_loaded", Soft.SET) ~= true then
        anim("request_dict", Soft.SET)
        return stumble("not loaded yet")
    end
    local fx, fy = call("ENTITY::GET_ENTITY_FORWARD_VECTOR", "h->v3", who)
    if type(fx) ~= "number" then
        return stumble("no direction")
    end
    local along = dx * fx + dy * fy
    local from = if along < -0.6 then "front" elseif along > 0.6 then "back" elseif dx * fy - dy * fx < 0 then "right" else "left"
    local clip = Soft.MOVES[from][math.random(1, 2)]
    local r = anim("play", who, Soft.SET, clip, { blend_in = 0.05, blend_out = 0.3, secondary = true, secondary_flags = 1 })
    if type(r) ~= "table" or r.status == "unavailable" then
        return stumble("it can't be played")
    end
    local px, py = coords(who)
    table.insert(Soft.reels, { who = who, at = now(), clip = clip, from = from, left = left, x = x, y = y, z = z, dx = dx, dy = dy, px = px, py = py, far = 0 })
    return "reels, hit from the " .. from
end

function Soft.update_reels()
    for i = #Soft.reels, 1, -1 do
        local r = Soft.reels[i]
        local age = now() - r.at
        local over = not exists(r.who) or dead(r.who) or call("PED::IS_PED_RAGDOLL", "h->b", r.who) == true
        if not over then
            local shows = call("ENTITY::IS_ENTITY_PLAYING_ANIM", "h,u32,u32,i32->b", r.who, vise.joaat(Soft.SET), vise.joaat(r.clip), 3) == true
            local x, y = coords(r.who)
            if x and r.px then
                r.far = math.max(r.far, (x - r.px) * r.dx + (y - r.py) * r.dy)
            end
            if shows and not r.seen then
                r.seen = age
            elseif not shows and not r.seen and age > 0.15 then
                table.remove(Soft.reels, i)
                note("the move didn't show: " .. Soft.stumble(r.who, r.left, r.x, r.y, r.z, r.dx, r.dy))
                continue
            end
            local vx, vy = call("ENTITY::GET_ENTITY_VELOCITY", "h,i32->v3", r.who, -1)
            if shows and age > 0.7 and type(vx) == "number" and math.sqrt(vx * vx + vy * vy) > 1.5 then
                anim("stop", r.who, Soft.SET, r.clip, 0.25) -- they run off: no gliding
                over = true
            end
            over = over or age > 2.8 or r.seen ~= nil and not shows
        end
        if over then
            table.remove(Soft.reels, i)
            note(string.format("%s: shown after %.2f s, over after %.1f s, pushed back %.1f m", r.clip, r.seen or -1, age, r.far))
        end
    end
end

-- part: "head" (always down, head first) or "body" (down).
-- A push never tips a standing person, so they go limp first. If the game refuses, knocking them out does it too, but
-- that takes their health to 10: it is given back (less the weapon's damage), and they get up when their time is over.
function Soft.knock(who: string, left: number, dx: number, dy: number, part: string, rider: boolean, weapon: number, fate: string, lie: number): string
    steady[who] = nil
    call("PED::SET_PED_CAN_RAGDOLL", "h,b->", who, true)
    if rider then
        call("PED::KNOCK_PED_OFF_VEHICLE", "h->", who)
    end
    local gone = dead(who)
    -- Limp at once, the legs fold and they sit down where they stood. So after a hit to the head they stay on their legs
    -- for a moment (the game's own stumbling), while head, chest and hips are pushed back: then limp.
    local lying = call("PED::IS_PED_RAGDOLL", "h->b", who) == true or cold[who] ~= nil
    local stiff = part == "head" and not gone and not rider and not lying and let_go_of(who, "script", 700)
    local limp = gone or stiff or let_go_of(who, "relax", lie * 1000) or rider
    local f = Soft.new_fall(who, left, dx, dy)
    f.limp, f.watch, f.rider, f.stiff, f.fate = limp, not limp and left > 10 and (fate == "up" or fate == "nap"), rider, stiff, fate
    f.lie, f.nap = lie, fate == "nap"
    f.push = if rider then 0 elseif part == "body" then cfg.push * times(weapon, cfg.big_force) * 0.7 -- off a bike they keep its speed
        else cfg.head * times(weapon, cfg.big_force, 0.6) * 0.3 -- all of them: no faster than the hips are meant to go (it was 3/4: they flew 2 m)
    f.goal, f.push_s = cfg.head * times(weapon, cfg.big_force, 0.6), Soft.HOLD + 0.1 -- the head is light: not the full difference
    if part == "body" then
        f.goal, f.push_s = cfg.push * times(weapon, cfg.big_force), 0.25
    end
    -- The head snaps back first and takes the rest along: they fall backwards instead of sitting down.
    Soft.add_parts(f, if part == "head" then { { HEAD, 1.5, 0.05 }, { CHEST, 0.85, 0.1 }, { HIPS, 0.3, 0.06 } }
        elseif f.push > 0 then { { CHEST, 1.3, 0.1 }, { HIPS, 0.7, 0.06 } } else {})
    if Soft.add_fall(f) then
        return if gone then "dies" else "down again"
    end
    if not limp then
        call("TASK::TASK_KNOCKED_OUT", "h,i32,b->", who, 0, false)
    end
    return if gone then "dies" elseif rider then "off the bike" elseif limp then "goes limp" else "knocked out"
end

-- One part of the body, until it moves as fast as it should: a little in every frame, since nobody knows how much a
-- given force does to a limp body. The game multiplies the force by the person's weight (0x143C36D50).
function Soft.push_part(f: Fall, p: Part)
    if p.goal <= 0 then
        return
    end
    local x, y, z = bone_at(f.who, p.bone)
    if not x then
        return
    end
    -- Now and then a frame passes before the game has moved the body: it looks like standing still, and pushing again then
    -- gave it both pushes at once (5.8 m/s at the head where 3 was meant, 20 Dec).
    if p.x and (p.add > 0 or p.was > 0.3) and p.idle < 2 and math.abs(x - p.x) + math.abs(y - p.y) < 0.002 then
        p.idle += 1
        return
    end
    p.idle = 0
    local speed = 0
    if p.x and now() > p.at then
        speed = ((x - p.x) * f.dx + (y - p.y) * f.dy) / (now() - p.at)
        p.top = math.max(p.top, speed)
        if p == f.parts[1] then
            f.fastest = math.max(f.fastest, speed)
        end
        -- How much speed the last push gave: the next one is as strong as it takes, no more.
        local most = if p.bone == HEAD then 0.6 else 0.8
        local got = if p.add > 0 then (speed - p.was) / p.add else 0
        if got > 0.5 then
            p.gain = math.clamp(0.8 / got, p.gain * 0.25, math.min(p.gain * 2.5, most))
        elseif speed < p.goal * 0.5 then
            p.gain = math.min(p.gain * 1.3, most * 0.6)
        end
    end
    p.x, p.y, p.at, p.was, p.add = x, y, now(), speed, 0
    if speed < p.goal or speed > p.goal * 1.25 then -- too fast: held back
        local cx, cy, cz = coords(f.who)
        if cx then
            -- Where it pushes is counted from the middle of the person: at that part itself, a little above its middle.
            local add = math.max((p.goal - speed) * p.gain * (if speed > p.goal then 0.6 else 1), -p.goal)
            p.add = math.max(add, 0)
            call("ENTITY::APPLY_FORCE_TO_ENTITY", "h,i32,v3,v3,i32,b,b,b,b,b->", f.who, 1, f.dx * add, f.dy * add, 0.0,
                x - cx, y - cy, z - cz + 0.04, PART_OF[p.bone] or 0, false, false, true, false, true)
        end
    end
end

function Soft.trace(f: any)
    local age = now() - f.at
    if not LOG_DETAILS or age > 1.3 or f.traced then
        return
    end
    local hx, hy, hz = bone_at(f.who, HEAD)
    local px, py, pz = bone_at(f.who, HIPS)
    local vx, vy, vz = call("ENTITY::GET_ENTITY_VELOCITY", "h,i32->v3", f.who, -1)
    if not hx or not px or type(vx) ~= "number" then
        return
    end
    local h, p = hx * f.dx + hy * f.dy, px * f.dx + py * f.dy
    f.tr = f.tr or {}
    if f.tr_at and now() > f.tr_at and #f.tr < 45 then
        local dt, add = now() - f.tr_at, 0
        for _, q in f.parts do
            add += q.add
        end
        table.insert(f.tr, string.format("%d:%.1f/%.1f/%.1f%s%s%s", age * 1000, (h - f.tr_h) / dt, (p - f.tr_p) / dt, vx * f.dx + vy * f.dy,
            if vz > 0.3 then string.format("^%.1f", vz) else "", if f.limp_at then "" else "-", (if add > 0 then string.format("+%.1f", add) else "") .. (if (f.held or 0) > 0 then string.format("=%.1f", f.held) else "")))
    end
    for _, q in f.parts do
        q.add = if f.limp_at and now() - f.limp_at < f.push_s then q.add else 0
    end
    f.tr_at, f.tr_h, f.tr_p = now(), h, p
    if age > 0.9 then
        f.traced = true
        note("ms:head/hips/all, m/s away from you: " .. table.concat(f.tr, " "))
    end
end

function Soft.update_falls(ped: string)
    for i = #falls, 1, -1 do
        local f = falls[i]
        local age = now() - f.at
        if not exists(f.who) or (dead(f.who) and age > 1.5) then
            table.remove(falls, i)
        else
            local rag = call("PED::IS_PED_RAGDOLL", "h->b", f.who) == true
            if rag and not f.limp_at then
                f.limp_at = now()
            end
            Soft.trace(f)
            local soft = if f.limp_at then now() - f.limp_at else -1 -- everything else counts from here, not from the hit
            if f.rider and not f.again and age > 0.15 and not rag then
                f.again = true
                if in_vehicle(f.who) then
                    call("PED::KNOCK_PED_OFF_VEHICLE", "h->", f.who)
                end
                let_go_of(f.who, "relax", f.lie * 1000)
            elseif f.rider and f.again and not f.taken and age > 0.4 and in_vehicle(f.who) and not dead(f.who) then
                f.taken = true
                note("the game wouldn't let them fall off: taken off")
                call("TASK::CLEAR_PED_TASKS_IMMEDIATELY", "h,b,b->", f.who, false, false)
                let_go_of(f.who, "relax", f.lie * 1000)
            end
            if not f.stiff and not f.limp_at and not f.stumbles and not f.rider and f.limp and age > 0.05 and age < 1.2
                and now() - f.try_at > 0.06 and not dead(f.who) then
                f.try_at = now()
                let_go_of(f.who, "relax", f.lie * 1000) -- promised, but they still stand: asked again
            end
            if f.stiff and (soft > Soft.HOLD or (soft < 0 and age > 0.1)) and now() - f.try_at > 0.05 then
                f.try_at = now()
                if dead(f.who) or ((f.fate == "dead" or f.fate == "out") and soft > 0) then
                    f.stiff = false -- dying or the knockout lets them go by itself, right below
                elseif let_go_of(f.who, "relax", f.lie * 1000) then
                    f.stiff = false
                elseif age > 1.5 then
                    f.stiff = false
                    note("the game wouldn't let them go limp")
                end
            end
            -- Both come the moment they would go limp anyway. A second later (as it was) the body moved a second time.
            if f.fate == "dead" and not f.stiff and (soft >= 0 or age > 0.15) then
                f.fate = ""
                cold[f.who] = nil
                if not dead(f.who) then
                    set_health(f.who, 0, ped)
                    note("the hit killed them")
                end
            elseif f.fate == "out" and not f.stiff and (soft >= 0 or age > 0.3) and not in_vehicle(f.who) then
                f.fate = ""
                if not dead(f.who) then
                    f.limp = true -- they aren't helped up
                    knock_out(f.who)
                end
            end
            if f.nap and f.limp and soft > 1.5 and not rag and not dead(f.who) then
                if age < f.lie - 1.5 and f.wakes < 3 then
                    f.wakes += 1
                    let_go_of(f.who, "relax", (f.lie - age) * 1000) -- too early
                else
                    f.nap = false
                    note(string.format("out for a while: up again after %.0f s, meant to be %.0f%s", age, f.lie,
                        if f.wakes > 0 then ", put back " .. f.wakes .. " times" else ""))
                end
            end
            -- Pushed once they are limp: a push before that does nothing, or far too much.
            if soft >= 0 and soft < 0.6 and rag then
                if f.pushed == 0 and f.push > 0 then
                    set_velocity(f.who, f.dx * f.push, f.dy * f.push, 0)
                elseif soft < f.push_s then
                    for _, p in f.parts do
                        Soft.push_part(f, p)
                    end
                end
                f.pushed += 1
                if f.pushed == 6 and f.goal > 0 and #f.parts > 0 and not f.rider then
                    local best = 0
                    for _, p in f.parts do
                        best = math.max(best, if p.goal > 0 then p.top / p.goal else 1)
                    end
                    if best < 0.4 then
                        set_velocity(f.who, f.dx * f.goal * 0.6, f.dy * f.goal * 0.6, 0.1)
                        f.whole = true
                    end
                end
                -- The weapon itself can fling a limp body: slowed down to little more than the push.
                local vx, vy, vz = call("ENTITY::GET_ENTITY_VELOCITY", "h,i32->v3", f.who, -1)
                f.held = 0
                if vx and #f.parts > 0 and not f.rider and not f.whole and not f.stumbles then
                    -- Every push to the head or chest carries the whole body along just as much (measured 20 Dec), and limp
                    -- as they are nothing stops them: held back at the hips, so they tip over instead of being carried off.
                    local over = vx * f.dx + vy * f.dy - f.goal * Soft.CARRY
                    local x, y, z = bone_at(f.who, HIPS)
                    local cx, cy, cz = coords(f.who)
                    if over > 0.1 and x and cx then
                        f.held = math.min(over * 0.35, 0.8)
                        call("ENTITY::APPLY_FORCE_TO_ENTITY", "h,i32,v3,v3,i32,b,b,b,b,b->", f.who, 1, -f.dx * f.held, -f.dy * f.held, 0.0,
                            x - cx, y - cy, z - cz, PART_OF[HIPS] or 0, false, false, true, false, true)
                    end
                end
                if vx and f.pushed > 1 and not f.rider then
                    local flat = math.sqrt(vx * vx + vy * vy)
                    local most, up = math.max(1.5, f.push * 1.5), 0.3
                    if #f.parts > 0 then
                        most, up = math.max(1.5, f.goal * 1.1), if f.push > 0 then 0.4 else 1.5 -- this evens out the whole body: only when it really flies
                    else
                        f.fastest = math.max(f.fastest, flat)
                    end
                    if flat > most or vz > up then
                        local k = if flat > most then most / flat else 1
                        set_velocity(f.who, vx * k, vy * k, math.min(vz, up))
                    end
                end
            end
            if (soft > 1.1 or age > 2.0) and not f.told then
                f.told = true
                local hx, hy, hz = bone_at(f.who, HEAD)
                local px, py, pz = bone_at(f.who, HIPS)
                if hx and f.hz then
                    local stands = f.hz - hz < 0.5 and (not px or hz - pz > 0.35) -- lying before and after isn't standing
                    note(string.format("after %.1f s: %s, head %.1f m and hips %.1f m further from you than they stood, pushed at up to %.1f m/s, %s", age,
                        if stands then (if f.rider and in_vehicle(f.who) then "still on the bike" else "on their feet") else "down",
                        (hx - f.x) * f.dx + (hy - f.y) * f.dy, if px and f.hips then px * f.dx + py * f.dy - f.hips else 0, f.fastest,
                        if f.limp_at then string.format("limp after %.2f s", f.limp_at - f.at) else "never limp"))
                    local tops = {}
                    for _, p in f.parts do
                        table.insert(tops, string.format("%s %.1f of %.1f", if p.bone == HEAD then "head" elseif p.bone == CHEST then "chest" else "hips", p.top, p.goal))
                    end
                    if #tops > 0 then
                        note("push, m/s: " .. table.concat(tops, ", ") .. (if f.whole then ", then all at once" else ""))
                    end
                end
            end
            if f.watch and health(f.who) == 10 then
                f.watch = false
                set_health(f.who, f.hp, ped)
            elseif age > 1.5 then
                f.watch = false
            end
            if age > math.max(f.lie, 2.1) + (if f.nap and f.limp then 5 else 0) then
                table.remove(falls, i)
                if not f.limp and f.hp > 10 and not dead(f.who) then -- with less than that they stay down
                    call("TASK::CLEAR_PED_TASKS", "h,b,b->", f.who, false, false)
                end
            end
        end
    end
end

-- Most people run off or fight back by themselves after a hit, but some went on as if nothing had happened
-- (seen 19 Dec). Back on their feet, whoever does neither is told to.
local function doing(ped: string, who: string): string?
    if call("PED::IS_PED_IN_COMBAT", "h,h->b", who, ped) == true then
        return "fights back"
    elseif call("PED::IS_PED_FLEEING", "h->b", who) == true then
        return "runs off"
    end
    return nil
end

local function update_answers(ped: string)
    for i = #answers, 1, -1 do
        local a = answers[i]
        if cold[a.who] or not exists(a.who) or dead(a.who) or now() - a.at > 25 then
            table.remove(answers, i)
        elseif call("PED::IS_PED_RAGDOLL", "h->b", a.who) == true then
            a.up = nil -- not yet
        else
            a.up = a.up or now()
            local what = doing(ped, a.who)
            if a.told then
                if what or now() - a.told > 2.0 then
                    table.remove(answers, i)
                    note("they were told to: " .. (what or "still does nothing"))
                end
            elseif what then
                table.remove(answers, i)
                note("they react by themselves: " .. what)
            elseif now() - a.up > 0.6 and now() - a.at > 1.0 then
                a.told = now()
                if not in_vehicle(a.who) and call("PED::IS_PED_HUMAN", "h->b", a.who) == true and not a.dazed and math.random() * 100 < cfg.fight then
                    call("TASK::TASK_COMBAT_PED", "h,h,u32,i32,i32,i32->", a.who, ped, 0, 0, 0, 0)
                else
                    call("TASK::TASK_FLEE_PED", "h,h,i32,u64->", a.who, ped, 0, 0)
                end
            end
        end
    end
end

-- Not the cast of a mission or a scene (they have a script to follow), not your partner, and the police know what to do.
local function expect_answer(who: string, kind: number, later: number?)
    if not cfg.respond or kind < 1 or kind > 6 or call("PED::_IS_PED_A_COP", "h->b", who) == true then
        return
    end
    for _, a in answers do
        if a.who == who then
            a.at, a.up, a.told, a.dazed = now() + (later or 0), nil, nil, later ~= nil
            return
        end
    end
    table.insert(answers, { who = who, at = now() + (later or 0), up = nil, told = nil, dazed = later ~= nil })
end

-- People in the street start with 100 or 150 health (seen 19 Dec): with less, they were hurt before.
local HEALTHY = 100

-- What a hit does to someone in the street: "up" again soon, out for a while ("nap"), knocked "out" for good, or "dead".
-- The cast of a mission or a scene (other kinds) only falls: their story may need them.
-- It follows what blunt hits do to real people:
--   * A skull breaks from about 11 to 14 joules. Any thrown gun has far more, so the head decides, and weight counts.
--   * Most hits to the head knock nobody out; who is knocked out usually comes round within seconds, some don't.
--   * Nearly everyone who dies of blunt force dies of the head. A body takes it: winded, bruised, pushed back by weight
--     times speed. Very rarely a blow to the chest stops the heart: the fatal blow.
--   * Who is hurt already takes less: then a hit to the body can be the last one too.
-- strong: 1 at full speed, less once a wall has slowed it down (energy: speed squared).
local function fate_of(who: string, weapon: number, head: boolean, kind: number, before: number, damage: number, strong: number): string
    local big = not SMALL[weapon]
    local weight = if big then 0.5 + 0.5 * (HEFT[weapon] or 0.4) else 0.25
    local last = before < HEALTHY and damage >= before
    local function chance(percent: number): boolean
        return math.random() * 100 < percent
    end
    if cfg.down <= 0 or kind < 1 or kind > 6 then
        return "up"
    elseif head then
        local dies = if big then cfg.kill_big * weight else cfg.kill_small
        if chance(dies * strong) or (last and chance(50)) then
            return "dead"
        elseif cold[who] or last or chance((if big then cfg.ko_big else cfg.ko_small) * strong) then
            return "out"
        elseif strong > 0.3 and (big or chance(cfg.nap_small)) then
            return "nap"
        end
    elseif last then
        return if chance(50) then "dead" else "out"
    elseif chance(cfg.fatal * weight * strong) then
        return "dead"
    elseif cold[who] then
        return "out"
    end
    return "up"
end

-- The weapon is about to touch someone lying there. Alive: a hit like any other. Dead: only the body moves.
function Body.met(t: Thrown, who: string, x: number, y: number, z: number)
    if t.hit or t.meet or who == t.ped or in_vehicle(who) or not Body.lies(who) then
        return
    end
    t.lx, t.ly, t.lz = x, y, z
    local stiff = dead(who) and call("PED::IS_PED_RAGDOLL", "h->b", who) ~= true
    if not stiff then
        call("ENTITY::SET_ENTITY_NO_COLLISION_ENTITY", "h,h,b->", t.h, who, false)
    end
    if not dead(who) then
        t.meet = { who = who, at = now() - 1, lies = true } -- at once, and nobody else
        return
    end
    t.hit = true
    Slow.hit()
    sound(t.h, t.weapon)
    Body.jolt(t, who)
    local dx, dy = t.dx, t.dy
    call("ENTITY::SET_ENTITY_COORDS_NO_OFFSET", "h,v3,b,b,b,f32->", t.h, x - dx * 0.25, y - dy * 0.25, z - t.dz * 0.25, false, false, false, 0.0)
    end_straight(t)
    t.calm = now()
    if stiff then
        set_velocity(t.h, dx * 5, dy * 5, -2) -- it has to touch: that wakes the body
    else
        set_velocity(t.h, -dx * 0.5, -dy * 0.5, -DROP)
    end
end

-- The ways to make a settled body limp again. The first three in the same frame: one after another took up to 0.7 s.
Body.WAYS = { "contact", "request", "push", "damage", "block" }
Body.WHEN = { 0, 0, 0, 0.05, 0.12 }
function Body.wake(b: any, way: string)
    if way == "contact" then
        call("PED::_SET_PED_RAGDOLL_ON_COLLISION", "h,b->", b.who, true)
    elseif way == "request" then
        call("PED::SET_PED_CAN_RAGDOLL", "h,b->", b.who, true)
        b.told = let_go_of(b.who, "relax", 2500)
    elseif way == "push" then
        call("ENTITY::APPLY_FORCE_TO_ENTITY", "h,i32,v3,v3,i32,b,b,b,b,b->", b.who, 1, b.dx * b.k, b.dy * b.k, b.k * 0.35, 0, 0, 0.05, 0, false, false, true, false, true)
    elseif way == "damage" then
        call("PED::APPLY_DAMAGE_TO_PED", "h,i32,i32,h,b,u32->", b.who, 5, 0, state.ped, false, UNARMED)
    elseif way == "block" and Dent.bad ~= "body" then -- something unseen bumps into it
        local x, y, z = bone_at(b.who, b.bone)
        local cx, cy, cz = coords(b.who)
        if x and cx then
            local d = { car = b.who, gun = b.gun, cx = cx, cy = cy, cz = cz, x = x, y = y, z = z, nx = -b.dx * 0.8, ny = -b.dy * 0.8, nz = 0.55, v = 7, began = now() }
            b.block = if Dent.start(d, "body") then d else nil
        end
    end
end

-- The part it hit jumps away from it and takes the body along, a bit off the ground: sliding over it costs too much.
function Body.jolt(t: Thrown, who: string)
    if cfg.jolt <= 0 then
        return
    end
    local x, y, z = t.lx, t.ly, t.lz
    if not x then
        x, y, z = coords(t.h)
    end
    local flat = math.max(0.01, math.sqrt(t.vx * t.vx + t.vy * t.vy))
    local b: any = { who = who, at = now(), dx = t.vx / flat, dy = t.vy / flat, k = cfg.jolt * times(t.weapon, cfg.big_force), bone = HIPS, gain = 0.3, top = 0, add = 0, was = 0, n = 0, gun = t.weapon, step = 0 }
    b.ways = if dead(who) then Body.WAYS else {}
    local best = 99
    for _, p in { HEAD, CHEST, HIPS } do
        local px, py, pz = bone_at(who, p)
        if px and x then
            local d = dist(px, py, pz, x, y, z)
            if d < best then
                best, b.bone = d, p
            end
        end
    end
    b.x0, b.y0 = coords(who)
    call("PHYSICS::ACTIVATE_PHYSICS", "h->", who) -- a body that lies still is asleep
    call("ENTITY::SET_ENTITY_VELOCITY", "h,v3->", who, b.dx * b.k * 0.45, b.dy * b.k * 0.45, 0.15 + b.k * 0.2)
    table.insert(Body.list, b)
end

function Body.update()
    for i = #Body.list, 1, -1 do
        local b = Body.list[i]
        local age = now() - b.at
        if b.block and Dent.step(b.block, "body") then
            b.block = nil
        end
        if not exists(b.who) then
            if b.block then
                Dent.remove(b.block.block)
            end
            table.remove(Body.list, i)
        elseif not b.limp and #b.ways > 0 and age < 1.5 then
            if call("PED::IS_PED_RAGDOLL", "h->b", b.who) == true then
                b.limp = now()
                b.by = b.ways[b.step]
            else
                while b.step < #b.ways and age >= Body.WHEN[b.step + 1] do
                    b.step += 1
                    Body.wake(b, b.ways[b.step])
                end
            end
        elseif not b.limp and #b.ways == 0 and age < 0.7 then
            -- Asleep or in the game's knocked-out pose a body takes no push at all: first it has to go limp.
            if call("PED::IS_PED_RAGDOLL", "h->b", b.who) == true then
                b.limp = now()
            elseif not b.asked then
                b.asked = true
                call("PED::SET_PED_CAN_RAGDOLL", "h,b->", b.who, true)
                let_go_of(b.who, "relax", 2500)
            elseif (cold[b.who] or age > 0.1) and not b.cleared and not dead(b.who) then -- the knocked-out pose never let go without it
                b.cleared = true
                call("TASK::CLEAR_PED_TASKS_IMMEDIATELY", "h,b,b->", b.who, false, false)
                let_go_of(b.who, "relax", 2500)
            end
        elseif b.cleared and b.limp and not b.again and now() - b.limp >= 0.15 and cold[b.who] then
            b.again = true
            knock_out(b.who) -- while it still moves: they stay out
        elseif b.limp and now() - b.limp < 0.15 then
            local x, y, z = bone_at(b.who, b.bone)
            local cx, cy, cz = coords(b.who)
            if x and cx then
                local v = 0
                if b.x and now() > b.seen then
                    v = ((x - b.x) * b.dx + (y - b.y) * b.dy) / (now() - b.seen)
                    b.top = math.max(b.top, v)
                    local got = if b.add > 0 then (v - b.was) / b.add else 1
                    b.gain = if got > 0.5 then math.clamp(0.7 / got, 0.1, 0.7) else math.min(b.gain * 1.5, 0.8)
                end
                b.x, b.y, b.seen, b.was, b.add = x, y, now(), v, 0
                if v < b.k * 1.5 then
                    b.add = (b.k * 1.5 - v) * b.gain
                    b.n += 1
                    call("ENTITY::APPLY_FORCE_TO_ENTITY", "h,i32,v3,v3,i32,b,b,b,b,b->", b.who, 1, b.dx * b.add, b.dy * b.add, b.add * 0.35,
                        x - cx, y - cy, z - cz + 0.04, PART_OF[b.bone] or 0, false, false, true, false, true)
                end
            end
        elseif age > (if #b.ways > 0 then 1.9 else 1.2) and not b.block then
            table.remove(Body.list, i)
            if b.cleared and not b.limp and cold[b.who] then
                knock_out(b.who) -- back to the way they lay there
            end
            local x, y = coords(b.who)
            note(string.format("someone on the ground, hit at the %s: it moved at up to %.1f m/s (meant: %.1f), %d pushes, %.2f m further on after 1 s, %s",
                if b.bone == HEAD then "head" elseif b.bone == CHEST then "chest" else "hips", b.top, b.k * 1.5, b.n,
                if x and b.x0 then math.sqrt((x - b.x0) ^ 2 + (y - b.y0) ^ 2) else 0,
                (if b.limp then string.format("limp after %.2f s%s", b.limp - b.at, if b.by then " by " .. b.by else "") else "never limp" .. (if b.told ~= nil then ", asked: " .. tostring(b.told) else "")) .. (if b.cleared then ", tasks cleared" else "")))
        end
    end
end

local function strike(ped: string, t: Thrown, who: string)
    t.hit = true
    local lay = Body.lies(who)
    Slow.hit()
    t.was = if t.straight then (if t.gone <= t.reach then t.v0 or cfg.speed else t.sp) else math.max(t.speed, 1)
    if t.straight then
        end_straight(t)
    end
    if cold[who] then
        cold[who].tries = 0
    end
    local lie = if cfg.down > 0 then cfg.down * (0.8 + 0.6 * math.random()) else 0
    local hx, hy, hz = coords(t.h)
    local miss: number?, head = nil, false
    if hx then
        sound(t.h, t.weapon)
        miss = head_miss(t, who, hx, hy, hz)
        local _, _, middle = coords(who)
        local at_head = not t.through and Body.touch(t, who, hx, hy, hz)
        head = if t.through then t.through.bone == HEAD elseif miss then miss < HEAD_M or at_head else hz - middle > 0.5
        local px, py, pz = coords(ped)
        if head and px and dist(px, py, pz, hx, hy, hz) < 15 then
            for _ = 1, cfg.head_loud do -- the same sound on top of itself: there is no volume to set
                sound(t.h, t.weapon)
            end
        end
    end
    -- A gun hits like a fist, a blade or a bat like itself.
    local melee = call("WEAPON::GET_WEAPONTYPE_GROUP", "u32->u32", t.weapon) == vise.joaat("GROUP_MELEE")
    local flat = math.max(0.01, math.sqrt(t.vx * t.vx + t.vy * t.vy))
    local dx, dy = t.vx / flat, t.vy / flat
    local before, damage = health(who), if head then cfg.damage_head else cfg.damage
    damage = math.floor(damage * times(t.weapon, cfg.big_damage) + 0.5)
    local strong = if t.was then math.clamp(t.was / (t.v0 or cfg.speed), 0.2, 1) ^ 2 else 1 -- slower than it left the hand
    damage = math.floor(damage * (0.4 + 0.6 * strong) + 0.5)
    local kind = call("ENTITY::GET_ENTITY_POPULATION_TYPE", "h->u32", who) or 0
    local person = call("PERSCHAR::_GET_PERSCHAR_INFO_HASH", "h->u32", who)
    local partner = person == LUCIA or person == JASON
    local fate = if partner then "up" else fate_of(who, t.weapon, head, kind, before, damage, strong)
    local seated = in_vehicle(who)
    local bike = seated and Cabin.bike(who)
    -- Nothing in between (no window either) and no car seat: a boat, the back of a truck. They fall out like off a bike.
    local rider = bike or seated and not t.through and not Cabin.in_car(who)
    local mount = if rider then call("PED::GET_VEHICLE_PED_IS_USING", "h,b->h", who, false) else nil
    local light = not lay and SMALL[t.weapon] == true and not head and cfg.small ~= FALL and fate == "up" -- a pistol to the body only makes them stumble
    if light or kind >= 1 and kind <= 6 then -- only "dead" kills
        damage = math.clamp(before - BODY_LEFT, 0, damage)
    end
    if fate ~= "dead" and before > Cabin.LEFT and seated and not rider then
        -- Below about 50 health a driver goes into the game's own badly hurt state: they bleed to death in their seat, and no
        -- other move can play (measured 20 Dec). The first hit leaves them above that; the next one may do it.
        damage = math.clamp(before - Cabin.LEFT, 0, damage)
    end
    if damage > 0 then
        table.insert(checks, { who = who, at = now(), before = before, damage = damage })
        call("PED::APPLY_DAMAGE_TO_PED", "h,i32,i32,h,b,u32->", who, damage, 0, ped, false, if melee then t.weapon else UNARMED)
    end
    if not lay then
        call("AUDIO::PLAY_PAIN", "h,i32,f32,b,b->", who, 1, 0.0, false, false)
    end
    local how = "pushed"
    if seated and (light or not rider or partner) then
        how = if bike then "stays on the bike" else "in their seat"
        if fate == "nap" then
            lie = math.max(cfg.nap * (0.4 + 1.2 * math.random()), cfg.down)
        end
        local seat = if rider and fate == "dead" then nil else Cabin.hit(who, if partner then "up" else fate, head, light or partner, lie, dx, dy, kind)
        if fate == "dead" then
            set_health(who, 0, ped)
        elseif fate ~= "up" and not seat then
            fate = "up" -- nobody is knocked out on a bike, or where the game has no move for it
        end
        if seat then
            how = if bike then "stays on the bike, flinches" else seat
        elseif hx then
            call("PED::_TRIGGER_PED_FLINCH_AT_COORD", "h,v3,i32->", who, hx, hy, hz, 3)
        end
    elseif light and not partner then
        how = if cfg.small == STUMBLE then Soft.reel(who, before - damage, hx, hy, hz, dx, dy)
            elseif cfg.small == FLINCH then flinch(who, hx, hy, hz) else "only hurts"
    elseif cfg.down > 0 and not partner then -- your partner is only pushed
        if fate == "nap" then
            lie = math.max(cfg.nap * (0.4 + 1.2 * math.random()), cfg.down)
        end
        -- The one who steers falls: whoever sits behind them on the bike goes down too, unhurt.
        local behind = if bike and exists(mount) and call("VEHICLE::GET_PED_IN_VEHICLE_SEAT", "h,i32->h", mount, -1) == who
            then call("VEHICLE::GET_PED_IN_VEHICLE_SEAT", "h,i32->h", mount, 0) else nil
        how = Soft.knock(who, before - damage, dx, dy, if head then "head" else "body", rider, t.weapon, fate, lie)
        if rider and not bike then
            how = string.gsub(how, "off the bike", "out of their seat")
        end
        if type(behind) == "string" and can_hit(ped, behind) then
            local p2, k2 = call("PERSCHAR::_GET_PERSCHAR_INFO_HASH", "h->u32", behind), call("ENTITY::GET_ENTITY_POPULATION_TYPE", "h->u32", behind) or 0
            if p2 ~= LUCIA and p2 ~= JASON and k2 >= 1 and k2 <= 6 then
                note("the one behind them falls too: " .. Soft.knock(behind, health(behind), dx, dy, "body", true, t.weapon, "up", math.max(cfg.down, 1.5)))
                expect_answer(behind, k2, nil)
            end
        end
        if lay then
            Body.jolt(t, who)
        end
    elseif cfg.push > 0 then
        local force = cfg.push * 6 * times(t.weapon, cfg.big_force)
        call("PED::SET_PED_CAN_RAGDOLL", "h,b->", who, true)
        call("ENTITY::APPLY_FORCE_TO_ENTITY", "h,i32,v3,v3,i32,b,b,b,b,b->", who, 1, dx * force, dy * force,
            0.0, 0.0, 0.0, 0.0, 0, false, true, true, false, true)
    end
    if not partner and (fate == "up" or fate == "nap") then
        expect_answer(who, kind, if fate == "nap" then lie else nil)
    end
    -- Most of what it had goes into them. It comes off them a little, tumbling, like anything hard would.
    call("ENTITY::SET_ENTITY_NO_COLLISION_ENTITY", "h,h,b->", t.h, who, false)
    local off = if t.through then 1.8 else (0.5 + 1.5 * cfg.bounce) * (if SMALL[t.weapon] then 1 else 0.7) -- out of the car again, so you can get it
    local side = (math.random() - 0.5) * 2 * cfg.bounce
    t.calm = now()
    -- Down from the first moment: with a small kick upwards (as it was) it stood still in the air for 0.15 s.
    set_velocity(t.h, -dx * off - dy * side, -dy * off + dx * side, -DROP)
    call("ENTITY::SET_ENTITY_ANGULAR_VELOCITY", "h,v3->", t.h, dy * 5 + math.random() * 4 - 2, -dx * 5 + math.random() * 4 - 2, math.random() * 6 - 3)
    note(string.format("hit someone in the %s for %d, force x%.1f (kind %d, %s%s), %s", if head then "head" else "body", damage,
        times(t.weapon, cfg.big_force, if head then 0.6 else 1), kind, how, if fate == "out" then ", knocked out" elseif fate == "dead" then (if head then ", dies" else ", dies: a fatal blow")
            elseif fate == "nap" then string.format(", out for %.0f s", lie) else "",
        (if miss then string.format("%.2f m from the middle of the head", miss) else "head not found")
            .. (if strong < 1 then string.format(", slowed down to %.0f m/s", t.was) else "")))
end

-- ---- people in cars ------------------------------------------------------------------------------
-- Someone in a seat can't fall, and the flinch the game has for people on foot doesn't show there. But it has moves made
-- for car seats: a flinch, being thrown about, hurt after a crash, and unconscious after one (names read in the running
-- game, 20 Dec). They play on top of the sitting, upper body only.
do
    local IN_SEAT = "gameplay@vehicles@car@in_seat@standard@default@"
    local SEATS = { [-1] = "front_left", [0] = "front_right", [1] = "rear_left", [2] = "rear_right" }
    local MOVE = "gameplay@flinch@vehicles@car@in_seat@standard@default@front_left@normal@"

    local ON_BIKE = "gameplay@vehicles@motorbike@in_seat@sport_bike@default@"

    local function seat_of(who: string): (number?, string?, boolean?)
        local car = call("PED::GET_VEHICLE_PED_IS_USING", "h,b->h", who, false)
        if exists(car) and Cabin.bike(who) then
            return if call("VEHICLE::GET_PED_IN_VEHICLE_SEAT", "h,i32->h", car, -1) == who then -1 else 0, car, true
        end
        if exists(car) and call("VEHICLE::IS_THIS_MODEL_A_CAR", "u64->b", (call("ENTITY::GET_ENTITY_MODEL", "h->u64", car))) == true then
            for seat = -1, 2 do
                if call("VEHICLE::GET_PED_IN_VEHICLE_SEAT", "h,i32->h", car, seat) == who then
                    return seat, car
                end
            end
        end
        return nil, nil
    end

    function Cabin.in_car(who: string): boolean
        return seat_of(who) ~= nil
    end

    -- The moves for a hit, the best one first. from: the side it came from.
    local function moves(seat: number, what: string, from: string, bike: boolean?): { { string } }
        if bike then -- anything more than this throws them off
            return { { ON_BIKE .. (if seat == -1 then "front" else "rear") .. "@normal@reactions@shunt@" .. (if what == "small" then "small" else "large") .. "_from_" .. from, "shunt_01" } }
        end
        local r = IN_SEAT .. SEATS[seat] .. "@normal@reactions@"
        if what == "out" then
            return { { r .. "crash_reaction@unconscious", "reaction_01" } }
        elseif what == "head" then
            return { { r .. "crash_reaction@injured", "reaction_01" } }
        end
        local size = if what == "small" then "small" else "large"
        local list = { { r .. "shunt@" .. size .. "_from_" .. from, "shunt_02" }, { r .. "crash_reaction@not_injured", "reaction_01" } }
        if seat == -1 then
            table.insert(list, 1, { MOVE .. (if what == "small" then "small" else "big") .. "@" .. from, "flinch_a" })
        end
        return list
    end

    local function pick(seat: number, what: string, from: string, bike: boolean?): (string?, string?)
        for _, m in moves(seat, what, from, bike) do
            if anim("dict_exists", m[1]) == true then
                return m[1], m[2]
            end
        end
        return nil, nil
    end

    -- So they are loaded by the time it gets there.
    function Cabin.sets(who: string)
        local seat, _, bike = nil, nil, nil
        if vise.anim then
            seat, _, bike = seat_of(who)
        end
        if seat then
            for _, what in { "small", "big", "head", "out" } do
                for _, from in if what == "small" or what == "big" then { "left", "right" } else { "left" } do
                    local dict = pick(seat, what, from, bike)
                    if dict then
                        anim("request_dict", dict)
                    end
                end
            end
        end
    end

    local function stop(c: any)
        if c.played and exists(c.who) then
            anim("stop", c.who, c.dict, c.clip, 0.5)
        end
        if c.quiet then
            c.quiet = nil
            if exists(c.who) then
                call("PED::SET_BLOCKING_OF_NON_TEMPORARY_EVENTS", "h,b->", c.who, false)
            end
        end
        if c.braked then
            c.braked = nil
            if exists(c.car) then
                call("VEHICLE::STOP_BRINGING_VEHICLE_TO_HALT", "h->", c.car)
            end
        end
    end

    -- What somebody in a car does when it hits them. Nothing if the game has no move for that seat.
    function Cabin.hit(who: string, fate: string, head: boolean, light: boolean, lie: number, dx: number, dy: number, kind: number): string?
        local seat, car, bike = nil, nil, nil
        if vise.anim then
            seat, car, bike = seat_of(who)
        end
        if not seat or dead(who) or fate == "dead" then
            if fate ~= "dead" then
                note(if not seat then "in a vehicle: no seat the moves are made for" else "in a car: the hit killed them at once")
            end
            return nil -- the game has its own way of dying in a car
        end
        local fx, fy = call("ENTITY::GET_ENTITY_FORWARD_VECTOR", "h->v3", car)
        local from = if type(fx) == "number" and dx * fy - dy * fx < 0 then "right" else "left"
        local what = if fate == "out" or fate == "nap" then "out" elseif light then "small" elseif head then "head" else "big"
        local dict, clip = pick(seat, what, from, bike)
        if not dict then
            return nil
        end
        for i = #Cabin.list, 1, -1 do
            local o = Cabin.list[i]
            if o.who == who then
                if o.what == "out" and what ~= "out" then
                    return "in their seat, out already"
                end
                stop(o)
                table.remove(Cabin.list, i)
            end
        end
        local c: any = { who = who, car = car, what = what, dict = dict, clip = clip, at = now(), fate = fate,
            till = now() + (if fate == "out" then KO_MS / 1000 elseif fate == "nap" then lie elseif what == "head" then 4.5 else 3.5) }
        -- Nobody drives on unconscious: the car rolls to a stop. With a hit to the head it only brakes for a moment.
        -- Never the cast of a mission: they have somewhere to be.
        if seat == -1 and not bike and kind >= 1 and kind <= 6 and (what == "out" or what == "head") then
            local vx, vy = call("ENTITY::GET_ENTITY_VELOCITY", "h,i32->v3", car, -1)
            local v = if type(vx) == "number" then math.sqrt(vx * vx + vy * vy) else 0
            c.quiet, c.braked = true, true
            call("PED::SET_BLOCKING_OF_NON_TEMPORARY_EVENTS", "h,b->", who, true)
            call("VEHICLE::BRING_VEHICLE_TO_HALT", "h,f32,i32,b,b->", car, math.clamp(v * 1.2, 4, 30),
                if what == "out" then math.ceil(math.min(c.till - now(), 120)) else 2, false, false)
        end
        table.insert(Cabin.list, c)
        return "in their seat, " .. (if what == "out" then "passes out" elseif what == "head" then "hurt" else "flinches")
    end

    function Cabin.update()
        if vise.anim and now() - (Cabin.warm or -99) > 20 then -- the front seats' moves stay ready, and the ones for a punch
            Cabin.warm = now()
            if anim("has_dict_loaded", Soft.SET) ~= true then
                anim("request_dict", Soft.SET)
            end
            for seat = -1, 0 do
                for _, what in { "small", "big", "head", "out" } do
                    for _, from in { "left", "right" } do
                        local dict = pick(seat, what, from)
                        if dict and anim("has_dict_loaded", dict) ~= true then
                            anim("request_dict", dict)
                        end
                    end
                end
            end
        end
        for i = #Cabin.list, 1, -1 do
            local c = Cabin.list[i]
            local age = now() - c.at
            local over = now() > c.till
            if not exists(c.who) or dead(c.who) then
                c.played = nil -- the game does the rest
                over = true
            elseif not in_vehicle(c.who) then
                over = true
                if c.what == "out" and now() < c.till then -- pulled out of the car: still out
                    call("PED::SET_PED_CAN_RAGDOLL", "h,b->", c.who, true)
                    let_go_of(c.who, "relax", math.min(c.till - now(), 60) * 1000)
                end
            elseif not c.played then
                if anim("has_dict_loaded", c.dict) == true then
                    local r = anim("play", c.who, c.dict, c.clip, {
                        upper_body = true, secondary = true, secondary_flags = if c.plain then nil else 1, hold_last_frame = if c.what == "out" then true else nil,
                        blend_in = 0.06, blend_out = 0.4, rate = if c.what == "small" or c.what == "big" then 1.15 else 1.0,
                    })
                    c.played, c.seen_at = true, now()
                    c.status = if type(r) == "table" then r.status else "none"
                elseif age > 0.6 and not c.plain then
                    log_once("the move for a car seat didn't load: " .. c.dict)
                    over = true
                else
                    anim("request_dict", c.dict)
                end
            elseif not c.seen then -- the first time a move can take 0.7 s to show (measured 20 Dec): no second try before that
                local on = call("ENTITY::IS_ENTITY_PLAYING_ANIM", "h,u32,u32,i32->b", c.who, vise.joaat(c.dict), vise.joaat(c.clip), 3) == true
                if on or now() - c.seen_at > 1.1 then
                    note(string.format("in a car: %s, %s%s", c.dict:match("reactions@(.+)$") or c.dict:match("normal@(.+)$") or c.dict,
                        if on then string.format("playing after %.2f s", age) else "not playing (" .. tostring(c.status) .. ")", if c.plain then ", the plain way" else ""))
                    if on or c.plain then
                        c.seen = true
                    else
                        c.plain, c.played = true, nil
                    end
                end
            elseif c.what == "head" and c.quiet and age > 2.0 then
                c.quiet = nil -- from here they decide for themselves. Letting go of the brake now would end the move (seen 20 Dec)
                call("PED::SET_BLOCKING_OF_NON_TEMPORARY_EVENTS", "h,b->", c.who, false)
            end
            if over then
                stop(c)
                table.remove(Cabin.list, i)
            end
        end
    end

    function Cabin.unload()
        for _, c in Cabin.list do
            stop(c)
        end
        Cabin.list = {}
    end

    -- Through the window: straight to them, whatever the car does meanwhile.
    function Cabin.fly(ped: string, t: Thrown, x: number, y: number, z: number, dt: number)
        local c = t.through :: any
        local bx, by, bz = bone_at(c.who, c.bone)
        if not bx or not can_hit(ped, c.who) or now() - c.at > 0.6 then
            note("it didn't get to them")
            t.through = nil
            end_straight(t)
            t.calm = now()
            return
        end
        local d = math.max(0.01, dist(x, y, z, bx, by, bz))
        t.dx, t.dy, t.dz = (bx - x) / d, (by - y) / d, (bz - z) / d
        t.vx, t.vy, t.vz = t.dx * c.sp, t.dy * c.sp, t.dz * c.sp
        if d - BODY_M <= c.sp * dt * 0.6 or (c.last and d > c.last + 0.05 and d < 1.5) or (now() - c.at > 0.35 and d < 1.5) then
            strike(ped, t, c.who)
            return
        end
        c.last = d
        local vx, vy, vz = call("ENTITY::GET_ENTITY_VELOCITY", "h,i32->v3", c.car, -1)
        if type(vx) == "number" then
            t.vx, t.vy, t.vz = t.vx + vx, t.vy + vy, t.vz + vz
        end
        push_launch(t)
    end
end

-- Did it hurt? If their health didn't move a moment later, it is lowered directly.
function Soft.update_checks(ped: string)
    for i = #checks, 1, -1 do
        local c = checks[i]
        if now() - c.at > 0.3 then
            table.remove(checks, i)
            if exists(c.who) then
                local after = health(c.who)
                if after >= c.before and c.before > 0 then
                    set_health(c.who, math.max(0, c.before - c.damage), ped)
                    note(string.format("health stayed at %d, lowered to %d", c.before, health(c.who)))
                else
                    note(string.format("health %d -> %d, %s", c.before, after,
                        if call("PED::IS_PED_RAGDOLL", "h->b", c.who) == true then "on the ground" else "still standing"))
                end
            end
        end
    end
end

-- False once there is nothing left to watch.
local function update(ped: string, t: Thrown, dt: number): boolean
    local age = now() - t.at
    if not exists(t.h) then
        if age < 0.5 then
            return true -- just made: not in the world yet
        end
        note(string.format("%s left the world after %.0f s (%s)", name_of(t.weapon), age,
            if on_body(ped, t.weapon) then "you have it" else "removed by the game"))
        if not t.kept and not returned and cfg.equip and now() - picked_at < 3 and on_body(ped, t.weapon) and not in_vehicle(ped) then
            -- Picked up the game's own way. (come_back() comes further down.)
            returned = { weapon = t.weapon, at = now(), empty = nil, draw = true, from = picked_weapon(ped), drew = nil, tries = 0 }
        end
        if (not t.landed or age < 6) and not on_body(ped, t.weapon) or (t.kept and not t.landed) then
            -- The game took it out of the world by itself (never seen, but then it must not be lost): you get it back at once.
            local o = owed_for(t.weapon)
            if o and o.h == t.h then
                o.ready = now()
            elseif not o and not t.kept then
                table.insert(state.owed, { weapon = t.weapon, who = state.who, at = now(), ready = now() + 1, tries = 0 })
                save_lists()
            end
            vise.log(string.format("weapon_throw: %s vanished after %.1f s, %.0f m away%s: it comes back", name_of(t.weapon), age, t.gone, if t.hit then ", after a hit" else ""))
        end
        return false
    end
    local x, y, z = coords(t.h)
    if not x then
        return true
    end
    if not t.launched then
        if Grip.defer(t) then
            if age<=0 then return true end
            if call("ENTITY::IS_ENTITY_ATTACHED","h->b",t.h)==true then
                if age<0.15 then return true end
                note("drop stayed attached, cancelled launch")
                return false
            end
        end
        local palm=t.palm
        x,y,z = Grip.origin(ped,t,x,y,z)
        launch(ped, t, x, y, z)
        if palm then
            note(string.format("%s launched after %.3f s, %.2f m from release palm",name_of(t.weapon),age,dist(x,y,z,palm[1],palm[2],palm[3])))
        else
            note(string.format("%s was in the world only after %.2f s", name_of(t.weapon), age))
        end
        return true
    end
    if not t.landed then
        local moved = dist(x, y, z, t.x, t.y, t.z) / math.max(dt, 0.001)
        if t.through and not t.hit then
            Cabin.fly(ped, t, x, y, z, dt)
        elseif not t.hit and (t.straight or math.max(moved, t.speed) > 5.0) then -- the last frame's speed too: it may have bounced already
            local who, gap, past = find_hit(ped, t, x, y, z)
            local m = t.meet
            if who and (not m or (m.who ~= who and not m.lies)) then
                m = { who = who, at = if m then m.at else now() }
                t.meet = m
                -- Their body and the weapon bumping into each other would fling both: the push is up to strike().
                call("ENTITY::SET_ENTITY_NO_COLLISION_ENTITY", "h,h,b->", t.h, who, false)
            end
            if m and (not who or past or gap - BODY_M <= moved * dt * 0.6 or moved < t.speed * 0.5 or now() - m.at > 0.25) and can_hit(ped, m.who) then
                strike(ped, t, m.who)
            end
        end
        if t.straight and not t.through then
            fly(t, x, y, z, moved, dt)
        end
        calm_down(t, x, y, z, dt)
        local vz = (z - t.z) / math.max(dt, 0.001)
        do
            local pt = t :: any
            pt.path = pt.path or {}
            pt.z0 = pt.z0 or z
            if #pt.path < 110 then
                local rx, ry, rz = call("ENTITY::GET_ENTITY_VELOCITY", "h,i32->v3", t.h, -1)
                table.insert(pt.path, string.format("%d%s:%.2f/%.1f/%.1f%s", math.floor(age * 1000), if t.hit then "h" elseif t.straight then "s" elseif t.calm then "c" else "", z - pt.z0, vz, moved,
                    if type(rx) == "number" and math.abs(math.sqrt(rx * rx + ry * ry + rz * rz) - moved) > 1 then string.format("(%.1f)", math.sqrt(rx * rx + ry * ry + rz * rz)) else ""))
            end
        end
        t.vzp = vz
        t.rest = if moved < 0.4 and (t.hung or 0) <= 0 then t.rest + dt else 0.0
        t.speed = moved
        t.top = math.max(t.top or 0, moved)
        if t.rest > 0.3 or age > 10.0 then
            t.landed = true
            do
                local pt = t :: any
                for i = 1, math.min(#(pt.path or {}), 40), 10 do
                    note("path ms:height/down/speed " .. table.concat(pt.path, " ", i, math.min(i + 9, #pt.path)))
                end
            end
            note(string.format("%s landed after %.1f s, top speed %.0f m/s, %d impacts, %s, %d people checked", name_of(t.weapon), age,
                t.top or 0, t.impacts, if t.closest then string.format("%.1f m from the nearest person", t.closest) else "nobody near its path",
                if t.people then #t.people else 0))
        end
    end
    t.x, t.y, t.z = x, y, z
    return true
end

-- ---- coming back ---------------------------------------------------------------------------------

local function is_near(ped: string, h: any, reach: number): boolean
    if not exists(h) then
        return false
    end
    local px, py, pz = coords(ped)
    local x, y, z = coords(h)
    return px ~= nil and x ~= nil and dist(px, py, pz, x, y, z) < reach
end

-- Just returned: does the hand really get it when you pick it?
local function update_back(ped: string)
    local b = returned
    if not b then
        return
    end
    local since, held = now() - b.at, held_weapon(ped)
    if b.draw then -- picked up: into your hand, whatever was in it (asked again until it is)
        local want = picked_weapon(ped)
        local down = vise.input.is_down(cfg.pick_key) or vise.input.pad_is_down(PICK_PAD)
        if down and b.up_at and now() - b.up_at > 0.15 then
            returned = nil -- the key once more: from here it is you who decides
            return
        end
        b.up_at = if down then nil else b.up_at or now()
        if held == b.weapon and not b.in_at then
            b.in_at = now()
            if b.fast then
                Time.Load.guard(ped, b.weapon) -- it is the one in your hand now
            end
            note(string.format("%s in your hand after %.1f s", name_of(b.weapon), since))
        end
        if since > 4 or (want ~= b.weapon and want ~= b.from and want ~= held and want ~= UNARMED) then
            if b.in_at then
                returned = nil
            else
                note(name_of(b.weapon) .. (if since > 4 then " didn't come to your hand" else ": you picked something else"))
                b.draw = nil
            end
        elseif b.in_at then -- it has to stay there: letting go of the key may put it away again
            if held == b.weapon and want ~= UNARMED then
                if b.up_at and now() - math.max(b.up_at, b.in_at) > 1.0 then
                    returned = nil
                end
            elseif now() - (b.drew or 0) > 0.4 then
                b.drew = now()
                if not b.put then
                    note(string.format("%s was put away again by the game %.2f s after it was out, key %s (in hand %08X, chosen %08X): drawn once more",
                        name_of(b.weapon), now() - b.in_at, if b.up_at then string.format("up for %.2f s", now() - b.up_at) else "still down", held, want))
                end
                b.put = (b.put or 0) + 1
                draw(ped, b.weapon, false)
            end
        elseif now() - (b.drew or if want == b.weapon then b.at else 0) > (if want == b.weapon then 1.3 else 0.5) and on_body(ped, b.weapon) then -- not while the arm is on its way
            b.drew, b.tries = now(), (b.tries or 0) + 1
            draw(ped, b.weapon, b.fast == true or (b.tries :: number) > 3)
            Time.Load.guard(ped, b.weapon)
        end
        return
    end
    if since > 15 or (not on_body(ped, b.weapon) and since > 1) then
        returned = nil
    elseif picked_weapon(ped) ~= b.weapon then
        b.empty = nil
    elseif exists(call("WEAPON::GET_CURRENT_PED_WEAPON_ENTITY_INDEX", "h,i32->h", ped, 0)) then
        returned = nil -- it is in your hand
    else
        b.empty = b.empty or now()
        if now() - b.empty > 2.0 then
            returned = nil
            draw(ped, b.weapon, true)
            note(name_of(b.weapon) .. " was picked but the hand stayed empty: put there")
        end
    end
end

-- Tab (LB) is the game's pick-up key, but a short one also puts your weapon away: not while it picks one up.
-- It opens the wheel for a moment too, and letting go takes what was chosen before: empty hands (seen 19 Dec).
local HOLSTER = { vise.joaat("INPUT_TOGGLE_HOLSTER"), vise.joaat("INPUT_OPEN_WHEEL_MENU") }
local tab_mine, tab_up = false, nil :: number? -- this press of the key picked something up; when it was let go
local function hold_holster()
    local down = vise.input.is_down(cfg.pick_key) or vise.input.pad_is_down(PICK_PAD)
    if at_weapon and down then
        tab_mine, tab_up = true, nil
    elseif tab_mine and down then
        tab_mine = tab_up == nil or now() - tab_up < 0.15 -- pressed once more: that one is the game's again
    elseif tab_mine then
        tab_up = tab_up or now()
        tab_mine = now() - tab_up < 0.3
    end
    if at_weapon or tab_mine then
        for _, c in HOLSTER do
            call("PAD::DISABLE_CONTROL_ACTION", "i32,u32,b->", 0, c, false)
        end
    end
end

-- Close by it shows the game's own kind of prompt: the key and the full name, right on the weapon.
function Prompt.at(weapon: number, h: any)
    Prompt.h, Prompt.weapon = h, weapon
    local x, y, z = coords(h)
    if not cfg.icon or not x or Prompt.busy then
        return
    end
    local bx, by = buffer.create(16), buffer.create(16)
    if call("GRAPHICS::GET_SCREEN_COORD_FROM_WORLD_COORD", "v3,buf,buf->b", x, y, z, bx, by) == true then
        local sx, sy = buffer.readf32(bx, 0), buffer.readf32(by, 0)
        if sx > 0 and sx < 1 and sy > 0 and sy < 1 then
            if now() - (Prompt.last or 0) > 0.3 then
                Prompt.since = now()
            end
            Prompt.x, Prompt.y, Prompt.last, Prompt.name = sx, sy, now(), Prompt.titles[weapon] or string.upper(name_of(weapon))
        end
    end
end

-- How much of it shows, 0 to 1, and the key's name on it.
function Prompt.alpha(): number
    return if Prompt.last and now() - Prompt.last < 0.1 then math.clamp((now() - Prompt.since) / 0.12, 0, 1) else 0
end

function Prompt.key(): string
    return if Prompt.pad then "LB" elseif cfg.pick_key == "TAB" then "Tab" else cfg.pick_key
end

-- You bend down for it: the game's own moves for picking a gun off the ground. It comes to your hand the moment the hand
-- is down at it, not before.
local Pick: any = {
    small = "gameplay@interaction_prop@pickup@wep_sml_item@action@stand@hold_rh@ground",
    long = "gameplay@interaction_prop@pickup@wep_longarm@action@stand@rh@hold_rh@ground",
    hand = part_id("SKEL_R_Hand"),
}

-- Whether it lies ahead, beside or behind you.
function Pick.clip(ped: string, h: any): string
    local px, py = coords(ped)
    local x, y = coords(h)
    local fx, fy = call("ENTITY::GET_ENTITY_FORWARD_VECTOR", "h->v3", ped)
    if not px or not x or type(fx) ~= "number" then
        return "ground_rf_0"
    end
    local dx, dy = x - px, y - py
    local a = math.deg(math.atan2(dx * fy - dy * fx, dx * fx + dy * fy)) -- to the right is more
    if math.abs(a) < 45 or dx * dx + dy * dy < 0.09 then
        return "ground_rf_0"
    elseif math.abs(a) < 135 then
        return if a > 0 then "ground_90" else "ground_-90"
    end
    return if a > 0 then "ground_180" else "ground_-180"
end

-- The key was pressed at a weapon of yours? Then true only once the hand is at it.
function Pick.step(ped: string, picking: boolean): boolean
    local p = Pick.now
    if not p then
        local h = Prompt.h
        if not (at_weapon and cfg.pick_anim and vise.anim and exists(h)) then
            return picking
        end
        local set = if SMALL[Prompt.weapon] then Pick.small else Pick.long
        if anim("has_dict_loaded", set) ~= true then
            anim("request_dict", set) -- loaded while you walk up to it
            return picking
        elseif not picking then
            return false
        end
        local clip = Pick.clip(ped, h)
        local r = anim("play", ped, set, clip, { blend_in = 0.15, blend_out = 0.3, rate = cfg.pick_rate })
        if type(r) ~= "table" or r.status == "unavailable" then
            return true
        end
        Pick.now = { h = h, set = set, clip = clip, at = now(), low = 9 }
        Prompt.busy = true
        return false
    end
    local since = now() - p.at
    local function over(why: string)
        note(string.format("picking up (%s): %s after %.2f s", p.clip, why, since))
        Pick.now, Prompt.busy = nil, nil
        anim("stop", ped, p.set, p.clip, 0.3)
    end
    if call("PED::IS_PED_RAGDOLL", "h->b", ped) == true then
        over("you fell")
        return false
    end
    if p.got then
        local moves = vise.input.is_down("W") or vise.input.is_down("A") or vise.input.is_down("S") or vise.input.is_down("D") or vise.input.is_down("RMB")
        local up = now() - p.got
        if up > 0.8 / cfg.pick_rate or (moves and up > 0.3 / cfg.pick_rate) then
            over("done")
        end
        return false
    end
    if not exists(p.h) then
        over("it is gone")
        return false
    end
    for _, o in state.owed do
        if o.h == p.h then
            o.ready = math.max(o.ready, now() + 0.5) -- it doesn't come back by itself now
        end
    end
    local _, _, pz = coords(ped)
    local hx, hy, hz = bone_at(ped, Pick.hand)
    local far = 9
    if hx then
        local x, y, z = coords(p.h)
        far = if x then dist(hx, hy, hz, x, y, z) else 9
        p.low = math.min(p.low, hz - pz)
    end
    local down = hx ~= nil and p.low < -0.45 and (hz - pz > p.low + 0.03 or far < 0.2)
    local never = since > 0.25 and call("ENTITY::IS_ENTITY_PLAYING_ANIM", "h,u32,u32,i32->b", ped, vise.joaat(p.set), vise.joaat(p.clip), 3) ~= true
    if down or never or since > 1.6 / cfg.pick_rate then
        p.got = now()
        note(string.format("picking up (%s): %s after %.2f s, hand %.2f m from it, %.2f m below your middle", p.clip,
            if down then "the hand is down" elseif never then "the move doesn't play" else "the hand never got down", since, far, -p.low))
        return true
    end
    return false
end

-- You have it again. Picked up off the floor, or picked in the wheel while it was away: straight into your hand.
local function come_back(ped: string, weapon: number, picked: boolean, wanted: boolean?)
    returned = { weapon = weapon, at = now(), empty = nil, draw = if wanted or picked and cfg.equip then true else nil, from = picked_weapon(ped), drew = nil, tries = 0,
        fast = picked and Pick.now ~= nil }
end

-- You want it while it is still away: in your hand already, or picked in the wheel.
local function wants(ped: string, o: Owed): string?
    if held_weapon(ped) == o.weapon then
        return "already drawn"
    end
    if picked_weapon(ped) ~= o.weapon then
        o.clear = true -- the throw itself is over, from now on it is you who picks it
    elseif o.clear then
        return "picked in the wheel"
    end
    return nil
end

-- The game shows a mark over weapons it dropped itself. Yours is only an object to it, so the script shows one: its name
-- and an arrow pointing down at it.
local function icon_for(ped: string, weapon: number, h: any)
    local x, y, z = coords(h)
    local px, py, pz = coords(ped)
    if not cfg.icon or not x or not px then
        return
    end
    local far = dist(x, y, z, px, py, pz)
    if far > cfg.icon_m then
        return
    end
    local bx, by = buffer.create(16), buffer.create(16)
    if call("GRAPHICS::GET_SCREEN_COORD_FROM_WORLD_COORD", "v3,buf,buf->b", x, y, z + 0.35, bx, by) ~= true then
        return -- not in view
    end
    local sx, sy = buffer.readf32(bx, 0), buffer.readf32(by, 0)
    if sx > 0 and sx < 1 and sy > 0 and sy < 1 then
        table.insert(icons, {
            x = sx, y = sy, size = math.clamp(1.1 - far / 60, 0.7, 1.0), alpha = math.clamp((cfg.icon_m - far) / 10, 0, 1) * 0.95,
            name = name_of(weapon),
        })
    end
end

-- Set aside while it is away. True once you have it again.
local function update_aside(ped: string, o: Owed, have: boolean, here: boolean, picking: boolean, driving: boolean): boolean
    local age, left, since = now() - (o.at or 0), o.ready - now(), now() - (o.phase_at or 0)
    if o.phase == nil then
        hide(ped, o, true)
        if age > 0.05 then -- the hand is empty by now
            remember(o.weapon, o.id :: string)
            o.phase, o.phase_at = "going", now()
            toggle(ped, o.id :: string)
        end
    elseif o.phase == "going" then
        hide(ped, o, true)
        if not have then
            o.phase = "away"
            note(string.format("%s is set aside after %.2f s", name_of(o.weapon), age))
        elseif since > 0.5 and not has_id(ped, o.id :: string) then
            o.phase, o.twin = "away", true
            note(name_of(o.weapon) .. " is set aside, you have another one like it")
        elseif since > 0.5 and not o.again then
            o.again, o.phase_at = true, now() -- twice turned over is as it was: nothing is left half done
            toggle(ped, o.id :: string)
        elseif since > 0.3 and o.again then
            o.phase = "stay"
            note(name_of(o.weapon) .. " can't be set aside, asked twice: hidden on you instead")
        end
    elseif o.phase == "stay" then
        o.phase = "away" -- it did leave, only late
    elseif o.phase == "away" then
        hide(ped, o, false)
        if have and not o.twin then
            if has_id(ped, o.id :: string) then
                remove_object(o.h)
                note("you have " .. name_of(o.weapon) .. " already")
                return true
            end
            o.twin = true -- another one like it, found meanwhile: yours is still away
        elseif left <= 0 or (here and (picking or cfg.fetch)) then
            if weapon_of(ped, o.id :: string) == 0 then
                note(name_of(o.weapon) .. " isn't in your inventory any more: you get another")
                o.id, o.kept, o.phase, o.ready = nil, nil, nil, now()
                add_away(o.weapon)
                save_lists()
                return false
            end
            o.picked = left > 0
            o.tries += 1
            o.phase, o.phase_at = "coming", now()
            toggle(ped, o.id :: string)
        end
    elseif o.phase == "given" then
        if have then
            state.no_aside = true -- it can't be trusted here: from now on weapons are only hidden
            remove_object(o.h)
            note(name_of(o.weapon) .. " is back, but a new one: the game wouldn't hand out the one set aside")
            watch(o.weapon, true)
            return true
        elseif since > 5.0 then
            o.phase = "away"
        end
    elseif o.twin and not have then
        o.twin, o.phase = nil, "away"
    elseif have and (not o.twin or has_id(ped, o.id :: string) or since > 1.5) then -- "coming"
        remove_object(o.h)
        note(string.format("%s is back after %.0f s%s", name_of(o.weapon), age, if o.picked then ", picked up" else ""))
        come_back(ped, o.weapon, o.picked == true and not driving)
        watch(o.weapon, true)
        return true
    elseif since > (if o.tries < 4 then 1.5 elseif o.tries < 8 then 5.0 else 1.0) then
        o.phase = "away" -- no room for it: asked again
        if o.tries >= 8 then -- about half a minute: never leave you without it
            o.phase, o.phase_at = "given", now()
            give(ped, o.weapon)
        end
        if o.tries == 3 then
            tell("No room for " .. name_of(o.weapon) .. ": put a weapon away")
            note("no room for " .. name_of(o.weapon))
        end
    end
    return false
end

local function update_owed(ped: string, picking: boolean, driving: boolean)
    local near = nil
    icons, icons_at = {}, now()
    for i = #state.owed, 1, -1 do
        local o = state.owed[i]
        if o.who == state.who then
            local age, have, done = now() - (o.at or 0), on_body(ped, o.weapon), false
            if o.id and (o.phase ~= "stay" or not (have or o.blocked)) then
                local here = not driving and age > 0.8 and is_near(ped, o.h, PICK_M)
                done = update_aside(ped, o, have, here, picking, driving)
                if not done then
                    if here then
                        near = name_of(o.weapon)
                        Prompt.at(o.weapon, o.h)
                    elseif cfg.far_icon and age > 0.8 and exists(o.h) then
                        icon_for(ped, o.weapon, o.h)
                    end
                end
            elseif o.kept then
                hide(ped, o, true)
                -- It never left your inventory. Until it is back you only can't draw it: the choice is taken back
                -- before the arm goes for it, and remembered, so it comes to your hand by itself.
                local want = if age > 0.3 and not driving then wants(ped, o) else nil
                local left = o.ready - now()
                local here = not driving and age > 0.8 and is_near(ped, o.h, PICK_M)
                if age > 0.3 and have then
                    block(ped, o, true)
                end
                if not have and o.blocked then -- blocked counts as not having it: then it isn't blocked
                    block(ped, o, false)
                    o.no_block = true
                    note(name_of(o.weapon) .. " can't be blocked in the wheel")
                elseif not have then
                    if age > 1.0 then
                        o.kept = nil
                        note(name_of(o.weapon) .. " isn't in your inventory after all: you get another")
                        save_lists()
                    end
                elseif left <= 0 or (here and (picking or cfg.fetch)) or (want and age > 1.2 and left < 1.0) then
                    block(ped, o, false)
                    hide(ped, o, false)
                    remove_object(o.h)
                    done = true
                    watch(o.weapon, true)
                    note(string.format("%s is back in your wheel after %.0f s%s", name_of(o.weapon), age,
                        if left > 0 and here then ", picked up" elseif want then ", you were picking it" elseif o.wanted then ", into your hand" else ""))
                    if o.wanted and not driving and not want and held_weapon(ped) == UNARMED then
                        come_back(ped, o.weapon, false, true)
                    else
                        come_back(ped, o.weapon, left > 0 and here and not driving)
                    end
                else
                    if want and now() - (o.put_at or 0) > 0.1 then
                        o.put_at = now()
                        if age > 1.2 then -- before that it is only the throw itself
                            NotYet.show(o.weapon)
                        end
                        put_away(ped)
                        if age > 1.2 and not o.wanted then
                            o.wanted = true
                            note(string.format("%s %s, %.1f s early: comes to your hand", name_of(o.weapon), want, left))
                        end
                    end
                    if here then
                        near = name_of(o.weapon)
                        Prompt.at(o.weapon, o.h)
                    elseif cfg.far_icon and age > 0.8 and exists(o.h) then
                        icon_for(ped, o.weapon, o.h)
                    end
                end
            elseif have then
                if o.tries > 0 then -- the one you were given replaces the one lying around
                    done = true
                    remove_object(o.h)
                    note(name_of(o.weapon) .. " is on you again")
                elseif age > 1.0 then
                    done = true -- you picked it up yourself: nothing to wait for
                end
            elseif now() >= o.ready and not driving then
                o.tries += 1
                give(ped, o.weapon)
                o.ready = now() + (if o.tries < 4 then 1.5 else 5.0)
                if o.tries == 4 then
                    tell("No room for " .. name_of(o.weapon) .. ": put a weapon away")
                    note("no room for " .. name_of(o.weapon))
                end
            end
            if done then
                table.remove(state.owed, i)
                save_lists()
            end
        end
    end
    at_weapon = near ~= nil
end

-- The menu's "Bring back": another like it, straight into your wheel.
local function update_want_back(ped: string)
    local w = want_back
    if w then
        want_back = nil
        give(ped, w)
        giving = { weapon = w, at = now() }
    end
    local g = giving
    if g then
        if on_body(ped, g.weapon) then
            giving = nil
            for _, t in state.thrown do
                if t.weapon == g.weapon and not t.kept then
                    remove_object(t.h)
                end
            end
        elseif now() - g.at > 2.0 then
            giving = nil
            say("No room for " .. name_of(g.weapon) .. ": put a weapon away", 5.0)
            note("no room for " .. name_of(g.weapon))
        end
    end
end

-- ---- every frame ---------------------------------------------------------------------------------

-- Only what you changed is saved, so a new version's defaults still reach you.
local function save_settings()
    cfg_changed = nil
    for _, s in SETTINGS do
        local v = if cfg[s.key] == s.start then nil else cfg[s.key]
        if v ~= saved[s.key] then
            saved[s.key] = v
            if v == nil then
                vise.storage.remove(s.key)
            else
                vise.storage.set(s.key, v)
            end
        end
    end
    if marks_changed then
        marks_changed = false
        vise.storage.set("permanent", marks)
    end
end

-- The menu waits for a key or a controller button: the next one you press, or Esc to leave it as it was. The menu asks this in
-- every picture too, so it works while the game is paused. By the real clock.
local function catch_key()
    local c = catching
    if not c then
        return
    end
    local t = vise.time.clock()
    if t > c.till or c.key and vise.input.is_down("ESC") then
        catching = nil
        return
    elseif not c.key then
        return -- just chosen: until the key is up again it does nothing
    end
    local held, first = c.held or {}, c.held == nil
    c.held = held
    for i, k in if c.pad then PAD_BUTTONS else KEYS do
        local down = k ~= "off" and (if c.pad then vise.input.pad_is_down(k) else vise.input.is_down(k))
        if not down then
            held[k] = nil
        elseif first then
            held[k] = true -- held since before: not meant for this
        elseif not held[k] and (c.pad or k ~= (if c.key == "throw_key" then cfg.pick_key else cfg.throw_key)) then
            cfg[c.key] = if c.pad then i else k
            cfg_changed, catching = now(), { till = t + 0.5 }
            return
        end
    end
end

local function frame(dt: number)
    if cfg_changed and now() - cfg_changed > 0.5 then
        save_settings()
    end
    local busy = catching ~= nil
    catch_key()
    local pressed = vise.input.just_pressed(cfg.throw_key)
        or cfg.throw_pad > 1 and vise.input.pad_just_pressed(PAD_BUTTONS[cfg.throw_pad])
    pressed = pressed and not busy
    local picking = vise.input.just_pressed(cfg.pick_key) or vise.input.pad_just_pressed(PICK_PAD)
    if picking then
        Prompt.pad = not vise.input.just_pressed(cfg.pick_key)
        picked_at = now()
    end
    local ped = call("PLAYER::PLAYER_PED_ID", "->h")
    if not valid(ped) or call("ENTITY::IS_ENTITY_DEAD", "h->b", ped) == true then
        Grip.finish()
        Dent.hold(true)
        Time.Load.open()
        for _, t in state.thrown do
            if t.straight and exists(t.h) then
                end_straight(t)
            end
        end
        return
    end
    look_at_yours(ped)
    check_loaded(ped)
    update_watches(ped)
    for i = #state.thrown, 1, -1 do
        if not update(ped, state.thrown[i], dt) then
            table.remove(state.thrown, i)
        end
    end
    Soft.update_falls(ped)
    Soft.update_reels()
    Soft.update_cold()
    Soft.update_steady()
    Soft.update_checks(ped)
    Glass.update()
    Dent.update()
    Slow.update()
    Time.Load.update(ped)
    Body.update()
    Cabin.update()
    update_answers(ped)
    update_sounds()
    if preview == "car" then
        preview = nil
        local x, y, z = coords(ped)
        if x then
            surface_sound(CAR, x, y, z, true)
        end
    elseif preview then
        preview = nil
        local hand = held_weapon(ped)
        sound(ped, if hand and GUN_SOUNDS[hand] then hand else if GUN_SOUNDS[state.last] then state.last else SHOT)
    end
    if mark_changed then
        mark_changed = false
        if not is_yours(state.last) then
            drop_owed(state.last)
        else
            for _, t in state.thrown do
                if t.weapon == state.last then
                    make_owed(t)
                end
            end
        end
    end
    local px, py, pz = coords(ped)
    if not px or in_vehicle(ped) then
        Grip.finish()
        if px then
            update_owed(ped, false, true) -- the time goes on while you drive
        end
        return
    end
    update_kit(ped)
    update_away(ped)
    picking = Pick.step(ped, picking)
    update_owed(ped, picking, false)
    update_back(ped)
    hold_holster()
    update_want_back(ped)
    for i = #state.thrown, 1, -1 do
        local t = state.thrown[i]
        if t.landed and dist(px, py, pz, t.x, t.y, t.z) > FORGET_M then
            table.remove(state.thrown, i)
        end
    end
    if not cfg.enabled then
        Grip.finish()
        return
    end
    local aiming = vise.input.is_down("RMB") or vise.input.pad_is_down("LT")
    if aiming and not Time.aimed and cfg.anim and vise.anim then
        anim("request_dict", Grip.dict)
        anim("request_dict", (style_of(ped))) -- loaded while you aim, so the throw starts at once
    end
    Time.aimed = aiming
    if (pressed or picking) and Grip.following then Grip.end_follow("cut short by a new move", true) end
    Grip.follow(ped)
    if windup then
        update_windup(ped, dt)
    elseif pressed and aiming then
        start_throw(ped)
        update_windup(ped, dt)
    end
end

-- ---- on screen -----------------------------------------------------------------------------------
-- Drawn by the game itself, with its own font (VISE's library ui_kit_draw): VISE's own drawing over the game is off for
-- many players (frame_gen_compat in vise.ini). That one is only used where the library can't.

local kit_ok, kit_lib = pcall(function()
    return require("ui_kit_draw")
end)
local Draw: any = if kit_ok and type(kit_lib) == "table" then kit_lib else nil
local NAME_SIZE, ARROW_W, ARROW_H = 26, 22, 14 -- on a screen 1080 high
local by_game: boolean? = nil
local screen_at = -9.0

local function draw_all(dt: number)
    local words = if now() < message_until then message else nil
    local shown = if now() - icons_at < 0.1 then icons else {}
    local first = by_game == nil and state.ped ~= "" and now() - state.since > 5 -- its pictures load now, not at the first throw
    local no, close = NotYet.alpha(), Prompt.alpha()
    if not Draw or not (first or words or #shown > 0 or no > 0 or close > 0) then
        return
    end
    if now() - screen_at > 2 then
        screen_at = now()
        local bw, bh = buffer.create(16), buffer.create(16)
        call("GRAPHICS::GET_ACTUAL_SCREEN_RESOLUTION", "buf,buf->", bw, bh)
        local w, h = buffer.readi32(bw, 0), buffer.readi32(bh, 0)
        if w >= 320 and h >= 200 then
            Draw.set_screen(w, h)
        end
    end
    Draw.begin_frame(dt)
    local game = Draw.backend() == "game"
    if game ~= by_game then
        by_game = game
        note("icons and words: drawn by " .. if game then "the game" else "VISE")
    end
    if game and first then
        for _, name in { "pistol", "long", "tool" } do
            Draw.picture(NotYet.picture(name))
        end
    end
    if game then
        local W, H = Draw.width(), Draw.height()
        local pic = if no > 0 then Draw.picture(NotYet.picture()) else nil
        if pic then
            Draw.image(pic, (W - NotYet.size) / 2, H * 0.84 - NotYet.size - 10, NotYet.size, NotYet.size, { 255, 255, 255, no })
        end
        for _, i in shown do
            local x, tip, k = i.x * W, i.y * H, i.size
            local size, w, h = NAME_SIZE * k, ARROW_W * k, ARROW_H * k
            local y = tip - h - 3 * k - Draw.line_height(size, "bold")
            local dark, white = { 0, 0, 0, i.alpha * 0.75 }, { 255, 255, 255, i.alpha }
            Draw.text(i.name, x + 1.5, y + 1.5, { size = size, align = "center", face = "bold", color = dark })
            Draw.text(i.name, x, y, { size = size, align = "center", face = "bold", color = white })
            Draw.shape("tri_down", x - w / 2 - 2, tip - h - 1.5, w + 4, h + 3.5, dark)
            Draw.shape("tri_down", x - w / 2, tip - h, w, h, white)
        end
        if close > 0 then -- measured on the game's own: a white key, then the name in capitals with a dark edge
            local x, y, side, key = Prompt.x * W, Prompt.y * H, 30, Prompt.key()
            local wide = math.max(side, Draw.measure(key, 15, "bold") + 12)
            Draw.round_rect(x - wide / 2, y - side / 2, wide, side, 5, { 250, 250, 250, close })
            Draw.text(key, x, y - 5.5, { size = Draw.cap_size(11, "bold"), align = "center", face = "bold", capline = true, color = { 20, 20, 20, close } })
            local size, left, top = Draw.cap_size(19.5, "condensed"), x + wide / 2 + 9, y - 9.75
            for _, d in { { -1.6, -1.6 }, { 1.6, -1.6 }, { -1.6, 1.6 }, { 1.6, 1.6 }, { 0, 2.2 }, { 0, -2.2 } } do
                Draw.text(Prompt.name, left + d[1], top + d[2], { size = size, face = "condensed", capline = true, tracking = 0.6, color = { 0, 0, 0, close } })
            end
            Draw.text(Prompt.name, left, top, { size = size, face = "condensed", capline = true, tracking = 0.6, color = { 255, 255, 255, close } })
        end
        if words then
            local w = Draw.measure(words, 26, "plain")
            Draw.round_rect((W - w) / 2 - 18, H * 0.84, w + 36, 46, 8, { 10, 10, 15, 0.72 })
            Draw.text(words, W / 2, H * 0.84 + 9, { size = 26, align = "center", color = { 255, 255, 255, 1 } })
        end
    end
    Draw.end_frame()
end

-- Use the same stored indices as the floating window. LT/RT aim and fire,
-- and LB remains available for pickup even when the throw button is off.
local Controller: any = { nextPoll = 0, names = {
    A="A / Cross", B="B / Circle", X="X / Square", Y="Y / Triangle",
    RB="RB / R1", LS="LS / L3", RS="RS / R3",
} }
function Controller.refresh()
    local page = Controller.page
    page:set_toggle("enabled", cfg.enabled)
    if Controller.selected ~= cfg.throw_pad then
        for i, button in PAD_BUTTONS do
            local label = if button == "off" then "Off (keyboard only)"
                else "Throw   " .. (Controller.names[button] or button:gsub("DPAD_", "D-pad "))
            page:set_label("pad_" .. button, label .. (if i == cfg.throw_pad then "  [selected]" else ""))
        end
        Controller.selected = cfg.throw_pad
    end
    if Controller.bridge:is_dirty() and not Controller.bridge:sync(false) then
        Controller.nextPoll = vise.time.clock() + 2
        log_once("VISE could not publish the Weapon Throw menu")
    end
end
function Controller.register()
    if not vise.menu or not vise.menu.sync or not vise.menu.poll_cmd then return end
    local bridge = require("menu_bridge").new()
    local page = bridge:add_menu("weapon_throw", "Weapon Throw", "Hold LT / L2 and press the selected button to throw. Pick up with LB / L1.")
    page:add_toggle("enabled", "Enable Weapon Throw", "Turn the mod on or off.", cfg.enabled, function(on: boolean)
        cfg.enabled = on
        cfg_changed = now()
    end)
    for i, button in PAD_BUTTONS do
        page:add_action("pad_" .. button, button, if i == 1 then "Keep the keyboard throw key."
            else "Hold LT / L2 and press this button to throw. The keyboard binding stays active.",
            function()
                cfg.throw_pad = i
                cfg_changed = now()
                -- Do not turn the menu's accept press into a throw.
                catching = { till = vise.time.clock() + 0.5 }
            end)
    end
    Controller.page, Controller.bridge = page, bridge
    Controller.refresh()
end
function Controller.poll()
    local t = vise.time.clock()
    if t < Controller.nextPoll then return end
    Controller.nextPoll = t + 0.05
    Controller.bridge:poll()
    Controller.refresh()
end
if not pcall(Controller.register) then
    Controller.bridge = nil
    log_once("Weapon Throw extension unavailable, check scripts/lib/menu_bridge.luau")
end

vise.on_tick(function(dt: number)
    if Controller.bridge and not pcall(Controller.poll) then
        Controller.bridge = nil
        log_once("Weapon Throw menu stopped responding. Use the floating settings window.")
    end
    if not vise.native.available() then
        return
    end
    dt = Time.step(dt)
    -- An error that got out would retire this handler: logged instead, and the next frame goes on.
    dt = if dt > 0 then math.min(dt, 0.1) else 1 / 60
    local ok, err = pcall(frame, dt)
    if not ok then
        log_once("error: " .. tostring(err))
    end
    ok, err = pcall(draw_all, dt)
    if not ok then
        log_once("error: drawing: " .. tostring(err))
        Draw, by_game = nil, false
    end
end)

vise.ui.on_hud(function()
    local w, h = vise.ui.viewport_size()
    if w <= 0 or by_game then
        return
    end
    if now() - icons_at < 0.3 then -- not in the pause menu
        for _, i in icons do
            local aw, ah = h * 0.02 * i.size, h * 0.013 * i.size
            local x, y = i.x * w - #i.name * 4, i.y * h - ah - 20
            vise.ui.draw_text(x + 1, y + 1, i.name, 0.0, 0.0, 0.0, i.alpha * 0.75)
            vise.ui.draw_text(x, y, i.name, 1.0, 1.0, 1.0, i.alpha)
            vise.ui.draw_image("weapon_throw/arrow.png", i.x * w - aw / 2, i.y * h - ah, aw, ah, 1.0, 1.0, 1.0, i.alpha)
        end
    end
    local close = Prompt.alpha()
    if close > 0 then
        local line = "[" .. Prompt.key() .. "] " .. Prompt.name
        vise.ui.draw_text(Prompt.x * w + 1, Prompt.y * h + 1, line, 0.0, 0.0, 0.0, close)
        vise.ui.draw_text(Prompt.x * w, Prompt.y * h, line, 1.0, 1.0, 1.0, close)
    end
    local no = NotYet.alpha()
    if no > 0 then
        local size = h * NotYet.size / 1080
        vise.ui.draw_image(NotYet.picture(), (w - size) / 2, h * 0.83 - size, size, size, 1.0, 1.0, 1.0, no)
    end
    if now() >= message_until then
        return
    end
    local tw = #message * 8 + 32
    local x, y = (w - tw) / 2, h * 0.84
    vise.ui.draw_rect(x, y, tw, 34, 0.04, 0.04, 0.06, 0.72, 8.0)
    vise.ui.draw_text(x + 16, y + 9, message, 1.0, 1.0, 1.0, 1.0)
end)

local show_more, reset_at = false, -9.0

local function menu_item(s: Setting)
    local v, changed = cfg[s.key], false
    if s.pick or s.pad then
        if catching and catching.key == s.key then
            vise.ui.button(s.label .. (if s.pad then ": press a button now (Esc: cancel)" else ": press a key now (Esc: cancel)"))
            if s.pad and v ~= 1 then
                vise.ui.same_line()
                if vise.ui.button("No button") then
                    v, changed, catching = 1, true, nil
                end
            end
        elseif vise.ui.button(string.format("%s: %s  (click to change)", s.label, if s.pad then (s.choices :: any)[v] else v)) then
            catching = { key = s.key, pad = s.pad, till = vise.time.clock() + 10 }
        end
    elseif s.choices then
        if vise.ui.button(s.label .. ": " .. s.choices[v]) then
            v, changed = v % #s.choices + 1, true
        end
    elseif type(s.start) == "boolean" then
        v, changed = vise.ui.checkbox(s.label, v)
    elseif s.whole then
        v, changed = vise.ui.slider_int(s.label, v, s.lo or 0, s.hi or 1)
    else
        v, changed = vise.ui.slider_float(s.label, v, s.lo or 0, s.hi or 1)
    end
    if changed then
        cfg[s.key] = sane(s, v) -- a number typed into a slider can be anything
        cfg_changed = now()
        if s.key == "tone" or s.key == "car" then
            preview = s.key -- so you hear what you chose
        end
    end
end

local function menu_items(more: boolean)
    for _, s in SETTINGS do
        if (s.more == true) == more then
            if s.title then
                vise.ui.separator()
                vise.ui.text(s.title)
            end
            menu_item(s)
        end
    end
end

vise.ui.on_menu(function()
    catch_key()
    vise.ui.window("Weapon Throw", function()
        vise.ui.text("Hold aim and press " .. cfg.throw_key .. " to throw")
        menu_items(false)
        if state.last ~= 0 or #state.away > 0 then
            vise.ui.separator()
        end
        if state.last ~= 0 then
            local on, toggled = vise.ui.checkbox(name_of(state.last) .. " is mine: comes back", is_yours(state.last))
            if toggled then
                marks[key_of(state.last)] = on
                cfg_changed, marks_changed, mark_changed = now(), true, true
            end
        end
        if #state.away > 0 then
            vise.ui.text("Thrown, not picked up:")
            for i = 1, math.min(#state.away, 8) do
                if vise.ui.button("Bring back: " .. name_of(state.away[i].weapon)) then
                    want_back = state.away[i].weapon
                end
            end
        end
        vise.ui.separator()
        show_more = vise.ui.checkbox("More settings", show_more)
        if show_more then
            menu_items(true)
            vise.ui.separator()
            local sure = now() - reset_at < 4
            if vise.ui.button(if sure then "Sure? Click again" else "Reset all settings") then
                if sure then
                    for _, s in SETTINGS do
                        cfg[s.key] = s.start
                    end
                    cfg_changed, reset_at = now(), -9.0
                else
                    reset_at = now()
                end
            end
        end
    end, { x = 432, y = 300, w = 420, h = 640 })
end)

vise.on_unload(function(reason: string)
    if reason ~= "shutdown" then
        pcall(Grip.finish)
        pcall(update_sounds, true)
        pcall(Time.Load.open)
        pcall(Cabin.unload)
        pcall(Dent.hold, true)
        for who in steady do
            pcall(vise.native.call, "PED::SET_PED_CAN_RAGDOLL", "h,b->", who, true)
        end
        if reason ~= "reload" then -- turned off: what is still away is put back at once
            for _, o in state.owed do
                if o.who == state.who and o.hidden then
                    pcall(hide, state.ped, o, false)
                end
                if o.id and o.who == state.who and not on_body(state.ped, o.weapon) then
                    pcall(toggle, state.ped, o.id)
                end
            end
        end
    end
    if cfg_changed then
        pcall(save_settings)
    end
end)

vise.log("weapon_throw 0.41.5: hold aim and press " .. cfg.throw_key .. " to throw")
