//===========================================================================
// Trigger: Mana Globe Pickup
//===========================================================================
function Trig_Mana_Globe_Pickup_Conditions returns boolean
    return not ( not ( GetItemTypeId(GetManipulatedItem()) == 'I00O' ) )
endfunction

function Trig_Mana_Globe_Pickup_Actions
    SetUnitManaBJ(GetTriggerUnit(), GetUnitState(GetTriggerUnit(), UNIT_STATE_MANA) + GetUnitState(GetTriggerUnit(), UNIT_STATE_MAX_MANA) * 0.35)
endfunction

//===========================================================================
trigger gg_trg_Mana_Globe_Pickup = CreateTrigger()

function InitTrig_Mana_Globe_Pickup
    TriggerRegisterAnyUnitEventBJ(gg_trg_Mana_Globe_Pickup, EVENT_PLAYER_UNIT_PICKUP_ITEM)
    TriggerAddCondition(gg_trg_Mana_Globe_Pickup, Condition(function Trig_Mana_Globe_Pickup_Conditions))
    TriggerAddAction(gg_trg_Mana_Globe_Pickup, function Trig_Mana_Globe_Pickup_Actions)
endfunction
