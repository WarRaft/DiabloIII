//===========================================================================
// Trigger: Door Message
//===========================================================================

function Trig_Door_Message_Actions
    DisableTrigger(GetTriggeringTrigger())
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_1432")
endfunction

//===========================================================================
trigger gg_trg_Door_Message = CreateTrigger()

function InitTrig_Door_Message
    TriggerRegisterEnterRectSimple(gg_trg_Door_Message, gg_rct_Rect_006)
    TriggerAddCondition(gg_trg_Door_Message, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_Door_Message, function Trig_Door_Message_Actions)
endfunction
