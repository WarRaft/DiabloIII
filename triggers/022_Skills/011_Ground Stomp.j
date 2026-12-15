//===========================================================================
// Trigger: Ground Stomp
//===========================================================================
function Trig_Ground_Stomp_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'AOws' ) )
endfunction

function Trig_Ground_Stomp_Actions
    CameraSetEQNoiseForPlayer(GetOwningPlayer(GetTriggerUnit()), 5.00)
    PolledWait(0.50)
    CameraClearNoiseForPlayer(GetOwningPlayer(GetTriggerUnit()))
endfunction

//===========================================================================
trigger gg_trg_Ground_Stomp = CreateTrigger()

function InitTrig_Ground_Stomp
    TriggerRegisterAnyUnitEventBJ(gg_trg_Ground_Stomp, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Ground_Stomp, Condition(function Trig_Ground_Stomp_Conditions))
    TriggerAddAction(gg_trg_Ground_Stomp, function Trig_Ground_Stomp_Actions)
endfunction
