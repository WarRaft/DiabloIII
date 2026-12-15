//===========================================================================
// Trigger: Pause Trees
//===========================================================================

function Trig_Pause_Trees_Actions
    DisableTrigger(GetTriggeringTrigger())
    PauseUnit(gg_unit_n00G_0079, true)
    PauseUnit(gg_unit_n00G_0002, true)
    PauseUnit(gg_unit_n00G_0077, true)
    PauseUnit(gg_unit_n00G_0078, true)
endfunction

//===========================================================================
trigger gg_trg_Pause_Trees = CreateTrigger()

function InitTrig_Pause_Trees
    TriggerRegisterEnterRectSimple(gg_trg_Pause_Trees, gg_rct_Rect_050)
    TriggerAddCondition(gg_trg_Pause_Trees, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_Pause_Trees, function Trig_Pause_Trees_Actions)
endfunction
