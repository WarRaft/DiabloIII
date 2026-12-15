//===========================================================================
// Trigger: TP Rage
//===========================================================================
function Trig_TP_Rage_Conditions returns boolean
    return not ( not ( GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) <= 20000.00 * udg_Boss_HP * 0.50 ) )
endfunction

function Trig_TP_Rage_Actions
    group l__g1
    unit l__u1
    group l__g2
    unit l__u2
    group l__g3
    unit l__u3
    DisableTrigger(GetTriggeringTrigger())
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 4.00, "TRIGSTR_2469")
    PauseUnit(gg_unit_n004_0142, true)
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n004_0142, "Abilities\\Spells\\NightElf\\BattleRoar\\RoarCaster.mdl")
    SetUnitAnimation(gg_unit_n004_0142, "Stand - 3")
    SetUnitColor(gg_unit_n004_0142, PLAYER_COLOR_ORANGE)
    UnitAddAbility(gg_unit_n004_0142, 'A00Z')
    UnitAddAbility(gg_unit_n004_0142, 'A013')
    SetUnitMoveSpeed(gg_unit_n004_0142, 240.00)
    UnitAddAbility(gg_unit_n004_0142, 'Acht')
    UnitAddAbility(gg_unit_n004_0142, 'A01G')
    UnitRemoveAbility(gg_unit_n004_0142, 'ACct')
    UnitAddAbility(GetTriggerUnit(), 'A04D')
    TriggerSleepAction(2.00)
    PauseUnit(gg_unit_n004_0142, false)
    ModifyGateBJ(bj_GATEOPERATION_DESTROY, gg_dest_ATg1_1708)
    CreateNUnitsAtLoc(12, 'n00Q', Player(10), GetRectCenter(gg_rct_Rect_080), bj_UNIT_FACING)
    l__g1 = GetUnitsInRectMatching(gg_rct_Rect_080, null)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        IssuePointOrderLoc( l__u1, "attack", GetUnitLoc(gg_unit_n004_0142) )
        SetUnitColor(l__u1, GetPlayerColor(Player(5)))
    endloop
    DestroyGroup(l__g1)
    TriggerSleepAction(6.00)
    CreateNUnitsAtLoc(12, 'n00Q', Player(10), GetRectCenter(gg_rct_Rect_080), bj_UNIT_FACING)
    l__g2 = GetUnitsInRectMatching(gg_rct_Rect_080, null)
    loop
        l__u2 = FirstOfGroup(l__g2)
        exitwhen l__u2 == null
        GroupRemoveUnit(l__g2, l__u2)
        IssuePointOrderLoc( l__u2, "attack", GetUnitLoc(gg_unit_n004_0142) )
        SetUnitColor(l__u2, GetPlayerColor(Player(5)))
    endloop
    DestroyGroup(l__g2)
    TriggerSleepAction(6.00)
    CreateNUnitsAtLoc(12, 'n00Q', Player(10), GetRectCenter(gg_rct_Rect_080), bj_UNIT_FACING)
    l__g3 = GetUnitsInRectMatching(gg_rct_Rect_080, null)
    loop
        l__u3 = FirstOfGroup(l__g3)
        exitwhen l__u3 == null
        GroupRemoveUnit(l__g3, l__u3)
        IssuePointOrderLoc( l__u3, "attack", GetUnitLoc(gg_unit_n004_0142) )
        SetUnitColor(l__u3, GetPlayerColor(Player(5)))
    endloop
    DestroyGroup(l__g3)
    IssueImmediateOrder( gg_unit_n004_0142, "stomp" )
endfunction

//===========================================================================
trigger gg_trg_TP_Rage = CreateTrigger()

function InitTrig_TP_Rage
    TriggerRegisterUnitEvent(gg_trg_TP_Rage, gg_unit_n004_0142, EVENT_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_TP_Rage, Condition(function Trig_TP_Rage_Conditions))
    TriggerAddAction(gg_trg_TP_Rage, function Trig_TP_Rage_Actions)
endfunction
