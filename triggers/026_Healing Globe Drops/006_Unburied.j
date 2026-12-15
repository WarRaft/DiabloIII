//===========================================================================
// Trigger: Unburied
//===========================================================================


//===========================================================================
trigger gg_trg_Unburied = CreateTrigger()

function InitTrig_Unburied
    TriggerRegisterAnyUnitEventBJ(gg_trg_Unburied, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Unburied, Condition(function Trig_The_unburied_lower_Conditions))
    TriggerAddAction(gg_trg_Unburied, function Trig_Dark_Beserker_Actions)
endfunction
