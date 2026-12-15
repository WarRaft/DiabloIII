//===========================================================================
// Trigger: Bridge Trigger
//===========================================================================

function Trig_Bridge_Trigger_Actions
    group l__g1
    unit l__u1
    l__g1 = GetUnitsInRectMatching(gg_rct_Rect_160, null)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        if GetUnitTypeId(l__u1) == 'n00N' and GetUnitTypeId(l__u1) == 'n00I' then
            IssuePointOrderLoc( l__u1, "attack", GetRectCenter(gg_rct_Rect_003) )
        endif
    endloop
    DestroyGroup(l__g1)
endfunction

//===========================================================================
trigger gg_trg_Bridge_Trigger = CreateTrigger()

function InitTrig_Bridge_Trigger
    TriggerRegisterEnterRectSimple(gg_trg_Bridge_Trigger, gg_rct_Rect_161)
    TriggerAddCondition(gg_trg_Bridge_Trigger, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_Bridge_Trigger, function Trig_Bridge_Trigger_Actions)
endfunction
