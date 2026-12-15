//===========================================================================
// Trigger: Disable Repick
//===========================================================================
function Trig_Disable_Repick_Conditions returns boolean
    return not ( not ( IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO) and GetOwningPlayer(udg_Heroes[GetConvertedPlayerId(GetOwningPlayer(GetEnteringUnit()))]) == GetOwningPlayer(GetEnteringUnit()) ) )
endfunction

function Trig_Disable_Repick_Actions
    udg_DisableRepick[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = true
endfunction

//===========================================================================
trigger gg_trg_Disable_Repick = CreateTrigger()

function InitTrig_Disable_Repick
    TriggerRegisterEnterRectSimple(gg_trg_Disable_Repick, gg_rct_Rect_002)
    TriggerAddCondition(gg_trg_Disable_Repick, Condition(function Trig_Disable_Repick_Conditions))
    TriggerAddAction(gg_trg_Disable_Repick, function Trig_Disable_Repick_Actions)
endfunction
