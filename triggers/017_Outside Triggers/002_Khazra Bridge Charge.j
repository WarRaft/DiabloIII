//===========================================================================
// Trigger: Khazra Bridge Charge
//===========================================================================

function Trig_Khazra_Bridge_Charge_Actions
    group l__g1
    unit l__u1
    DisableTrigger(GetTriggeringTrigger())
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_911")
    l__g1 = GetUnitsInRectMatching(gg_rct_Rect_052, null)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        IssuePointOrderLoc( l__u1, "attack", GetRectCenter(gg_rct_Rect_053) )
    endloop
    DestroyGroup(l__g1)
endfunction

//===========================================================================
trigger gg_trg_Khazra_Bridge_Charge = CreateTrigger()

function InitTrig_Khazra_Bridge_Charge
    TriggerRegisterEnterRectSimple(gg_trg_Khazra_Bridge_Charge, gg_rct_Rect_051)
    TriggerAddCondition(gg_trg_Khazra_Bridge_Charge, Condition(function Trig_Khazra_Trap_Conditions))
    TriggerAddAction(gg_trg_Khazra_Bridge_Charge, function Trig_Khazra_Bridge_Charge_Actions)
endfunction
