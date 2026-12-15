//===========================================================================
// Trigger: WaterCave Shortcut
//===========================================================================
function Trig_WaterCave_Shortcut_Actions
    SetUnitPositionLocFacingLocBJ(GetTriggerUnit(), GetRectCenter(gg_rct_Rect_195), GetRectCenter(gg_rct_Rect_067))
endfunction

//===========================================================================
trigger gg_trg_WaterCave_Shortcut = CreateTrigger()

function InitTrig_WaterCave_Shortcut
    TriggerRegisterEnterRectSimple(gg_trg_WaterCave_Shortcut, gg_rct_Rect_193)
    TriggerAddAction(gg_trg_WaterCave_Shortcut, function Trig_WaterCave_Shortcut_Actions)
endfunction
