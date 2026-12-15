//===========================================================================
// Trigger: Greater Dark Summoner
//===========================================================================

function Trig_Greater_Dark_Summoner_Actions
    udg_Random_Item_Drop = 3
    if udg_Random_Item_Drop == 1 then
        CreateItemLoc('I02B', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Greater_Dark_Summoner = CreateTrigger()

function InitTrig_Greater_Dark_Summoner
    TriggerRegisterAnyUnitEventBJ(gg_trg_Greater_Dark_Summoner, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Greater_Dark_Summoner, Condition(function Trig_Summoners_02_Conditions))
    TriggerAddAction(gg_trg_Greater_Dark_Summoner, function Trig_Greater_Dark_Summoner_Actions)
endfunction
