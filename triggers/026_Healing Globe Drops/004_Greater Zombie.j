//===========================================================================
// Trigger: Greater Zombie
//===========================================================================


//===========================================================================
trigger gg_trg_Greater_Zombie = CreateTrigger()

function InitTrig_Greater_Zombie
    TriggerRegisterAnyUnitEventBJ(gg_trg_Greater_Zombie, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Greater_Zombie, Condition(function Trig_Zombies_02_Conditions))
    TriggerAddAction(gg_trg_Greater_Zombie, function Trig_Lesser_Zombie_Actions)
endfunction
