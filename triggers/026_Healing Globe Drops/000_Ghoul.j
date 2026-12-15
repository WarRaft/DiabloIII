//===========================================================================
// Trigger: Ghoul
//===========================================================================

function Trig_Ghoul_Actions
    udg_Random_Item_Drop = GetRandomInt(1, 25)
    if udg_Random_Item_Drop == 1 then
        CreateItemLoc('I00N', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Ghoul = CreateTrigger()

function InitTrig_Ghoul
    TriggerRegisterAnyUnitEventBJ(gg_trg_Ghoul, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Ghoul, Condition(function Trig_Ghouls_Conditions))
    TriggerAddAction(gg_trg_Ghoul, function Trig_Ghoul_Actions)
endfunction
