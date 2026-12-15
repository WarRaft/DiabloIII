//===========================================================================
// Trigger: shockwave
//===========================================================================
function Trig_shockwave_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'AUim' ) )
endfunction

function Trig_shockwave_Actions
    CameraSetEQNoiseForPlayer(GetOwningPlayer(GetTriggerUnit()), 5.00)
    UnitAddAbility(GetTriggerUnit(), 'A00L')
    PolledWait(0.50)
    UnitRemoveAbility(GetTriggerUnit(), 'A00L')
    CameraClearNoiseForPlayer(GetOwningPlayer(GetTriggerUnit()))
endfunction

//===========================================================================
trigger gg_trg_shockwave = CreateTrigger()

function InitTrig_shockwave
    TriggerRegisterAnyUnitEventBJ(gg_trg_shockwave, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_shockwave, Condition(function Trig_shockwave_Conditions))
    TriggerAddAction(gg_trg_shockwave, function Trig_shockwave_Actions)
endfunction
