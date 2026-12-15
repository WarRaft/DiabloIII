//===========================================================================
// Trigger: Dungeon Enter
//===========================================================================

function Trig_Dungeon_Enter_Actions
    SetUnitPositionLoc(GetTriggerUnit(), GetRectCenter(gg_rct_Rect_029))
    if GetLocalPlayer() == GetOwningPlayer(GetTriggerUnit()) then
    SetTerrainFogExBJ(0, 2000.00, 2800.00, 0.50, 0.00, 21.00, 31.00)
    endif
endfunction

//===========================================================================
trigger gg_trg_Dungeon_Enter = CreateTrigger()

function InitTrig_Dungeon_Enter
    TriggerRegisterEnterRectSimple(gg_trg_Dungeon_Enter, gg_rct_Rect_217)
    TriggerAddCondition(gg_trg_Dungeon_Enter, Condition(function Trig_Dungeon_Exit_Conditions))
    TriggerAddAction(gg_trg_Dungeon_Enter, function Trig_Dungeon_Enter_Actions)
endfunction
