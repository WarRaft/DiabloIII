//===========================================================================
// Trigger: Chest Drop 04
//===========================================================================
function Trig_Chest_Drop_04_Actions
    CreateItemLoc('I02D', GetUnitLoc(GetTriggerUnit()))
    CreateItemLoc('I02I', GetUnitLoc(GetTriggerUnit()))
    udg_Item_Drops = GetRandomInt(1, 2)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I01D', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I00B', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Chest_Drop_04 = CreateTrigger()

function InitTrig_Chest_Drop_04
    TriggerRegisterUnitEvent(gg_trg_Chest_Drop_04, gg_unit_n006_0380, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_Chest_Drop_04, function Trig_Chest_Drop_04_Actions)
endfunction
