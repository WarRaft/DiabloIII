//===========================================================================
// Trigger: Energy Strike
//===========================================================================
function Trig_Energy_Strike_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A000' ) )
endfunction

function Trig_Energy_Strike_Actions
    SetPlayerAbilityAvailable(GetOwningPlayer(GetTriggerUnit()), 'A000', false)
    UnitAddAbility(GetTriggerUnit(), 'A044')
    UnitAddAbility(GetTriggerUnit(), 'A04D')
    PolledWait(4.00)
    SetPlayerAbilityAvailable(GetOwningPlayer(GetTriggerUnit()), 'A000', true)
    UnitRemoveAbility(GetTriggerUnit(), 'A044')
    UnitRemoveAbility(GetTriggerUnit(), 'A04D')
endfunction

//===========================================================================
trigger gg_trg_Energy_Strike = CreateTrigger()

function InitTrig_Energy_Strike
    TriggerRegisterAnyUnitEventBJ(gg_trg_Energy_Strike, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Energy_Strike, Condition(function Trig_Energy_Strike_Conditions))
    TriggerAddAction(gg_trg_Energy_Strike, function Trig_Energy_Strike_Actions)
endfunction
