//===========================================================================
// Trigger: Pre Zombie Strike
//===========================================================================

function Trig_Pre_Zombie_Strike_Actions
    group l__g1
    unit l__u1
    group l__g2
    unit l__u2
    DisableTrigger(GetTriggeringTrigger())
    l__g1 = GetUnitsInRectMatching(gg_rct_Rect_121, null)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        IssuePointOrderLoc( l__u1, "attack", GetRectCenter(gg_rct_Rect_053) )
    endloop
    DestroyGroup(l__g1)
    l__g2 = GetUnitsInRectMatching(gg_rct_Rect_122, null)
    loop
        l__u2 = FirstOfGroup(l__g2)
        exitwhen l__u2 == null
        GroupRemoveUnit(l__g2, l__u2)
        IssuePointOrderLoc( l__u2, "attack", GetRectCenter(gg_rct_Rect_053) )
    endloop
    DestroyGroup(l__g2)
endfunction

//===========================================================================
trigger gg_trg_Pre_Zombie_Strike = CreateTrigger()

function InitTrig_Pre_Zombie_Strike
    TriggerRegisterEnterRectSimple(gg_trg_Pre_Zombie_Strike, gg_rct_Rect_123)
    TriggerAddCondition(gg_trg_Pre_Zombie_Strike, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_Pre_Zombie_Strike, function Trig_Pre_Zombie_Strike_Actions)
endfunction
