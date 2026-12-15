//===========================================================================
// Trigger: Impen
//===========================================================================
function Trig_Impen_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'AHds' ) )
endfunction

function Trig_Impen_Actions
    SetUnitAnimation(GetTriggerUnit(), "SPELL")
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "Abilities\\Spells\\Other\\Charm\\CharmTarget.mdl")
    DestroyEffect(bj_lastCreatedEffect)
endfunction

//===========================================================================
trigger gg_trg_Impen = CreateTrigger()

function InitTrig_Impen
    TriggerRegisterAnyUnitEventBJ(gg_trg_Impen, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Impen, Condition(function Trig_Impen_Conditions))
    TriggerAddAction(gg_trg_Impen, function Trig_Impen_Actions)
endfunction
