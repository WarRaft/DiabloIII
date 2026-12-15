//===========================================================================
// Trigger: Dark Beserker
//===========================================================================

function Trig_Dark_Beserker_Actions
    udg_Random_Item_Drop = GetRandomInt(1, 2)
    if udg_Random_Item_Drop == 1 then
        CreateItemLoc('I00N', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Dark_Beserker = CreateTrigger()

function InitTrig_Dark_Beserker
    TriggerRegisterAnyUnitEventBJ(gg_trg_Dark_Beserker, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Dark_Beserker, Condition(function Trig_Beserkers_Conditions))
    TriggerAddAction(gg_trg_Dark_Beserker, function Trig_Dark_Beserker_Actions)
endfunction
