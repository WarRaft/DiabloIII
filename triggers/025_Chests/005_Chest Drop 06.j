//===========================================================================
// Trigger: Chest Drop 06
//===========================================================================
function Trig_Chest_Drop_06_Actions
    CreateItemLoc('I02F', GetUnitLoc(GetTriggerUnit()))
    CreateItemLoc('I00Q', GetUnitLoc(GetTriggerUnit()))
    CreateItemLoc('lmbr', GetUnitLoc(GetTriggerUnit()))
    udg_Item_Drops = GetRandomInt(1, 2)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I01Y', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I00G', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Chest_Drop_06 = CreateTrigger()

function InitTrig_Chest_Drop_06
    TriggerRegisterUnitEvent(gg_trg_Chest_Drop_06, gg_unit_n006_0294, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_Chest_Drop_06, function Trig_Chest_Drop_06_Actions)
endfunction
