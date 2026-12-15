//===========================================================================
// Trigger: Chest Drop 02
//===========================================================================
function Trig_Chest_Drop_02_Actions
    CreateItemLoc('I02H', GetUnitLoc(GetTriggerUnit()))
    CreateItemLoc('I02E', GetUnitLoc(GetTriggerUnit()))
    udg_Item_Drops = GetRandomInt(1, 2)
    if udg_Item_Drops == 1 then
        CreateItemLoc('lmbr', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I012', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Chest_Drop_02 = CreateTrigger()

function InitTrig_Chest_Drop_02
    TriggerRegisterUnitEvent(gg_trg_Chest_Drop_02, gg_unit_n006_0218, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_Chest_Drop_02, function Trig_Chest_Drop_02_Actions)
endfunction
