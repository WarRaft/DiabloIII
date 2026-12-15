//===========================================================================
// Trigger: Charge Ability
//===========================================================================
function Trig_Charge_Ability_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'ANbr' ) )
endfunction

function Trig_Charge_Ability_Actions
    UnitAddAbility(GetTriggerUnit(), 'A00L')
    PolledWait(11.00)
    UnitRemoveAbility(GetTriggerUnit(), 'A00L')
endfunction

//===========================================================================
trigger gg_trg_Charge_Ability = CreateTrigger()

function InitTrig_Charge_Ability
    TriggerRegisterAnyUnitEventBJ(gg_trg_Charge_Ability, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Charge_Ability, Condition(function Trig_Charge_Ability_Conditions))
    TriggerAddAction(gg_trg_Charge_Ability, function Trig_Charge_Ability_Actions)
endfunction
