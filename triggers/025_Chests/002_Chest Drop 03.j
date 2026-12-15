//===========================================================================
// Trigger: Chest Drop 03
//===========================================================================
function Trig_Chest_Drop_03_Actions
    CreateItemLoc('I02D', GetUnitLoc(GetTriggerUnit()))
    CreateItemLoc('I02I', GetUnitLoc(GetTriggerUnit()))
    udg_Item_Drops = GetRandomInt(1, 2)
    if udg_Item_Drops == 1 then
        CreateItemLoc('lmbr', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 1 then
        CreateItemLoc('I00A', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I01X', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Chest_Drop_03 = CreateTrigger()

function InitTrig_Chest_Drop_03
    TriggerRegisterUnitEvent(gg_trg_Chest_Drop_03, gg_unit_n006_0272, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_Chest_Drop_03, function Trig_Chest_Drop_03_Actions)
endfunction
