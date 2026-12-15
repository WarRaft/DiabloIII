//===========================================================================
// Trigger: SK Summon 3
//===========================================================================
function Trig_SK_Summon_3_Conditions returns boolean
    return not ( not ( GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) <= 16000.00 * udg_Boss_HP * 0.20 ) )
endfunction

function Trig_SK_Summon_3_Actions
    DisableTrigger(GetTriggeringTrigger())
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n002_0047, "Abilities\\Spells\\NightElf\\BattleRoar\\RoarCaster.mdl")
    udg_SK_Summon[0] = bj_lastCreatedEffect
    TriggerSleepAction(1.00)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_151), "Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl")
    udg_SK_Summon[1] = bj_lastCreatedEffect
    CreateNUnitsAtLocFacingLocBJ(1, 'n00N', Player(10), GetRectCenter(gg_rct_Rect_151), GetUnitLoc(gg_unit_n002_0047))
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Rect_021_Copy) )
    TriggerSleepAction(0.20)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_151_Copy_3), "Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl")
    udg_SK_Summon[2] = bj_lastCreatedEffect
    CreateNUnitsAtLocFacingLocBJ(1, 'n00N', Player(10), GetRectCenter(gg_rct_Rect_151_Copy_3), GetUnitLoc(gg_unit_n002_0047))
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Rect_021_Copy) )
    TriggerSleepAction(0.20)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_151_Copy_4), "Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl")
    udg_SK_Summon[3] = bj_lastCreatedEffect
    CreateNUnitsAtLocFacingLocBJ(1, 'n00N', Player(10), GetRectCenter(gg_rct_Rect_151_Copy_4), GetUnitLoc(gg_unit_n002_0047))
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Rect_021_Copy) )
    TriggerSleepAction(0.20)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_151_Copy_7), "Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl")
    udg_SK_Summon[4] = bj_lastCreatedEffect
    CreateNUnitsAtLocFacingLocBJ(1, 'n00N', Player(10), GetRectCenter(gg_rct_Rect_151_Copy_7), GetUnitLoc(gg_unit_n002_0047))
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Rect_021_Copy) )
    TriggerSleepAction(0.20)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_151_Copy), "Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl")
    udg_SK_Summon[5] = bj_lastCreatedEffect
    CreateNUnitsAtLocFacingLocBJ(1, 'u009', Player(10), GetRectCenter(gg_rct_Rect_151_Copy), GetUnitLoc(gg_unit_n002_0047))
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Rect_021_Copy) )
    TriggerSleepAction(0.20)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_151_Copy_2), "Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl")
    udg_SK_Summon[6] = bj_lastCreatedEffect
    CreateNUnitsAtLocFacingLocBJ(1, 'u009', Player(10), GetRectCenter(gg_rct_Rect_151_Copy_2), GetUnitLoc(gg_unit_n002_0047))
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Rect_021_Copy) )
    TriggerSleepAction(0.20)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_151_Copy_5), "Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl")
    udg_SK_Summon[7] = bj_lastCreatedEffect
    CreateNUnitsAtLocFacingLocBJ(1, 'u009', Player(10), GetRectCenter(gg_rct_Rect_151_Copy_5), GetUnitLoc(gg_unit_n002_0047))
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Rect_021_Copy) )
    TriggerSleepAction(0.20)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_151_Copy_6), "Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl")
    CreateNUnitsAtLocFacingLocBJ(1, 'u009', Player(10), GetRectCenter(gg_rct_Rect_151_Copy_6), GetUnitLoc(gg_unit_n002_0047))
    udg_SK_Summon[8] = bj_lastCreatedEffect
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Rect_021_Copy) )
    TriggerSleepAction(0.20)
    TriggerSleepAction(4.00)
    DestroyEffect(udg_SK_Summon[0])
    DestroyEffect(udg_SK_Summon[1])
    DestroyEffect(udg_SK_Summon[2])
    DestroyEffect(udg_SK_Summon[3])
    DestroyEffect(udg_SK_Summon[4])
    DestroyEffect(udg_SK_Summon[5])
    DestroyEffect(udg_SK_Summon[6])
    DestroyEffect(udg_SK_Summon[7])
    DestroyEffect(udg_SK_Summon[8])
endfunction

//===========================================================================
trigger gg_trg_SK_Summon_3 = CreateTrigger()

function InitTrig_SK_Summon_3
    TriggerRegisterUnitEvent(gg_trg_SK_Summon_3, gg_unit_n002_0047, EVENT_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_SK_Summon_3, Condition(function Trig_SK_Summon_3_Conditions))
    TriggerAddAction(gg_trg_SK_Summon_3, function Trig_SK_Summon_3_Actions)
endfunction
