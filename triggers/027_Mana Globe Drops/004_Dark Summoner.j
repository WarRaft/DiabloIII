//===========================================================================
// Trigger: Dark Summoner
//===========================================================================

function Trig_Dark_Summoner_Actions
    udg_Random_Item_Drop = GetRandomInt(1, 5)
    if udg_Random_Item_Drop == 1 then
        CreateItemLoc('I00O', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Dark_Summoner = CreateTrigger()

function InitTrig_Dark_Summoner
    TriggerRegisterAnyUnitEventBJ(gg_trg_Dark_Summoner, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Dark_Summoner, Condition(function Trig_Summoners_Conditions))
    TriggerAddAction(gg_trg_Dark_Summoner, function Trig_Dark_Summoner_Actions)
endfunction
