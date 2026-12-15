//===========================================================================
// Trigger: Fallen Attack
//===========================================================================

function Trig_Fallen_Attack_Actions
    group l__g1
    unit l__u1
    DisableTrigger(GetTriggeringTrigger())
    l__g1 = GetUnitsInRectMatching(gg_rct_Rect_180, null)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        IssuePointOrderLoc( l__u1, "attack", GetRectCenter(gg_rct_Region_084) )
    endloop
    DestroyGroup(l__g1)
endfunction

//===========================================================================
trigger gg_trg_Fallen_Attack = CreateTrigger()

function InitTrig_Fallen_Attack
    DisableTrigger(gg_trg_Fallen_Attack)
    TriggerRegisterEnterRectSimple(gg_trg_Fallen_Attack, gg_rct_Rect_001)
    TriggerAddCondition(gg_trg_Fallen_Attack, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_Fallen_Attack, function Trig_Fallen_Attack_Actions)
endfunction
