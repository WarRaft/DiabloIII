//===========================================================================
// Trigger: Armoured Skeletons
//===========================================================================


//===========================================================================
trigger gg_trg_Armoured_Skeletons = CreateTrigger()

function InitTrig_Armoured_Skeletons
    TriggerRegisterAnyUnitEventBJ(gg_trg_Armoured_Skeletons, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Armoured_Skeletons, Condition(function Trig_Skeleton_Guard_Conditions))
    TriggerAddAction(gg_trg_Armoured_Skeletons, function Trig_Dark_Beserker_Actions)
endfunction
