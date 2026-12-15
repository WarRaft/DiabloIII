//===========================================================================
// Trigger: Barbarian Rage Gain
// //Barbarian Rage Gain Modifications
// //May 21 2009
// //Ray Maloney
// 
// 1. Raised the quantity of mana gained, to coincide with the larger rage pool.
// 2. Set a cooldown on the mana leak of the barbarian
//===========================================================================
function Trig_Barbarian_Rage_Gain_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetAttacker()) == 'Otch' ) )
endfunction

function Trig_Barbarian_Rage_Gain_Actions
    SetUnitManaBJ(GetAttacker(), GetUnitState(GetAttacker(), UNIT_STATE_MANA) + 15.00)
    if udg_BarbarianRageDrainTimr[GetConvertedPlayerId(GetOwningPlayer(GetAttacker()))] < 12 then
        udg_BarbarianRageDrainTimr[GetConvertedPlayerId(GetOwningPlayer(GetAttacker()))] = 12
    endif
endfunction

//===========================================================================
trigger gg_trg_Barbarian_Rage_Gain = CreateTrigger()

function InitTrig_Barbarian_Rage_Gain
    TriggerRegisterAnyUnitEventBJ(gg_trg_Barbarian_Rage_Gain, EVENT_PLAYER_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Barbarian_Rage_Gain, Condition(function Trig_Barbarian_Rage_Gain_Conditions))
    TriggerAddAction(gg_trg_Barbarian_Rage_Gain, function Trig_Barbarian_Rage_Gain_Actions)
endfunction
