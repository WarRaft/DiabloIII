//===========================================================================
// Trigger: Combo Onslaught
//===========================================================================
function Trig_Combo_Onslaught_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A04N' ) )
endfunction

function Trig_Combo_Onslaught_Actions
    SetPlayerStateBJ(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_GOLD, 0)
    TriggerSleepAction(0.10)
    UnitRemoveAbility(GetTriggerUnit(), 'A04N')
    UnitAddAbility(GetTriggerUnit(), 'A03U')
    TriggerSleepAction(5.00)
    UnitRemoveAbility(GetTriggerUnit(), 'A03U')
endfunction

//===========================================================================
trigger gg_trg_Combo_Onslaught = CreateTrigger()

function InitTrig_Combo_Onslaught
    TriggerRegisterAnyUnitEventBJ(gg_trg_Combo_Onslaught, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Combo_Onslaught, Condition(function Trig_Combo_Onslaught_Conditions))
    TriggerAddAction(gg_trg_Combo_Onslaught, function Trig_Combo_Onslaught_Actions)
endfunction
