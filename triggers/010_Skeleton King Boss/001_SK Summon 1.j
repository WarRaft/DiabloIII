//===========================================================================
// Trigger: SK Summon 1
//===========================================================================
function Trig_SK_Summon_1_Conditions returns boolean
    return not ( not ( GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) <= 16000.00 * udg_Boss_HP * 0.90 ) )
endfunction

function Trig_SK_Summon_1_Actions
    group l__g1
    unit l__u1
    DisableTrigger(GetTriggeringTrigger())
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n002_0047, "Abilities\\Spells\\NightElf\\BattleRoar\\RoarCaster.mdl")
    udg_SK_Summon[0] = bj_lastCreatedEffect
    TriggerSleepAction(1.00)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_151), "Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl")
    udg_SK_Summon[1] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_151_Copy_3), "Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl")
    udg_SK_Summon[2] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_151_Copy_4), "Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl")
    udg_SK_Summon[3] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_151_Copy_7), "Objects\\Spawnmodels\\NightElf\\NEDeathMedium\\NEDeath.mdl")
    udg_SK_Summon[4] = bj_lastCreatedEffect
    CreateNUnitsAtLocFacingLocBJ(1, 'n00N', Player(10), GetRectCenter(gg_rct_Rect_151), GetUnitLoc(gg_unit_n002_0047))
    CreateNUnitsAtLocFacingLocBJ(1, 'n00N', Player(10), GetRectCenter(gg_rct_Rect_151_Copy_3), GetUnitLoc(gg_unit_n002_0047))
    CreateNUnitsAtLocFacingLocBJ(1, 'n00N', Player(10), GetRectCenter(gg_rct_Rect_151_Copy_4), GetUnitLoc(gg_unit_n002_0047))
    CreateNUnitsAtLocFacingLocBJ(1, 'n00N', Player(10), GetRectCenter(gg_rct_Rect_151_Copy_7), GetUnitLoc(gg_unit_n002_0047))
    l__g1 = GetUnitsInRectMatching(gg_rct_SKArena, null)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        if GetOwningPlayer(l__u1) == Player(10) then
            IssuePointOrderLoc( l__u1, "attack", GetRectCenter(gg_rct_Rect_021_Copy) )
        else
            DoNothing()
        endif
    endloop
    DestroyGroup(l__g1)
    TriggerSleepAction(4.00)
    DestroyEffect(udg_SK_Summon[0])
    DestroyEffect(udg_SK_Summon[1])
    DestroyEffect(udg_SK_Summon[2])
    DestroyEffect(udg_SK_Summon[3])
    DestroyEffect(udg_SK_Summon[4])
endfunction

//===========================================================================
trigger gg_trg_SK_Summon_1 = CreateTrigger()

function InitTrig_SK_Summon_1
    TriggerRegisterUnitEvent(gg_trg_SK_Summon_1, gg_unit_n002_0047, EVENT_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_SK_Summon_1, Condition(function Trig_SK_Summon_1_Conditions))
    TriggerAddAction(gg_trg_SK_Summon_1, function Trig_SK_Summon_1_Actions)
endfunction
