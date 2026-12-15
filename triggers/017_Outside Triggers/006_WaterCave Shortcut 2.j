//===========================================================================
// Trigger: WaterCave Shortcut 2
//===========================================================================
function Trig_WaterCave_Shortcut_2_Actions
    SetUnitPositionLocFacingLocBJ(GetTriggerUnit(), GetRectCenter(gg_rct_Rect_194), GetRectCenter(gg_rct_Rect_194))
endfunction

//===========================================================================
trigger gg_trg_WaterCave_Shortcut_2 = CreateTrigger()

function InitTrig_WaterCave_Shortcut_2
    TriggerRegisterEnterRectSimple(gg_trg_WaterCave_Shortcut_2, gg_rct_Rect_192)
    TriggerAddAction(gg_trg_WaterCave_Shortcut_2, function Trig_WaterCave_Shortcut_2_Actions)
endfunction
