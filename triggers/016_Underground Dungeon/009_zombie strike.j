//===========================================================================
// Trigger: zombie strike
//===========================================================================

function Trig_zombie_strike_Actions
    group l__g1
    unit l__u1
    group l__g2
    unit l__u2
    group l__g3
    unit l__u3
    group l__g4
    unit l__u4
    DisableTrigger(GetTriggeringTrigger())
    CreateNUnitsAtLoc(6, 'n005', Player(11), GetRectCenter(gg_rct_Rect_028), bj_UNIT_FACING)
    CreateNUnitsAtLoc(1, 'n001', Player(11), GetRectCenter(gg_rct_Rect_028), bj_UNIT_FACING)
    l__g1 = GetUnitsInRectMatching(gg_rct_Rect_028, null)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        IssuePointOrderLoc( l__u1, "attack", GetRectCenter(gg_rct_Rect_029) )
    endloop
    DestroyGroup(l__g1)
    TriggerSleepAction(5.00)
    CreateNUnitsAtLoc(6, 'n005', Player(11), GetRectCenter(gg_rct_Rect_028), bj_UNIT_FACING)
    l__g2 = GetUnitsInRectMatching(gg_rct_Rect_028, null)
    loop
        l__u2 = FirstOfGroup(l__g2)
        exitwhen l__u2 == null
        GroupRemoveUnit(l__g2, l__u2)
        IssuePointOrderLoc( l__u2, "attack", GetRectCenter(gg_rct_Rect_029) )
    endloop
    DestroyGroup(l__g2)
    TriggerSleepAction(10.00)
    CreateNUnitsAtLoc(6, 'n005', Player(11), GetRectCenter(gg_rct_Rect_028), bj_UNIT_FACING)
    CreateNUnitsAtLoc(1, 'n001', Player(11), GetRectCenter(gg_rct_Rect_028), bj_UNIT_FACING)
    l__g3 = GetUnitsInRectMatching(gg_rct_Rect_028, null)
    loop
        l__u3 = FirstOfGroup(l__g3)
        exitwhen l__u3 == null
        GroupRemoveUnit(l__g3, l__u3)
        IssuePointOrderLoc( l__u3, "attack", GetRectCenter(gg_rct_Rect_029) )
    endloop
    DestroyGroup(l__g3)
    l__g4 = GetUnitsInRectMatching(gg_rct_Rect_026, null)
    loop
        l__u4 = FirstOfGroup(l__g4)
        exitwhen l__u4 == null
        GroupRemoveUnit(l__g4, l__u4)
        IssuePointOrderLoc( l__u4, "attack", GetRectCenter(gg_rct_Rect_025) )
    endloop
    DestroyGroup(l__g4)
endfunction

//===========================================================================
trigger gg_trg_zombie_strike = CreateTrigger()

function InitTrig_zombie_strike
    TriggerRegisterEnterRectSimple(gg_trg_zombie_strike, gg_rct_Rect_027)
    TriggerAddCondition(gg_trg_zombie_strike, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_zombie_strike, function Trig_zombie_strike_Actions)
endfunction
