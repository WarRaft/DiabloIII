//===========================================================================
// Trigger: Gnarled Walker
//===========================================================================


//===========================================================================
trigger gg_trg_Gnarled_Walker = CreateTrigger()

function InitTrig_Gnarled_Walker
    TriggerRegisterAnyUnitEventBJ(gg_trg_Gnarled_Walker, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Gnarled_Walker, Condition(function Trig_Trees_Die_Conditions))
    TriggerAddAction(gg_trg_Gnarled_Walker, function Trig_Dark_Beserker_Actions)
endfunction
