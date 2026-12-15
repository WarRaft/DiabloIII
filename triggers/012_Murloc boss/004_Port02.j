//===========================================================================
// Trigger: Port02
//===========================================================================

function Trig_Port02_Actions
    SetUnitPositionLoc(GetTriggerUnit(), GetRectCenter(gg_rct_Rect_008))
endfunction

//===========================================================================
trigger gg_trg_Port02 = CreateTrigger()

function InitTrig_Port02
    DisableTrigger(gg_trg_Port02)
    TriggerRegisterEnterRectSimple(gg_trg_Port02, gg_rct_Rect_007)
    TriggerAddCondition(gg_trg_Port02, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_Port02, function Trig_Port02_Actions)
endfunction
