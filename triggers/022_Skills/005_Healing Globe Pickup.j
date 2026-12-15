//===========================================================================
// Trigger: Healing Globe Pickup
//===========================================================================
function Trig_Healing_Globe_Pickup_Conditions returns boolean
    return not ( not ( GetItemTypeId(GetManipulatedItem()) == 'I00N' ) )
endfunction

function Trig_Healing_Globe_Pickup_Actions
    SetUnitLifeBJ(GetTriggerUnit(), GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) + GetUnitState(GetTriggerUnit(), UNIT_STATE_MAX_LIFE) * 0.35)
endfunction

//===========================================================================
trigger gg_trg_Healing_Globe_Pickup = CreateTrigger()

function InitTrig_Healing_Globe_Pickup
    TriggerRegisterAnyUnitEventBJ(gg_trg_Healing_Globe_Pickup, EVENT_PLAYER_UNIT_PICKUP_ITEM)
    TriggerAddCondition(gg_trg_Healing_Globe_Pickup, Condition(function Trig_Healing_Globe_Pickup_Conditions))
    TriggerAddAction(gg_trg_Healing_Globe_Pickup, function Trig_Healing_Globe_Pickup_Actions)
endfunction
