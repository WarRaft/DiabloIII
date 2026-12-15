//===========================================================================
// Trigger: Combo Shout
//===========================================================================
function Trig_Combo_Shout_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A01J' ) )
endfunction

function Trig_Combo_Shout_Actions
    SetPlayerStateBJ(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_GOLD, 0)
    TriggerSleepAction(0.10)
    UnitRemoveAbility(GetTriggerUnit(), 'A01J')
endfunction

//===========================================================================
trigger gg_trg_Combo_Shout = CreateTrigger()

function InitTrig_Combo_Shout
    TriggerRegisterAnyUnitEventBJ(gg_trg_Combo_Shout, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Combo_Shout, Condition(function Trig_Combo_Shout_Conditions))
    TriggerAddAction(gg_trg_Combo_Shout, function Trig_Combo_Shout_Actions)
endfunction
