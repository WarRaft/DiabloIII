//===========================================================================
// Trigger: Lesser Zombie
//===========================================================================

function Trig_Lesser_Zombie_Actions
    udg_Random_Item_Drop = GetRandomInt(1, 7)
    if udg_Random_Item_Drop == 1 then
        CreateItemLoc('I00N', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Lesser_Zombie = CreateTrigger()

function InitTrig_Lesser_Zombie
    TriggerRegisterAnyUnitEventBJ(gg_trg_Lesser_Zombie, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Lesser_Zombie, Condition(function Trig_Zombies_Conditions))
    TriggerAddAction(gg_trg_Lesser_Zombie, function Trig_Lesser_Zombie_Actions)
endfunction
