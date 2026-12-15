//===========================================================================
// Trigger: Time Shield Optimised
//===========================================================================
function Trig_Time_Shield_Optimised_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A00R' ) )
endfunction

function Trig_Time_Shield_Optimised_Actions
    CreateNUnitsAtLoc(1, 'n00O', GetTriggerPlayer(), GetUnitLoc(GetTriggerUnit()), bj_UNIT_FACING)
    udg_TimeShield[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = bj_lastCreatedUnit
    SetUnitAbilityLevel(bj_lastCreatedUnit, 'A00H', GetUnitAbilityLevel(GetTriggerUnit(), 'A00R'))
    SetPlayerAbilityAvailable(GetOwningPlayer(GetTriggerUnit()), 'A00R', false)
    UnitAddAbility(GetTriggerUnit(), 'A00N')
    SetUnitAbilityLevel(GetTriggerUnit(), 'A00N', GetUnitAbilityLevel(GetTriggerUnit(), 'A00R'))
    PolledWait(12.00)
    KillUnit(udg_TimeShield[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
    UnitRemoveAbility(GetTriggerUnit(), 'A00N')
    SetPlayerAbilityAvailable(GetOwningPlayer(GetTriggerUnit()), 'A00R', true)
endfunction

//===========================================================================
trigger gg_trg_Time_Shield_Optimised = CreateTrigger()

function InitTrig_Time_Shield_Optimised
    TriggerRegisterAnyUnitEventBJ(gg_trg_Time_Shield_Optimised, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Time_Shield_Optimised, Condition(function Trig_Time_Shield_Optimised_Conditions))
    TriggerAddAction(gg_trg_Time_Shield_Optimised, function Trig_Time_Shield_Optimised_Actions)
endfunction
