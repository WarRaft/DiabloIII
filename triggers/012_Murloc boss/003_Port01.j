//===========================================================================
// Trigger: Port01
//===========================================================================

function Trig_Port01_Actions
    udg_Zombie_Size = GetRandomInt(1, 5)
    if udg_Zombie_Size == 3 then
        TriggerExecute(gg_trg_Cinematic)
    else
        SetUnitPositionLoc(GetTriggerUnit(), GetRectCenter(gg_rct_Rect_008))
        DisableTrigger(GetTriggeringTrigger())
        EnableTrigger(gg_trg_Port02)
    endif
endfunction

//===========================================================================
trigger gg_trg_Port01 = CreateTrigger()

function InitTrig_Port01
    DisableTrigger(gg_trg_Port01)
    TriggerRegisterEnterRectSimple(gg_trg_Port01, gg_rct_Rect_007)
    TriggerAddCondition(gg_trg_Port01, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_Port01, function Trig_Port01_Actions)
endfunction
