//===========================================================================
// Trigger: Combo Axe Throw Copy
//===========================================================================
function Trig_Combo_Axe_Throw_Copy_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A041' ) )
endfunction

function Trig_Combo_Axe_Throw_Copy_Actions
    SetPlayerStateBJ(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_GOLD, 0)
    TriggerSleepAction(0.10)
    UnitRemoveAbility(GetTriggerUnit(), 'A041')
endfunction

//===========================================================================
trigger gg_trg_Combo_Axe_Throw_Copy = CreateTrigger()

function InitTrig_Combo_Axe_Throw_Copy
    TriggerRegisterAnyUnitEventBJ(gg_trg_Combo_Axe_Throw_Copy, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Combo_Axe_Throw_Copy, Condition(function Trig_Combo_Axe_Throw_Copy_Conditions))
    TriggerAddAction(gg_trg_Combo_Axe_Throw_Copy, function Trig_Combo_Axe_Throw_Copy_Actions)
endfunction
