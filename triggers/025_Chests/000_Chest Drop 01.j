//===========================================================================
// Trigger: Chest Drop 01
//===========================================================================
function Trig_Chest_Drop_01_Actions
    CreateItemLoc('I02G', GetUnitLoc(GetTriggerUnit()))
    CreateItemLoc('I00U', GetUnitLoc(GetTriggerUnit()))
    udg_Item_Drops = GetRandomInt(1, 2)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I000', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 1 then
        CreateItemLoc('I00J', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I019', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I008', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_6025")
endfunction

//===========================================================================
trigger gg_trg_Chest_Drop_01 = CreateTrigger()

function InitTrig_Chest_Drop_01
    TriggerRegisterUnitEvent(gg_trg_Chest_Drop_01, gg_unit_n006_0322, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_Chest_Drop_01, function Trig_Chest_Drop_01_Actions)
endfunction
