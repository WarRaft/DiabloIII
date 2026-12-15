//===========================================================================
// Trigger: SK Summon 2
//===========================================================================
function Trig_SK_Summon_2_Conditions returns boolean
    return not ( not ( GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) <= 16000.00 * udg_Boss_HP * 0.50 ) )
endfunction

function Trig_SK_Summon_2_Actions
    DisableTrigger(GetTriggeringTrigger())
    EnableTrigger(gg_trg_SK_Random_Movement)
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_1299")
    PauseUnit(gg_unit_n002_0047, true)
    SetUnitAnimation(gg_unit_n002_0047, "stand channel")
    AddSpecialEffectLocBJ(GetUnitLoc(gg_unit_n002_0047), "Abilities\\Spells\\Undead\\RegenerationAura\\ObsidianRegenAura.mdl")
    udg_SK_Wrath_SFX[8] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_144_Copy), "Abilities\\Spells\\Human\\CloudOfFog\\CloudOfFog.mdl")
    udg_SK_Wrath_SFX[9] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_144), "Abilities\\Spells\\Human\\CloudOfFog\\CloudOfFog.mdl")
    udg_SK_Wrath_SFX[10] = bj_lastCreatedEffect
    TriggerSleepAction(2)
    CreateNUnitsAtLocFacingLocBJ(1, 'n00M', Player(10), GetUnitLoc(gg_unit_n002_0047), GetUnitLoc(GetTriggerUnit()))
    udg_SK_Wrath[0] = bj_lastCreatedUnit
    TriggerSleepAction(0.10)
    CreateNUnitsAtLocFacingLocBJ(1, 'n00M', Player(10), GetUnitLoc(gg_unit_n002_0047), GetUnitLoc(GetTriggerUnit()))
    udg_SK_Wrath[1] = bj_lastCreatedUnit
    TriggerSleepAction(0.10)
    CreateNUnitsAtLocFacingLocBJ(1, 'n00M', Player(10), GetUnitLoc(gg_unit_n002_0047), GetUnitLoc(GetTriggerUnit()))
    udg_SK_Wrath[2] = bj_lastCreatedUnit
    TriggerSleepAction(0.10)
    CreateNUnitsAtLocFacingLocBJ(1, 'n00M', Player(10), GetUnitLoc(gg_unit_n002_0047), GetUnitLoc(GetTriggerUnit()))
    udg_SK_Wrath[3] = bj_lastCreatedUnit
    TriggerSleepAction(0.10)
    CreateNUnitsAtLocFacingLocBJ(1, 'n00M', Player(10), GetUnitLoc(gg_unit_n002_0047), GetUnitLoc(GetTriggerUnit()))
    udg_SK_Wrath[4] = bj_lastCreatedUnit
    TriggerSleepAction(0.10)
    CreateNUnitsAtLocFacingLocBJ(1, 'n00M', Player(10), GetUnitLoc(gg_unit_n002_0047), GetUnitLoc(GetTriggerUnit()))
    udg_SK_Wrath[5] = bj_lastCreatedUnit
    TriggerSleepAction(0.10)
    CreateNUnitsAtLocFacingLocBJ(1, 'n00M', Player(10), GetUnitLoc(gg_unit_n002_0047), GetUnitLoc(GetTriggerUnit()))
    udg_SK_Wrath[6] = bj_lastCreatedUnit
    TriggerSleepAction(0.10)
    CreateNUnitsAtLocFacingLocBJ(1, 'n00M', Player(10), GetUnitLoc(gg_unit_n002_0047), GetUnitLoc(GetTriggerUnit()))
    udg_SK_Wrath[7] = bj_lastCreatedUnit
    TriggerSleepAction(8.00)
    AddSpecialEffectLocBJ(GetUnitLoc(udg_SK_Wrath[0]), "Units\\NightElf\\Wisp\\WispExplode.mdl")
    udg_SK_Wrath_SFX[0] = bj_lastCreatedEffect
    UnitDamagePointLoc(gg_unit_n002_0047, 0, 200.00, GetUnitLoc(udg_SK_Wrath[0]), 250.00, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_NORMAL)
    KillUnit(udg_SK_Wrath[0])
    TriggerSleepAction(0.30)
    AddSpecialEffectLocBJ(GetUnitLoc(udg_SK_Wrath[1]), "Units\\NightElf\\Wisp\\WispExplode.mdl")
    udg_SK_Wrath_SFX[1] = bj_lastCreatedEffect
    UnitDamagePointLoc(gg_unit_n002_0047, 0, 200.00, GetUnitLoc(udg_SK_Wrath[1]), 250.00, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_NORMAL)
    KillUnit(udg_SK_Wrath[1])
    TriggerSleepAction(0.30)
    AddSpecialEffectLocBJ(GetUnitLoc(udg_SK_Wrath[2]), "Units\\NightElf\\Wisp\\WispExplode.mdl")
    udg_SK_Wrath_SFX[2] = bj_lastCreatedEffect
    UnitDamagePointLoc(gg_unit_n002_0047, 0, 200.00, GetUnitLoc(udg_SK_Wrath[2]), 250.00, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_NORMAL)
    KillUnit(udg_SK_Wrath[2])
    TriggerSleepAction(0.30)
    AddSpecialEffectLocBJ(GetUnitLoc(udg_SK_Wrath[3]), "Units\\NightElf\\Wisp\\WispExplode.mdl")
    udg_SK_Wrath_SFX[3] = bj_lastCreatedEffect
    UnitDamagePointLoc(gg_unit_n002_0047, 0, 200.00, GetUnitLoc(udg_SK_Wrath[3]), 250.00, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_NORMAL)
    KillUnit(udg_SK_Wrath[3])
    TriggerSleepAction(0.30)
    AddSpecialEffectLocBJ(GetUnitLoc(udg_SK_Wrath[4]), "Units\\NightElf\\Wisp\\WispExplode.mdl")
    udg_SK_Wrath_SFX[4] = bj_lastCreatedEffect
    UnitDamagePointLoc(gg_unit_n002_0047, 0, 200.00, GetUnitLoc(udg_SK_Wrath[4]), 250.00, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_NORMAL)
    KillUnit(udg_SK_Wrath[4])
    TriggerSleepAction(0.30)
    AddSpecialEffectLocBJ(GetUnitLoc(udg_SK_Wrath[5]), "Units\\NightElf\\Wisp\\WispExplode.mdl")
    udg_SK_Wrath_SFX[5] = bj_lastCreatedEffect
    UnitDamagePointLoc(gg_unit_n002_0047, 0, 200.00, GetUnitLoc(udg_SK_Wrath[5]), 250.00, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_NORMAL)
    KillUnit(udg_SK_Wrath[5])
    TriggerSleepAction(0.30)
    AddSpecialEffectLocBJ(GetUnitLoc(udg_SK_Wrath[6]), "Units\\NightElf\\Wisp\\WispExplode.mdl")
    udg_SK_Wrath_SFX[6] = bj_lastCreatedEffect
    UnitDamagePointLoc(gg_unit_n002_0047, 0, 200.00, GetUnitLoc(udg_SK_Wrath[6]), 250.00, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_NORMAL)
    KillUnit(udg_SK_Wrath[6])
    TriggerSleepAction(0.30)
    AddSpecialEffectLocBJ(GetUnitLoc(udg_SK_Wrath[7]), "Units\\NightElf\\Wisp\\WispExplode.mdl")
    udg_SK_Wrath_SFX[7] = bj_lastCreatedEffect
    UnitDamagePointLoc(gg_unit_n002_0047, 0, 200.00, GetUnitLoc(udg_SK_Wrath[7]), 250.00, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_NORMAL)
    KillUnit(udg_SK_Wrath[7])
    TriggerSleepAction(1.00)
    PauseUnit(gg_unit_n002_0047, false)
    SetUnitInvulnerable(gg_unit_n002_0047, false)
    DestroyEffect(udg_SK_Wrath_SFX[0])
    DestroyEffect(udg_SK_Wrath_SFX[1])
    DestroyEffect(udg_SK_Wrath_SFX[2])
    DestroyEffect(udg_SK_Wrath_SFX[3])
    DestroyEffect(udg_SK_Wrath_SFX[4])
    DestroyEffect(udg_SK_Wrath_SFX[5])
    DestroyEffect(udg_SK_Wrath_SFX[6])
    DestroyEffect(udg_SK_Wrath_SFX[7])
    DestroyEffect(udg_SK_Wrath_SFX[8])
    DestroyEffect(udg_SK_Wrath_SFX[9])
    DestroyEffect(udg_SK_Wrath_SFX[10])
    DisableTrigger(gg_trg_SK_Random_Movement)
endfunction

//===========================================================================
trigger gg_trg_SK_Summon_2 = CreateTrigger()

function InitTrig_SK_Summon_2
    TriggerRegisterUnitEvent(gg_trg_SK_Summon_2, gg_unit_n002_0047, EVENT_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_SK_Summon_2, Condition(function Trig_SK_Summon_2_Conditions))
    TriggerAddAction(gg_trg_SK_Summon_2, function Trig_SK_Summon_2_Actions)
endfunction
