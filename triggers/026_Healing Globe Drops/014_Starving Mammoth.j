//===========================================================================
// Trigger: Starving Mammoth
//===========================================================================


//===========================================================================
trigger gg_trg_Starving_Mammoth = CreateTrigger()

function InitTrig_Starving_Mammoth
    TriggerRegisterAnyUnitEventBJ(gg_trg_Starving_Mammoth, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Starving_Mammoth, Condition(function Trig_Mammoth_Conditions))
    TriggerAddAction(gg_trg_Starving_Mammoth, function Trig_Dark_Beserker_Actions)
endfunction
