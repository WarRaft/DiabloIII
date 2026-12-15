//===========================================================================
// Trigger: Khazra Warrior
//===========================================================================


//===========================================================================
trigger gg_trg_Khazra_Warrior = CreateTrigger()

function InitTrig_Khazra_Warrior
    TriggerRegisterAnyUnitEventBJ(gg_trg_Khazra_Warrior, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Khazra_Warrior, Condition(function Trig_Khazra_Conditions))
    TriggerAddAction(gg_trg_Khazra_Warrior, function Trig_Ghoul_Higher_Level_Actions)
endfunction
