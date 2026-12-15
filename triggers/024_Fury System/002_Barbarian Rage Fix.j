//===========================================================================
// Trigger: Barbarian Rage Fix
//===========================================================================
function Trig_Barbarian_Rage_Fix_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'Otch' and GetIssuedOrderId() == String2OrderIdBJ("stop") ) )
endfunction

function Trig_Barbarian_Rage_Fix_Actions
    SetUnitManaBJ(GetAttacker(), GetUnitState(GetAttacker(), UNIT_STATE_MANA) - 1)
    DisableTrigger(gg_trg_Barbarian_Rage_Gain)
    TriggerSleepAction(0.10)
    EnableTrigger(gg_trg_Barbarian_Rage_Gain)
endfunction

//===========================================================================
trigger gg_trg_Barbarian_Rage_Fix = CreateTrigger()

function InitTrig_Barbarian_Rage_Fix
    TriggerRegisterAnyUnitEventBJ(gg_trg_Barbarian_Rage_Fix, EVENT_PLAYER_UNIT_ISSUED_ORDER)
    TriggerAddCondition(gg_trg_Barbarian_Rage_Fix, Condition(function Trig_Barbarian_Rage_Fix_Conditions))
    TriggerAddAction(gg_trg_Barbarian_Rage_Fix, function Trig_Barbarian_Rage_Fix_Actions)
endfunction
