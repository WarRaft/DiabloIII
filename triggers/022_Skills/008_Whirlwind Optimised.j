//===========================================================================
// Trigger: Whirlwind Optimised
//===========================================================================
function Trig_Whirlwind_Optimised_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A002' ) )
endfunction

function Trig_Whirlwind_Optimised_Actions
    UnitAddAbility(GetTriggerUnit(), 'A019')
    PolledWait(3.00)
    SetPlayerAbilityAvailable(GetOwningPlayer(GetTriggerUnit()), 'A002', false)
    UnitRemoveAbility(GetTriggerUnit(), 'A019')
    UnitAddAbility(GetTriggerUnit(), 'A00E')
    PolledWait(5.00)
    UnitRemoveAbility(GetTriggerUnit(), 'A00E')
    SetPlayerAbilityAvailable(GetOwningPlayer(GetTriggerUnit()), 'A002', true)
endfunction

//===========================================================================
trigger gg_trg_Whirlwind_Optimised = CreateTrigger()

function InitTrig_Whirlwind_Optimised
    TriggerRegisterAnyUnitEventBJ(gg_trg_Whirlwind_Optimised, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Whirlwind_Optimised, Condition(function Trig_Whirlwind_Optimised_Conditions))
    TriggerAddAction(gg_trg_Whirlwind_Optimised, function Trig_Whirlwind_Optimised_Actions)
endfunction
