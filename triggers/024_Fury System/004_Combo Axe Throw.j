//===========================================================================
// Trigger: Combo Axe Throw
//===========================================================================
function Trig_Combo_Axe_Throw_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A01L' ) )
endfunction

function Trig_Combo_Axe_Throw_Actions
    SetPlayerStateBJ(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_GOLD, 0)
    TriggerSleepAction(0.10)
    UnitRemoveAbility(GetTriggerUnit(), 'A01L')
endfunction

//===========================================================================
trigger gg_trg_Combo_Axe_Throw = CreateTrigger()

function InitTrig_Combo_Axe_Throw
    TriggerRegisterAnyUnitEventBJ(gg_trg_Combo_Axe_Throw, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Combo_Axe_Throw, Condition(function Trig_Combo_Axe_Throw_Conditions))
    TriggerAddAction(gg_trg_Combo_Axe_Throw, function Trig_Combo_Axe_Throw_Actions)
endfunction
