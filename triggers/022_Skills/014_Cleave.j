//===========================================================================
// Trigger: Cleave
//===========================================================================
function Trig_Cleave_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A01B' ) )
endfunction

function Trig_Cleave_Actions
    SetUnitAnimation(GetSpellAbilityUnit(), "Stand Victory")
    udg_Cleave_Level[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = GetUnitAbilityLevel(GetTriggerUnit(), 'A01B')
    UnitAddAbility(GetTriggerUnit(), 'A!!(')
    SetUnitAbilityLevel(GetTriggerUnit(), 'A!!(', GetUnitAbilityLevel(GetTriggerUnit(), 'A01B'))
    SetPlayerAbilityAvailable(GetOwningPlayer(GetTriggerUnit()), 'A01B', false)
    UnitAddAbility(GetTriggerUnit(), 'A019')
    PolledWait(12.00)
    UnitRemoveAbility(GetTriggerUnit(), 'A!!(')
    SetPlayerAbilityAvailable(GetOwningPlayer(GetTriggerUnit()), 'A01B', true)
    UnitRemoveAbility(GetTriggerUnit(), 'A019')
endfunction

//===========================================================================
trigger gg_trg_Cleave = CreateTrigger()

function InitTrig_Cleave
    TriggerRegisterAnyUnitEventBJ(gg_trg_Cleave, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Cleave, Condition(function Trig_Cleave_Conditions))
    TriggerAddAction(gg_trg_Cleave, function Trig_Cleave_Actions)
endfunction
