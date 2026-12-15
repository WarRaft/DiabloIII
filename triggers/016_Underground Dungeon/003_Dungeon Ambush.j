//===========================================================================
// Trigger: Dungeon Ambush
//===========================================================================

function Trig_Dungeon_Ambush_Actions
    group l__g1
    unit l__u1
    group l__g2
    unit l__u2
    group l__g3
    unit l__u3
    group l__g4
    unit l__u4
    group l__g5
    unit l__u5
    group l__g6
    unit l__u6
    group l__g7
    unit l__u7
    group l__g8
    unit l__u8
    DisableTrigger(GetTriggeringTrigger())
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_1796")
    TriggerSleepAction(3.00)
    RemoveDestructable(gg_dest_YTfb_1074)
    RemoveDestructable(gg_dest_YTfb_1075)
    CreateNUnitsAtLoc(8, 'nmcf', Player(11), GetRectCenter(gg_rct_Rect_004), bj_UNIT_FACING)
    CreateNUnitsAtLoc(4, 'n00J', Player(11), GetRectCenter(gg_rct_Rect_004), bj_UNIT_FACING)
    CreateNUnitsAtLoc(8, 'nmcf', Player(11), GetRectCenter(gg_rct_Rect_006), bj_UNIT_FACING)
    CreateNUnitsAtLoc(4, 'n00J', Player(11), GetRectCenter(gg_rct_Rect_006), bj_UNIT_FACING)
    CreateNUnitsAtLoc(8, 'nmcf', Player(11), GetRectCenter(gg_rct_Rect_005), bj_UNIT_FACING)
    CreateNUnitsAtLoc(4, 'n00J', Player(11), GetRectCenter(gg_rct_Rect_005), bj_UNIT_FACING)
    CreateNUnitsAtLoc(8, 'nmcf', Player(11), GetRectCenter(gg_rct_Rect_020), bj_UNIT_FACING)
    CreateNUnitsAtLoc(4, 'n00J', Player(11), GetRectCenter(gg_rct_Rect_020), bj_UNIT_FACING)
    l__g1 = GetUnitsInRectMatching(gg_rct_Rect_005, null)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        IssuePointOrderLoc( l__u1, "attack", GetRectCenter(gg_rct_Rect_001) )
    endloop
    DestroyGroup(l__g1)
    l__g2 = GetUnitsInRectMatching(gg_rct_Rect_020, null)
    loop
        l__u2 = FirstOfGroup(l__g2)
        exitwhen l__u2 == null
        GroupRemoveUnit(l__g2, l__u2)
        IssuePointOrderLoc( l__u2, "attack", GetRectCenter(gg_rct_Rect_001) )
    endloop
    DestroyGroup(l__g2)
    l__g3 = GetUnitsInRectMatching(gg_rct_Rect_004, null)
    loop
        l__u3 = FirstOfGroup(l__g3)
        exitwhen l__u3 == null
        GroupRemoveUnit(l__g3, l__u3)
        IssuePointOrderLoc( l__u3, "attack", GetRectCenter(gg_rct_Rect_001) )
    endloop
    DestroyGroup(l__g3)
    l__g4 = GetUnitsInRectMatching(gg_rct_Rect_006, null)
    loop
        l__u4 = FirstOfGroup(l__g4)
        exitwhen l__u4 == null
        GroupRemoveUnit(l__g4, l__u4)
        IssuePointOrderLoc( l__u4, "attack", GetRectCenter(gg_rct_Rect_001) )
    endloop
    DestroyGroup(l__g4)
    TriggerSleepAction(12.00)
    CreateNUnitsAtLoc(5, 'nmcf', Player(11), GetRectCenter(gg_rct_Rect_004), bj_UNIT_FACING)
    CreateNUnitsAtLoc(5, 'nmcf', Player(11), GetRectCenter(gg_rct_Rect_006), bj_UNIT_FACING)
    CreateNUnitsAtLoc(5, 'nmcf', Player(11), GetRectCenter(gg_rct_Rect_005), bj_UNIT_FACING)
    CreateNUnitsAtLoc(5, 'nmcf', Player(11), GetRectCenter(gg_rct_Rect_020), bj_UNIT_FACING)
    l__g5 = GetUnitsInRectMatching(gg_rct_Rect_020, null)
    loop
        l__u5 = FirstOfGroup(l__g5)
        exitwhen l__u5 == null
        GroupRemoveUnit(l__g5, l__u5)
        IssuePointOrderLoc( l__u5, "attack", GetRectCenter(gg_rct_Rect_001) )
    endloop
    DestroyGroup(l__g5)
    l__g6 = GetUnitsInRectMatching(gg_rct_Rect_005, null)
    loop
        l__u6 = FirstOfGroup(l__g6)
        exitwhen l__u6 == null
        GroupRemoveUnit(l__g6, l__u6)
        IssuePointOrderLoc( l__u6, "attack", GetRectCenter(gg_rct_Rect_001) )
    endloop
    DestroyGroup(l__g6)
    l__g7 = GetUnitsInRectMatching(gg_rct_Rect_004, null)
    loop
        l__u7 = FirstOfGroup(l__g7)
        exitwhen l__u7 == null
        GroupRemoveUnit(l__g7, l__u7)
        IssuePointOrderLoc( l__u7, "attack", GetRectCenter(gg_rct_Rect_001) )
    endloop
    DestroyGroup(l__g7)
    l__g8 = GetUnitsInRectMatching(gg_rct_Rect_006, null)
    loop
        l__u8 = FirstOfGroup(l__g8)
        exitwhen l__u8 == null
        GroupRemoveUnit(l__g8, l__u8)
        IssuePointOrderLoc( l__u8, "attack", GetRectCenter(gg_rct_Rect_001) )
    endloop
    DestroyGroup(l__g8)
endfunction

//===========================================================================
trigger gg_trg_Dungeon_Ambush = CreateTrigger()

function InitTrig_Dungeon_Ambush
    TriggerRegisterEnterRectSimple(gg_trg_Dungeon_Ambush, gg_rct_Rect_001)
    TriggerAddCondition(gg_trg_Dungeon_Ambush, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_Dungeon_Ambush, function Trig_Dungeon_Ambush_Actions)
endfunction
