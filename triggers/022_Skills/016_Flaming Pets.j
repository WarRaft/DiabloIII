//===========================================================================
// Trigger: Flaming Pets
//===========================================================================
function Trig_Flaming_Pets_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A004' ) )
endfunction

function Trig_Flaming_Pets_Actions
    if GetUnitTypeId(GetSpellTargetUnit()) == 'osw1' or GetUnitTypeId(GetSpellTargetUnit()) == 'osw2' or GetUnitTypeId(GetSpellTargetUnit()) == 'osw3' or GetUnitTypeId(GetSpellTargetUnit()) == 'o000' or GetUnitTypeId(GetSpellTargetUnit()) == 'o001' then
        UnitAddAbility(GetSpellTargetUnit(), 'A03Y')
        SetUnitAbilityLevel(GetSpellTargetUnit(), 'A03Y', GetUnitLevel(GetSpellTargetUnit()))
        TriggerSleepAction(10.00)
        UnitRemoveAbility(GetSpellTargetUnit(), 'A03Y')
    endif
endfunction

//===========================================================================
trigger gg_trg_Flaming_Pets = CreateTrigger()

function InitTrig_Flaming_Pets
    TriggerRegisterAnyUnitEventBJ(gg_trg_Flaming_Pets, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Flaming_Pets, Condition(function Trig_Flaming_Pets_Conditions))
    TriggerAddAction(gg_trg_Flaming_Pets, function Trig_Flaming_Pets_Actions)
endfunction
