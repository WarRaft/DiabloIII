//===========================================================================
// Trigger: Dungeon Port
//===========================================================================

function Trig_Dungeon_Port_Actions
    SetUnitPositionLoc(GetTriggerUnit(), GetRectCenter(gg_rct_Rect_218_Copy))
endfunction

//===========================================================================
trigger gg_trg_Dungeon_Port = CreateTrigger()

function InitTrig_Dungeon_Port
    TriggerRegisterEnterRectSimple(gg_trg_Dungeon_Port, gg_rct_Rect_218)
    TriggerAddCondition(gg_trg_Dungeon_Port, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_Dungeon_Port, function Trig_Dungeon_Port_Actions)
endfunction
