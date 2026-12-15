// The triggers' part of the map's script, as World Editor makes it: their
// variables, InitGlobals, InitCustomTriggers and the triggers run at map
// initialization, in the trigger editor's order.

integer array udg_slowNo
integer udg_Zombie_Size = 0
effect array udg_FireBomb
integer udg_Random_Item_Drop = 0
unit udg_KBA_Caster = null
unit udg_KBA_TargetUnit = null
location udg_KBA_StartingPosition = null
integer udg_KBA_Level = 0
real udg_KBA_Speed = 0
real udg_KBA_DistancePerLevel = 0
string array udg_KBA_SpecialEffects
boolean udg_KBA_DestroyTrees = false
group udg_KB_KnockbackedUnits = null
integer udg_KB_CountBuffs = 0
integer array udg_KB_GeneralIntegers
integer udg_KB_TotalKnockUnits = 0
unit array udg_KB_Units
integer array udg_KB_Levels
real array udg_KB_Angle
real array udg_KB_MaxDistance
real array udg_KB_ReachedDistance
real array udg_KB_ReduceSpeedReal
real array udg_KB_SpecificSpeed
string array udg_KB_Effects_1
string array udg_KB_Effects_2
boolean array udg_KB_DestroyTrees
integer array udg_KB_EffectCounter
integer array udg_KB_EffectCounter2
unit array udg_KB_Casters
location array udg_KB_StartPositions
location array udg_KB_TempPoint
real udg_KB_ReducedReal = 0
real udg_KB_TempReal = 0
location udg_Sample_Point = null
group udg_Sample_Group = null
effect array udg_SFX_Variables
integer udg_NumberOfPlayers = 0
integer udg_Barb_Rage = 0
integer udg_ItemCharges = 0
force udg_Player = null
group udg_LocustTarget_Group = null
group array udg_Temp_Group
integer udg_Item_Drops = 0
effect array udg_SK_Inferno
unit array udg_Trees
integer udg_Tree_Deaths = 0
effect array udg_Dispatch
unit array udg_SK_Wrath
effect array udg_SK_Wrath_SFX
boolean array udg_Revive
integer udg_Revive_Check = 0
real udg_Dispatch_Level = 0
unit array udg_FireBomb_Unit
effect array udg_SK_Summon
unit array udg_TimeShield
integer udg_FireBomb_Level = 0
real udg_Cultist_summon = 0
location array udg_Shockwave_Point
real udg_Shockwave_Angle = 0
unit udg_JDA_Unit = null
location udg_JDA_TargetPoint = null
real udg_JDA_Speed = 0
string udg_JDA_SpecialEffect = ""
boolean udg_JDA_DestroyTrees_Dash = false
integer udg_JDA_LevelOfAbility = 0
integer array udg_JD_Integers
location array udg_JD_TempPoint
real array udg_JD_Distances
real array udg_JD_ReachedDistance
integer array udg_JD_LevelOfAbility
real array udg_JD_SpeedUnits
unit array udg_JD_Unit
real array udg_JD_Angle
string array udg_JD_Effect
boolean array udg_JD_TreesDestroy
group udg_JD_Group = null
real array udg_JD_Counter
group array udg_Shockwave_Group
group udg_JD_PickGroup = null
integer udg_Fury_Integer = 0
real array udg_Barbarian_Mana
boolean array udg_RedHeroSelect
boolean array udg_BlueHeroSelect
boolean array udg_TealHeroSelect
boolean array udg_PurpleHeroSelect
boolean array udg_YellowHeroSelect
boolean array udg_OrangeHeroSelect
real udg_Random_Chance = 0
real udg_SH_Area = 0
real udg_SH_Area_Increasement = 0
real udg_SH_Damage = 0
real udg_SH_Damage_Increasement = 0
real udg_SH_ManaBoost = 0
real udg_SH_ManaBoost_Increasement = 0
real udg_SH_HealthBoost = 0
real udg_SH_HealthBoost_Increasement = 0
location array udg_SH_loc
group udg_SH_Group = null
integer udg_RainOfFire_No = 0
effect udg_RainOfFire = null
rect udg_FireRegion = null
integer array udg_A_Weapon_Item_Icon
integer array udg_A_Weapon_Item_Type
integer array udg_A_Chest_Item_Icon
integer array udg_A_Chest_Item_Type
integer array udg_A_Helmet_Item_Icon
integer array udg_A_Helmet_Item_Type
integer array udg_A_Shoulders_Item_Icon
integer array udg_A_Shoulders_Item_Type
integer array udg_A_Neckless_Item_Icon
integer array udg_A_Neckless_Item_Type
integer array udg_A_Gloves_Item_Icon
integer array udg_A_Gloves_Item_Type
integer array udg_A_Pants_Item_Icon
integer array udg_A_Pants_Item_Type
integer array udg_A_Belt_Item_Icon
integer array udg_A_Belt_Item_Type
integer array udg_A_Boots_Item_Icon
integer array udg_A_Boots_Item_Type
integer array udg_A_Ring_Item_Icon
integer array udg_A_Ring_Item_Type
integer array udg_A_Potion_Item_Icon
integer array udg_A_Potion_Item_Type_Pickup
integer array udg_A_Potion_Item_Type_Usable
integer array udg_A_Ress_Item_Icon
integer array udg_A_Ress_Item_Type
multiboard array udg_A_Multiboard_Weapons
multiboard array udg_A_Multiboard_Chest
multiboard array udg_A_Multiboard_Potions
multiboard array udg_A_Multiboard_Pants
multiboard array udg_A_Multiboard_Ress
unit array udg_Inventory_Unit_ID1
destructable array udg_Selection_Circle
integer udg_A_Inventory_FirstEmpty_Player1 = 0
boolean udg_Inventory_Found_Slot = false
location udg_rect = null
destructable array udg_Inventory_Item_Player1
itemtype array udg_A_Item_Class_2
integer array udg_A_Item_Type_2
integer array udg_A_Inventory_Item_ID_Player1
boolean array udg_Inventory_Empty_Player1
integer array udg_A_Weapon_Item_Level_1
integer array udg_A_Chest_Item_Level_1
integer array udg_A_Potion_Item_Level_1
integer array udg_A_Ress_Item_Level_1
integer array udg_A_Helmet_Item_Level_1
integer array udg_A_Shoulders_Item_Level_1
integer array udg_A_Neckless_Item_Level_1
integer array udg_A_Gloves_Item_Level_1
integer array udg_A_Pants_Item_Level_1
integer array udg_A_Belt_Item_Level_1
integer array udg_A_Boots_Item_Level_1
integer array udg_A_Ring_Item_Level_1
integer array udg_Inventory_Selected_True_False
integer array udg_Inventory_Selected_Slot
multiboard array udg_A_Multiboard_Helmet
multiboard array udg_A_Multiboard_Shoulders
multiboard array udg_A_Multiboard_Neckless
multiboard array udg_A_Multiboard_Gloves
multiboard array udg_A_Multiboard_Belt
multiboard array udg_A_Multiboard_Boots
multiboard array udg_A_Multiboard_Ring
boolean array udg_Inventory_Selected_Is_True
item array udg_Inventory_Potions_Player1
integer array udg_Inventory_Revive_Count
integer udg_TempInt = 0
timer udg_Inventory_Camera_Test = null
unit array udg_Heroes
boolean array udg_Inventory_Player_Is_Viewing
camerasetup array udg_Inventory_Camera
rect array udg_Inventory_Visibility_Over_Invt
boolean array udg_Inventory_Ress_Removed
integer udg_A_Inventory_FirstEmpty_Player2 = 0
integer array udg_A_Inventory_Item_ID_Player2
destructable array udg_Inventory_Item_Player2
unit array udg_Inventory_Unit_ID2
trigger array udg_PickItemTrigger
integer udg_A_Inventory_FirstEmpty_Player3 = 0
integer array udg_A_Inventory_Item_ID_Player3
destructable array udg_Inventory_Item_Player3
item array udg_Inventory_Potions_Player2
item array udg_Inventory_Potions_Player3
unit array udg_Inventory_Unit_ID3
integer array udg_A_Item_Type_3
itemtype array udg_A_Item_Class_3
integer array udg_A_Item_Type_1
itemtype array udg_A_Item_Class_1
integer array udg_A_Weapon_Item_Level_2
integer array udg_A_Weapon_Item_Level_3
integer array udg_A_Weapon_Item_Level_5
integer array udg_A_Weapon_Item_Level_6
integer array udg_A_Weapon_Item_Level_4
boolean array udg_Inventory_Empty_Player3
boolean array udg_Inventory_Empty_Player2
unit array udg_Inventory_Unit_ID4
unit array udg_Inventory_Unit_ID5
unit array udg_Inventory_Unit_ID6
integer array udg_A_Belt_Item_Level_2
integer array udg_A_Belt_Item_Level_3
integer array udg_A_Belt_Item_Level_4
integer array udg_A_Belt_Item_Level_5
integer array udg_A_Belt_Item_Level_6
integer array udg_A_Boots_Item_Level_2
integer array udg_A_Boots_Item_Level_3
integer array udg_A_Boots_Item_Level_4
integer array udg_A_Boots_Item_Level_5
integer array udg_A_Boots_Item_Level_6
integer array udg_A_Chest_Item_Level_2
integer array udg_A_Chest_Item_Level_3
integer array udg_A_Chest_Item_Level_4
integer array udg_A_Chest_Item_Level_5
integer array udg_A_Chest_Item_Level_6
integer array udg_A_Gloves_Item_Level_2
integer array udg_A_Gloves_Item_Level_3
integer array udg_A_Gloves_Item_Level_4
integer array udg_A_Gloves_Item_Level_5
integer array udg_A_Gloves_Item_Level_6
integer array udg_A_Helmet_Item_Level_2
integer array udg_A_Helmet_Item_Level_3
integer array udg_A_Helmet_Item_Level_4
integer array udg_A_Helmet_Item_Level_5
integer array udg_A_Helmet_Item_Level_6
integer array udg_A_Neckless_Item_Level_2
integer array udg_A_Neckless_Item_Level_3
integer array udg_A_Neckless_Item_Level_4
integer array udg_A_Neckless_Item_Level_5
integer array udg_A_Neckless_Item_Level_6
integer array udg_A_Pants_Item_Level_2
integer array udg_A_Pants_Item_Level_3
integer array udg_A_Pants_Item_Level_4
integer array udg_A_Pants_Item_Level_5
integer array udg_A_Pants_Item_Level_6
integer array udg_A_Potion_Item_Level_2
integer array udg_A_Potion_Item_Level_3
integer array udg_A_Potion_Item_Level_4
integer array udg_A_Potion_Item_Level_5
integer array udg_A_Potion_Item_Level_6
integer array udg_A_Ress_Item_Level_2
integer array udg_A_Ress_Item_Level_3
integer array udg_A_Ress_Item_Level_4
integer array udg_A_Ress_Item_Level_5
integer array udg_A_Ress_Item_Level_6
integer array udg_A_Ring_Item_Level_2
integer array udg_A_Ring_Item_Level_3
integer array udg_A_Ring_Item_Level_4
integer array udg_A_Ring_Item_Level_5
integer array udg_A_Ring_Item_Level_6
integer array udg_A_Shoulders_Item_Level_2
integer array udg_A_Shoulders_Item_Level_3
integer array udg_A_Shoulders_Item_Level_4
integer array udg_A_Shoulders_Item_Level_5
integer array udg_A_Shoulders_Item_Level_6
integer array udg_A_Inventory_Item_ID_Player4
integer array udg_A_Inventory_Item_ID_Player5
integer array udg_A_Inventory_Item_ID_Player6
integer udg_A_Inventory_FirstEmpty_Player4 = 0
integer udg_A_Inventory_FirstEmpty_Player5 = 0
integer udg_A_Inventory_FirstEmpty_Player6 = 0
itemtype array udg_A_Item_Class_4
itemtype array udg_A_Item_Class_5
itemtype array udg_A_Item_Class_6
integer array udg_A_Item_Type_4
integer array udg_A_Item_Type_5
integer array udg_A_Item_Type_6
boolean array udg_Inventory_Empty_Player4
boolean array udg_Inventory_Empty_Player5
boolean array udg_Inventory_Empty_Player6
destructable array udg_Inventory_Item_Player4
destructable array udg_Inventory_Item_Player5
destructable array udg_Inventory_Item_Player6
item array udg_Inventory_Potions_Player4
item array udg_Inventory_Potions_Player5
item array udg_Inventory_Potions_Player6
string array udg_Colour
boolean udg_TempBoolean = false
boolean array udg_ReviveAlreadyInUse
real udg_GameHandicap = 0
real udg_XPHandicap = 0
integer array udg_BarbarianRageDrainTimr
real udg_Camera_Distance = 0
effect array udg_SK_Death_Anim
integer udg_TP_Falling_Rocks = 0
effect udg_rock_slide = null
real udg_z = 0
unit array udg_Inventory_Dummy
effect array udg_Arch_SFX
integer udg_CurrentIndex = 0
integer udg_MM_FreeIndex = 0
integer array udg_MM_AvailableIndexes
integer udg_MM_MaxIndex = 0
integer udg_MM_MaxInstance = 0
integer array udg_MM_Instances
real array udg_MM_SpellLevel
timer udg_MM_Timer = null
integer array udg_Time_Shield_Level
integer array udg_A_Weapon_Item_Ability_1
integer array udg_A_Chest_Item_Ability_1
integer array udg_A_Helmet_Item_Ability_1
integer array udg_A_Shoulders_Item_Ability_1
integer array udg_A_Neckless_Item_Ability_1
integer array udg_A_Gloves_Item_Ability_1
integer array udg_A_Pants_Item_Ability_1
integer array udg_A_Belt_Item_Ability_1
integer array udg_A_Boots_Item_Ability_1
integer array udg_A_Ring_Item_Ability_1
integer array udg_A_Belt_Item_Ability_2
integer array udg_A_Belt_Item_Ability_3
integer array udg_A_Belt_Item_Ability_4
integer array udg_A_Belt_Item_Ability_5
integer array udg_A_Boots_Item_Ability_3
integer array udg_A_Boots_Item_Ability_2
integer array udg_A_Boots_Item_Ability_4
integer array udg_A_Boots_Item_Ability_5
integer array udg_A_Chest_Item_Ability_2
integer array udg_A_Chest_Item_Ability_3
integer array udg_A_Chest_Item_Ability_4
integer array udg_A_Chest_Item_Ability_5
integer array udg_A_Gloves_Item_Ability_2
integer array udg_A_Gloves_Item_Ability_3
integer array udg_A_Gloves_Item_Ability_4
integer array udg_A_Gloves_Item_Ability_5
integer array udg_A_Helmet_Item_Ability_2
integer array udg_A_Helmet_Item_Ability_3
integer array udg_A_Helmet_Item_Ability_4
integer array udg_A_Helmet_Item_Ability_5
integer array udg_A_Neckless_Item_Ability_2
integer array udg_A_Neckless_Item_Ability_3
integer array udg_A_Neckless_Item_Ability_4
integer array udg_A_Neckless_Item_Ability_5
integer array udg_A_Pants_Item_Ability_2
integer array udg_A_Pants_Item_Ability_3
integer array udg_A_Pants_Item_Ability_4
integer array udg_A_Pants_Item_Ability_5
integer array udg_A_Ring_Item_Ability_2
integer array udg_A_Ring_Item_Ability_3
integer array udg_A_Ring_Item_Ability_4
integer array udg_A_Ring_Item_Ability_5
integer array udg_A_Shoulders_Item_Ability_2
integer array udg_A_Shoulders_Item_Ability_3
integer array udg_A_Shoulders_Item_Ability_4
integer array udg_A_Shoulders_Item_Ability_5
integer array udg_A_Weapon_Item_Ability_2
integer array udg_A_Weapon_Item_Ability_3
integer array udg_A_Weapon_Item_Ability_4
integer array udg_A_Weapon_Item_Ability_5
integer array udg_A_Item_Ability_1_1
integer array udg_A_Item_Ability_1_2
integer array udg_A_Item_Ability_1_3
integer array udg_A_Item_Ability_1_4
integer array udg_A_Item_Ability_1_5
integer array udg_A_Item_Ability_2_1
integer array udg_A_Item_Ability_2_2
integer array udg_A_Item_Ability_2_3
integer array udg_A_Item_Ability_2_4
integer array udg_A_Item_Ability_2_5
integer array udg_A_Item_Ability_3_1
integer array udg_A_Item_Ability_3_2
integer array udg_A_Item_Ability_3_3
integer array udg_A_Item_Ability_3_4
integer array udg_A_Item_Ability_3_5
integer array udg_A_Item_Ability_4_1
integer array udg_A_Item_Ability_4_2
integer array udg_A_Item_Ability_4_3
integer array udg_A_Item_Ability_4_4
integer array udg_A_Item_Ability_4_5
integer array udg_A_Item_Ability_5_1
integer array udg_A_Item_Ability_5_2
integer array udg_A_Item_Ability_5_3
integer array udg_A_Item_Ability_5_4
integer array udg_A_Item_Ability_5_5
integer array udg_A_Item_Ability_6_1
integer array udg_A_Item_Ability_6_2
integer array udg_A_Item_Ability_6_3
integer array udg_A_Item_Ability_6_4
integer array udg_A_Item_Ability_6_5
item array udg_Temp_Item_Array
integer array udg_Cleave_Level
integer array udg_TimeShield_Lvl
integer array udg_FlameStrike_Lvl
trigger array udg_BallanceLevel
boolean array udg_HeroIsRevivable
real udg_Boss_HP = 0
integer udg_No_of_players = 0
integer array udg_DeathCam_CurrentHero
boolean array udg_DisablingDueCinematic
integer array udg_A_Shield_Item_Type
unit udg_Cain = null
string array udg_blood_sfx
integer udg_blood_sfx_counter = 0
unit array udg_Seven_Strike
unit array udg_SevenStrike_01
real array udg_Damage
unit array udg_SevenStrike_02
unit array udg_SevenStrike_03
unit array udg_SevenStrike_07
unit array udg_SevenStrike_06
unit array udg_SevenStrike_05
unit array udg_SevenStrike_04
effect array udg_FistSFX
boolean array udg_PlayerSelectsUnit
group udg_TempUnitGroup = null
string array udg_PlayerNames
unit array udg_TempUnitArray
boolean array udg_DisableRepick
unit array udg_Heroes_History
boolean udg_TurnCameraOff = false
integer array udg_PlayerViewing
group array udg_BossDamageGroup
trigger gg_trg_Setup = null
trigger gg_trg_ItemPickup_P1_vJass = null
trigger gg_trg_ItemPickup_P2_vJass = null
trigger gg_trg_ItemPickup_P3_vJass = null
trigger gg_trg_ItemPickup_P4_vJass = null
trigger gg_trg_ItemPickup_P5_vJass = null
trigger gg_trg_ItemPickup_P6_vJass = null
trigger gg_trg_Inventory_P1_vJass = null
trigger gg_trg_Inventory_P2_vJass = null
trigger gg_trg_Inventory_P3_vJass = null
trigger gg_trg_Inventory_P4_vJass = null
trigger gg_trg_Inventory_P5_vJass = null
trigger gg_trg_Inventory_P6_vJass = null
trigger gg_trg_Left_Switch_Between_Heroes = null
trigger gg_trg_SH_Effect = null

function InitGlobals
    integer i = 0
    i = 0
    loop
        exitwhen i > 6
        udg_slowNo[i] = 0
        i = i + 1
    endloop
    udg_Zombie_Size = 0
    udg_Random_Item_Drop = 0
    udg_KBA_Level = 0
    udg_KBA_Speed = 0
    udg_KBA_DistancePerLevel = 0
    i = 0
    loop
        exitwhen i > 1
        udg_KBA_SpecialEffects[i] = ""
        i = i + 1
    endloop
    udg_KBA_DestroyTrees = false
    udg_KB_KnockbackedUnits = CreateGroup()
    udg_KB_CountBuffs = 0
    udg_KB_TotalKnockUnits = 0
    i = 0
    loop
        exitwhen i > 1
        udg_KB_Levels[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_KB_Angle[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_KB_MaxDistance[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_KB_ReachedDistance[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_KB_ReduceSpeedReal[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_KB_SpecificSpeed[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_KB_Effects_1[i] = ""
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_KB_Effects_2[i] = ""
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_KB_DestroyTrees[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_KB_EffectCounter[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_KB_EffectCounter2[i] = 0
        i = i + 1
    endloop
    udg_KB_ReducedReal = 0
    udg_KB_TempReal = 0
    udg_Sample_Group = CreateGroup()
    udg_NumberOfPlayers = 0
    udg_Barb_Rage = 0
    udg_ItemCharges = 0
    udg_Player = CreateForce()
    udg_LocustTarget_Group = CreateGroup()
    i = 0
    loop
        exitwhen i > 1
        udg_Temp_Group[i] = CreateGroup()
        i = i + 1
    endloop
    udg_Item_Drops = 0
    udg_Tree_Deaths = 0
    i = 0
    loop
        exitwhen i > 6
        udg_Revive[i] = false
        i = i + 1
    endloop
    udg_Revive_Check = 0
    udg_Dispatch_Level = 0
    udg_FireBomb_Level = 0
    udg_Cultist_summon = 0
    udg_Shockwave_Angle = 0
    udg_JDA_Speed = 0
    udg_JDA_SpecialEffect = ""
    udg_JDA_DestroyTrees_Dash = false
    udg_JDA_LevelOfAbility = 0
    i = 0
    loop
        exitwhen i > 1
        udg_JD_Integers[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_JD_Distances[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_JD_ReachedDistance[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_JD_LevelOfAbility[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_JD_SpeedUnits[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_JD_Angle[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_JD_Effect[i] = ""
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_JD_TreesDestroy[i] = false
        i = i + 1
    endloop
    udg_JD_Group = CreateGroup()
    i = 0
    loop
        exitwhen i > 1
        udg_JD_Counter[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_Shockwave_Group[i] = CreateGroup()
        i = i + 1
    endloop
    udg_JD_PickGroup = CreateGroup()
    udg_Fury_Integer = 0
    i = 0
    loop
        exitwhen i > 6
        udg_Barbarian_Mana[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 3
        udg_RedHeroSelect[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 3
        udg_BlueHeroSelect[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 3
        udg_TealHeroSelect[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 3
        udg_PurpleHeroSelect[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 3
        udg_YellowHeroSelect[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 3
        udg_OrangeHeroSelect[i] = false
        i = i + 1
    endloop
    udg_Random_Chance = 0
    udg_SH_Area = 0
    udg_SH_Area_Increasement = 0
    udg_SH_Damage = 0
    udg_SH_Damage_Increasement = 0
    udg_SH_ManaBoost = 0
    udg_SH_ManaBoost_Increasement = 0
    udg_SH_HealthBoost = 0
    udg_SH_HealthBoost_Increasement = 0
    udg_SH_Group = CreateGroup()
    udg_RainOfFire_No = 0
    udg_A_Inventory_FirstEmpty_Player1 = 0
    udg_Inventory_Found_Slot = false
    i = 0
    loop
        exitwhen i > 1
        udg_A_Inventory_Item_ID_Player1[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_Inventory_Empty_Player1[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Weapon_Item_Level_1[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Chest_Item_Level_1[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Potion_Item_Level_1[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Ress_Item_Level_1[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Helmet_Item_Level_1[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Shoulders_Item_Level_1[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Neckless_Item_Level_1[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Gloves_Item_Level_1[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Pants_Item_Level_1[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Belt_Item_Level_1[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Boots_Item_Level_1[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Ring_Item_Level_1[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_Inventory_Selected_True_False[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_Inventory_Selected_Slot[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_Inventory_Selected_Is_True[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_Inventory_Revive_Count[i] = 0
        i = i + 1
    endloop
    udg_TempInt = 0
    udg_Inventory_Camera_Test = CreateTimer()
    i = 0
    loop
        exitwhen i > 1
        udg_Inventory_Player_Is_Viewing[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 6
        udg_Inventory_Ress_Removed[i] = false
        i = i + 1
    endloop
    udg_A_Inventory_FirstEmpty_Player2 = 0
    i = 0
    loop
        exitwhen i > 1
        udg_A_Inventory_Item_ID_Player2[i] = 0
        i = i + 1
    endloop
    udg_A_Inventory_FirstEmpty_Player3 = 0
    i = 0
    loop
        exitwhen i > 1
        udg_A_Inventory_Item_ID_Player3[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Weapon_Item_Level_2[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Weapon_Item_Level_3[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Weapon_Item_Level_5[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Weapon_Item_Level_6[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Weapon_Item_Level_4[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_Inventory_Empty_Player3[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_Inventory_Empty_Player2[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Belt_Item_Level_2[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Belt_Item_Level_3[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Belt_Item_Level_4[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Belt_Item_Level_5[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Belt_Item_Level_6[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Boots_Item_Level_2[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Boots_Item_Level_3[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Boots_Item_Level_4[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Boots_Item_Level_5[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Boots_Item_Level_6[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Chest_Item_Level_2[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Chest_Item_Level_3[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Chest_Item_Level_4[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Chest_Item_Level_5[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Chest_Item_Level_6[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Gloves_Item_Level_2[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Gloves_Item_Level_3[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Gloves_Item_Level_4[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Gloves_Item_Level_5[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Gloves_Item_Level_6[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Helmet_Item_Level_2[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Helmet_Item_Level_3[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Helmet_Item_Level_4[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Helmet_Item_Level_5[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Helmet_Item_Level_6[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Neckless_Item_Level_2[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Neckless_Item_Level_3[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Neckless_Item_Level_4[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Neckless_Item_Level_5[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Neckless_Item_Level_6[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Pants_Item_Level_2[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Pants_Item_Level_3[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Pants_Item_Level_4[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Pants_Item_Level_5[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Pants_Item_Level_6[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Potion_Item_Level_2[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Potion_Item_Level_3[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Potion_Item_Level_4[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Potion_Item_Level_5[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Potion_Item_Level_6[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Ress_Item_Level_2[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Ress_Item_Level_3[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Ress_Item_Level_4[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Ress_Item_Level_5[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Ress_Item_Level_6[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Ring_Item_Level_2[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Ring_Item_Level_3[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Ring_Item_Level_4[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Ring_Item_Level_5[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Ring_Item_Level_6[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Shoulders_Item_Level_2[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Shoulders_Item_Level_3[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Shoulders_Item_Level_4[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Shoulders_Item_Level_5[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Shoulders_Item_Level_6[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Inventory_Item_ID_Player4[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Inventory_Item_ID_Player5[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_A_Inventory_Item_ID_Player6[i] = 0
        i = i + 1
    endloop
    udg_A_Inventory_FirstEmpty_Player4 = 0
    udg_A_Inventory_FirstEmpty_Player5 = 0
    udg_A_Inventory_FirstEmpty_Player6 = 0
    i = 0
    loop
        exitwhen i > 1
        udg_Inventory_Empty_Player4[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_Inventory_Empty_Player5[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_Inventory_Empty_Player6[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 6
        udg_Colour[i] = ""
        i = i + 1
    endloop
    udg_TempBoolean = false
    i = 0
    loop
        exitwhen i > 1
        udg_ReviveAlreadyInUse[i] = false
        i = i + 1
    endloop
    udg_GameHandicap = 100.00
    udg_XPHandicap = 100.00
    i = 0
    loop
        exitwhen i > 6
        udg_BarbarianRageDrainTimr[i] = 0
        i = i + 1
    endloop
    udg_Camera_Distance = 0
    udg_TP_Falling_Rocks = 0
    udg_z = 0
    udg_CurrentIndex = 0
    udg_MM_FreeIndex = 0
    i = 0
    loop
        exitwhen i > 1
        udg_MM_AvailableIndexes[i] = 0
        i = i + 1
    endloop
    udg_MM_MaxIndex = 0
    udg_MM_MaxInstance = 0
    i = 0
    loop
        exitwhen i > 1
        udg_MM_Instances[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_MM_SpellLevel[i] = 0
        i = i + 1
    endloop
    udg_MM_Timer = CreateTimer()
    i = 0
    loop
        exitwhen i > 6
        udg_Time_Shield_Level[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 6
        udg_Cleave_Level[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 6
        udg_TimeShield_Lvl[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 6
        udg_FlameStrike_Lvl[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_HeroIsRevivable[i] = false
        i = i + 1
    endloop
    udg_Boss_HP = 0
    udg_No_of_players = 0
    i = 0
    loop
        exitwhen i > 6
        udg_DeathCam_CurrentHero[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_DisablingDueCinematic[i] = false
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 100
        udg_blood_sfx[i] = ""
        i = i + 1
    endloop
    udg_blood_sfx_counter = 0
    i = 0
    loop
        exitwhen i > 7
        udg_Damage[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 6
        udg_PlayerSelectsUnit[i] = false
        i = i + 1
    endloop
    udg_TempUnitGroup = CreateGroup()
    i = 0
    loop
        exitwhen i > 6
        udg_PlayerNames[i] = ""
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 1
        udg_DisableRepick[i] = false
        i = i + 1
    endloop
    udg_TurnCameraOff = false
    i = 0
    loop
        exitwhen i > 6
        udg_PlayerViewing[i] = 0
        i = i + 1
    endloop
    i = 0
    loop
        exitwhen i > 40
        udg_BossDamageGroup[i] = CreateGroup()
        i = i + 1
    endloop
endfunction

function InitCustomTriggers
    InitTrig_Player_Leaves()
    TriggerAddAction(gg_trg_Players_Default, function Trig_Players_Default_Actions)
    TriggerAddAction(gg_trg_PlayerAutoAdjust, function Trig_PlayerAutoAdjust_Actions)
    InitTrig_AutoAdjust()
    TriggerAddAction(gg_trg_PlayerDifficulty, function Trig_PlayerDifficulty_Actions)
    TriggerAddAction(gg_trg_Players_1, function Trig_Players_1_Actions)
    TriggerAddAction(gg_trg_Players_2, function Trig_Players_2_Actions)
    TriggerAddAction(gg_trg_Players_3, function Trig_Players_3_Actions)
    TriggerAddAction(gg_trg_Players_4, function Trig_Players_4_Actions)
    TriggerAddAction(gg_trg_Players_5, function Trig_Players_5_Actions)
    TriggerAddAction(gg_trg_Players_6, function Trig_Players_6_Actions)
    InitTrig_Dance()
    InitTrig_Full_refill()
    TriggerAddAction(gg_trg_Temp, function Trig_Temp_Actions)
    InitTrig_Boss_Music()
    TriggerAddAction(gg_trg_Cinematic, function Trig_Cinematic_Actions)
    InitTrig_Barbarian_Mana_Leak()
    InitTrig_Witch_Doctor_Mana_Recovery()
    InitTrig_Wizard_Mana_Recovery()
    InitTrig_Monk_Mana_Recovery()
    TriggerAddAction(gg_trg_Setup_Triggers, function Trig_Setup_Triggers_Actions)
    InitTrig_ColourFix()
    InitTrig_Setup()
    TriggerAddAction(gg_trg_Unit_Resizing, function Trig_Unit_Resizing_Actions)
    TriggerAddAction(gg_trg_DropItems, function Trig_DropItems_Actions)
    InitTrig_Set_Item_Variables_IMPORTANT()
    TriggerAddAction(gg_trg_Inventory_Variables_ALSO_IMPORTANT, function Trig_Inventory_Variables_ALSO_IMPORTANT_Actions)
    InitTrig_Set_Unit_ID()
    InitTrig_ItemPickup_P1_vJass()
    InitTrig_ItemPickup_P2_vJass()
    InitTrig_ItemPickup_P3_vJass()
    InitTrig_ItemPickup_P4_vJass()
    InitTrig_ItemPickup_P5_vJass()
    InitTrig_ItemPickup_P6_vJass()
    InitTrig_Inventory_P1_vJass()
    InitTrig_Inventory_P2_vJass()
    InitTrig_Inventory_P3_vJass()
    InitTrig_Inventory_P4_vJass()
    InitTrig_Inventory_P5_vJass()
    InitTrig_Inventory_P6_vJass()
    InitTrig_Inventory_Switch_Camera()
    InitTrig_Inventory_Camera()
    InitTrig_Inventory_Use_potion()
    InitTrig_Skeleton_King_Intro()
    InitTrig_SK_Summon_1()
    InitTrig_SK_Summon_2()
    InitTrig_SK_Summon_3()
    InitTrig_SK_Random_Movement()
    InitTrig_SK_Inferno_1()
    InitTrig_SK_Inferno_2()
    InitTrig_SK_Death()
    InitTrig_Ghouls()
    InitTrig_Zombies()
    InitTrig_Zombies_02()
    InitTrig_Zombies_Jeremiah_Death()
    InitTrig_Beserkers()
    InitTrig_Summoners()
    InitTrig_Dark_Summoners()
    InitTrig_Grotesque()
    InitTrig_Zombies_03()
    InitTrig_Skeleton_Archer()
    InitTrig_Khazra()
    InitTrig_Mammoth()
    InitTrig_Skeleton_Guard()
    InitTrig_Crypt_Warrior()
    InitTrig_Summoners_02()
    InitTrig_Voidwalker()
    InitTrig_Crypt_Warrior_Boss()
    InitTrig_Thousand_Pounder()
    InitTrig_Skeleton_King_Dies()
    InitTrig_The_unburied()
    InitTrig_The_unburied_lower()
    InitTrig_Boss_Intro()
    InitTrig_Boss_ghoul_waves()
    InitTrig_Boss01_Dies()
    InitTrig_Port01()
    InitTrig_Port02()
    InitTrig_Main_Chamber_Assault()
    InitTrig_TP_Intro()
    InitTrig_TP_Rage()
    InitTrig_Quake01()
    InitTrig_Quake02()
    InitTrig_Decaying_Room()
    InitTrig_TP_Death()
    InitTrig_Trap_01()
    InitTrig_Trap_02()
    InitTrig_Trap_03()
    InitTrig_Ghoul_Charge()
    InitTrig_Ghoul_Collision()
    InitTrig_Door_Message()
    InitTrig_Dungeon_Ambush()
    InitTrig_Dungeon_Exit()
    InitTrig_Dungeon_Enter()
    InitTrig_Dungeon_Port()
    InitTrig_Chest_Trap()
    InitTrig_Theres_something_in_here()
    InitTrig_zombie_strike()
    InitTrig_Decard_Cain_Rescued()
    InitTrig_SK_Port_01()
    InitTrig_SK_Port_02()
    InitTrig_Bridge_Trigger()
    InitTrig_Fallen_Attack()
    InitTrig_Khazra_Retreat()
    InitTrig_Khazra_Trap()
    InitTrig_Khazra_Bridge_Charge()
    InitTrig_Voidwalker_Death()
    InitTrig_Chest_Gate()
    InitTrig_WaterCave_Shortcut()
    InitTrig_WaterCave_Shortcut_2()
    InitTrig_Trigger()
    InitTrig_Pre_Zombie_Strike()
    InitTrig_Pause_Trees()
    InitTrig_Enters_Boss_Arena()
    InitTrig_Trees_Die()
    InitTrig_Intro_Triggers()
    InitTrig_Charger()
    InitTrig_Charger_2()
    InitTrig_Charger_3()
    InitTrig_Charger_4()
    InitTrig_Charger_5()
    InitTrig_Charger_6()
    InitTrig_Summon_Minions()
    InitTrig_Summon_Minions_2()
    InitTrig_Boss_Dies()
    InitTrig_Rain_of_Fire()
    InitTrig_Grotesque_Death()
    InitTrig_General_Blood_SFX()
    InitTrig_Skeleton_Death_SFX()
    InitTrig_Unburied_Death()
    InitTrig_Zombie_Jeremiah()
    InitTrig_Selection_Camera()
    InitTrig_Hero_Pick()
    InitTrig_Hero_Selection()
    InitTrig_Hero_Repick()
    InitTrig_Disable_Repick()
    InitTrig_Seven_Sided_Strike()
    InitTrig_Hundred_Fists()
    InitTrig_Impen()
    InitTrig_Mirror_Image()
    InitTrig_WD_Summoning_Book()
    InitTrig_Healing_Globe_Pickup()
    InitTrig_Mana_Globe_Pickup()
    InitTrig_Whirlwind_Optimised()
    InitTrig_shockwave()
    InitTrig_Pulse_Wizard()
    InitTrig_Ground_Stomp()
    InitTrig_Time_Shield_Optimised()
    InitTrig_Cleave()
    InitTrig_Dispatch()
    InitTrig_Flaming_Pets()
    InitTrig_Charge_Ability()
    InitTrig_Fire_Bomb()
    InitTrig_Energy_Strike()
    InitTrig_Soul_Harvest_SFX()
    InitTrig_Shockwave1()
    TriggerAddAction(gg_trg_Shockwave2, function Trig_Shockwave2_Actions)
    InitTrig_Shockwave3()
    InitTrig_Barbarian_Fury_Gain()
    InitTrig_Barbarian_Rage_Gain()
    InitTrig_Barbarian_Rage_Fix()
    InitTrig_Combo_Shout()
    InitTrig_Combo_Axe_Throw()
    InitTrig_Combo_Onslaught()
    InitTrig_Combo_Axe_Throw_Copy()
    InitTrig_Chest_Drop_01()
    InitTrig_Chest_Drop_02()
    InitTrig_Chest_Drop_03()
    InitTrig_Chest_Drop_04()
    InitTrig_Chest_Drop_05()
    InitTrig_Chest_Drop_06()
    InitTrig_Ghoul()
    InitTrig_Greater_Ghoul()
    InitTrig_Enraged_Ghoul()
    InitTrig_Lesser_Zombie()
    InitTrig_Greater_Zombie()
    InitTrig_Dark_Beserker()
    InitTrig_Unburied()
    InitTrig_Lamprey()
    InitTrig_Activated_Vessel()
    InitTrig_Skeleton_Guards()
    InitTrig_Ghoul_Higher_Level()
    InitTrig_Orange_Zombies()
    InitTrig_Blue_Poison_Zombies()
    InitTrig_Khazra_Warrior()
    InitTrig_Starving_Mammoth()
    InitTrig_Armoured_Skeletons()
    InitTrig_Greater_Unburied()
    InitTrig_Gnarled_Walker()
    InitTrig_Basic_Skeleton_Archer()
    InitTrig_Skeleton_Guards_Archers()
    InitTrig_Greater_Skeleton_Guards()
    InitTrig_Dark_Cultist()
    InitTrig_Dark_Summoner()
    InitTrig_Greater_Dark_Summoner()
    InitTrig_Deepground_Ghost()
    InitTrig_Grotesque2()
    TriggerAddAction(gg_trg_Cast_A_Knockback, function Trig_Cast_A_Knockback_Actions)
    InitTrig_Get_Knockback()
    InitTrig_Sample_Meele_Knockback_Spell()
    InitTrig_Sample_Meele_Knockback_Spell_Copy()
    InitTrig_SK_Shockwave()
    InitTrig_Warstomp()
    InitTrig_Warstomp_Copy()
    InitTrig_Warstomp_NH()
    InitTrig_Slam()
    InitTrig_Pulse()
    InitTrig_Left_Switch_Between_Heroes()
    InitTrig_SH_Cast()
    InitTrig_SH_Effect()
    InitTrig_Normal_Revival()
    InitTrig_Team_Death()
endfunction

function main
    InitGlobals()
    InitCustomTriggers()
    ConditionalTriggerExecute(gg_trg_Players_Default)
    ConditionalTriggerExecute(gg_trg_Setup_Triggers)
    ConditionalTriggerExecute(gg_trg_Setup)
    ConditionalTriggerExecute(gg_trg_Unit_Resizing)
    ConditionalTriggerExecute(gg_trg_Inventory_Variables_ALSO_IMPORTANT)
endfunction
