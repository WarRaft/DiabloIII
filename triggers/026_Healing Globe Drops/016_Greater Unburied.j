//===========================================================================
// Trigger: Greater Unburied
//===========================================================================


//===========================================================================
trigger gg_trg_Greater_Unburied = CreateTrigger()

function InitTrig_Greater_Unburied
    TriggerRegisterAnyUnitEventBJ(gg_trg_Greater_Unburied, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Greater_Unburied, Condition(function Trig_The_unburied_Conditions))
    TriggerAddAction(gg_trg_Greater_Unburied, function Trig_Dark_Beserker_Actions)
endfunction
