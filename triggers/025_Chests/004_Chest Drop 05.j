//===========================================================================
// Trigger: Chest Drop 05
//===========================================================================
function Trig_Chest_Drop_05_Actions
    CreateItemLoc('I02D', GetUnitLoc(GetTriggerUnit()))
    CreateItemLoc('I02I', GetUnitLoc(GetTriggerUnit()))
    udg_Item_Drops = GetRandomInt(1, 2)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I00D', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 1 then
        CreateItemLoc('lmbr', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I02Q', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I01J', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Chest_Drop_05 = CreateTrigger()

function InitTrig_Chest_Drop_05
    TriggerRegisterUnitEvent(gg_trg_Chest_Drop_05, gg_unit_n006_0273, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_Chest_Drop_05, function Trig_Chest_Drop_05_Actions)
endfunction
