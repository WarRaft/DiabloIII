//===========================================================================
// Trigger: Pulse Wizard
//===========================================================================
function Trig_Pulse_Wizard_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A00N' ) )
endfunction

function Trig_Pulse_Wizard_Actions
    CameraSetEQNoiseForPlayer(GetOwningPlayer(GetTriggerUnit()), 5.00)
    UnitAddAbility(GetTriggerUnit(), 'A00L')
    PolledWait(0.50)
    CameraClearNoiseForPlayer(GetOwningPlayer(GetTriggerUnit()))
    PolledWait(0.50)
    UnitRemoveAbility(GetTriggerUnit(), 'A00L')
endfunction

//===========================================================================
trigger gg_trg_Pulse_Wizard = CreateTrigger()

function InitTrig_Pulse_Wizard
    TriggerRegisterAnyUnitEventBJ(gg_trg_Pulse_Wizard, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Pulse_Wizard, Condition(function Trig_Pulse_Wizard_Conditions))
    TriggerAddAction(gg_trg_Pulse_Wizard, function Trig_Pulse_Wizard_Actions)
endfunction
