//===========================================================================
// Trigger: Dungeon Exit
//===========================================================================
function Trig_Dungeon_Exit_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'Hamg' or GetUnitTypeId(GetTriggerUnit()) == 'Otch' or GetUnitTypeId(GetTriggerUnit()) == 'Ulic' or GetUnitTypeId(GetTriggerUnit()) == 'O002' or GetOwningPlayer(GetTriggerUnit()) == Player(0) ) )
endfunction

function Trig_Dungeon_Exit_Actions
    SetUnitPositionLoc(GetTriggerUnit(), GetRectCenter(gg_rct_Rect_053))
    if GetLocalPlayer() == GetOwningPlayer(GetTriggerUnit()) then
    SetTerrainFogExBJ(0, 1500.00, 4500.00, 0.50, 85.00, 85.00, 85.00)
    endif
endfunction

//===========================================================================
trigger gg_trg_Dungeon_Exit = CreateTrigger()

function InitTrig_Dungeon_Exit
    DisableTrigger(gg_trg_Dungeon_Exit)
    TriggerRegisterEnterRectSimple(gg_trg_Dungeon_Exit, gg_rct_Region_085)
    TriggerAddCondition(gg_trg_Dungeon_Exit, Condition(function Trig_Dungeon_Exit_Conditions))
    TriggerAddAction(gg_trg_Dungeon_Exit, function Trig_Dungeon_Exit_Actions)
endfunction
