
//===========================================================================
// Trigger: Charger
//===========================================================================
function Trig_Charger_Conditions returns boolean
    return not ( not ( GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) <= 26000.00 * udg_Boss_HP * 0.90 ) )
endfunction

function Trig_Charger_Actions
    group l__g1
    unit l__u1
    group l__g2
    unit l__u2
    group l__g3
    unit l__u3
    group l__g4
    unit l__u4
    DisableTrigger(GetTriggeringTrigger())
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n007_0225, "Abilities\\Spells\\NightElf\\BattleRoar\\RoarCaster.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    UnitRemoveBuffsBJ(bj_REMOVEBUFFS_ALL, gg_unit_n007_0225)
    SetUnitMoveSpeed(gg_unit_n007_0225, 600.00)
    IssuePointOrderLoc( gg_unit_n007_0225, "move", GetRectCenter(gg_rct_Rect_069) )
    SetUnitAnimation(gg_unit_n007_0225, "walk fast")
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(gg_unit_n007_0225), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g1 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g1)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        UnitDamageTarget(GetTriggerUnit(), l__u1, 500.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g1)
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n007_0225, "Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    DestroyGroup (udg_BossDamageGroup[0])
    PolledWait(0.50)
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(gg_unit_n007_0225), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g2 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g2)
    loop
        l__u2 = FirstOfGroup(l__g2)
        exitwhen l__u2 == null
        GroupRemoveUnit(l__g2, l__u2)
        UnitDamageTarget(GetTriggerUnit(), l__u2, 500.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g2)
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n007_0225, "Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    DestroyGroup (udg_BossDamageGroup[0])
    PolledWait(0.50)
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(gg_unit_n007_0225), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g3 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g3)
    loop
        l__u3 = FirstOfGroup(l__g3)
        exitwhen l__u3 == null
        GroupRemoveUnit(l__g3, l__u3)
        UnitDamageTarget(GetTriggerUnit(), l__u3, 500.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g3)
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n007_0225, "Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    DestroyGroup (udg_BossDamageGroup[0])
    PolledWait(0.50)
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(gg_unit_n007_0225), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g4 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g4)
    loop
        l__u4 = FirstOfGroup(l__g4)
        exitwhen l__u4 == null
        GroupRemoveUnit(l__g4, l__u4)
        UnitDamageTarget(GetTriggerUnit(), l__u4, 500.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g4)
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n007_0225, "Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    DestroyGroup (udg_BossDamageGroup[0])
    IssueImmediateOrder( gg_unit_n007_0225, "stop" )
endfunction

//===========================================================================
trigger gg_trg_Charger = CreateTrigger()

function InitTrig_Charger
    TriggerRegisterUnitEvent(gg_trg_Charger, gg_unit_n007_0225, EVENT_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Charger, Condition(function Trig_Charger_Conditions))
    TriggerAddAction(gg_trg_Charger, function Trig_Charger_Actions)
endfunction
