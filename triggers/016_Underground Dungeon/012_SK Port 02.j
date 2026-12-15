//===========================================================================
// Trigger: SK Port 02
//===========================================================================

function Trig_SK_Port_02_Actions
    SetUnitPositionLoc(GetTriggerUnit(), GetRectCenter(gg_rct_Rect_102))
endfunction

//===========================================================================
trigger gg_trg_SK_Port_02 = CreateTrigger()

function InitTrig_SK_Port_02
    TriggerRegisterEnterRectSimple(gg_trg_SK_Port_02, gg_rct_Rect_220)
    TriggerAddCondition(gg_trg_SK_Port_02, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_SK_Port_02, function Trig_SK_Port_02_Actions)
endfunction
