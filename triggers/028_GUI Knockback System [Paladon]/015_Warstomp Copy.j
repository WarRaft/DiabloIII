
//===========================================================================
// Trigger: Warstomp Copy
//===========================================================================
function Trig_Warstomp_Copy_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A04Z' ) )
endfunction


//===========================================================================
trigger gg_trg_Warstomp_Copy = CreateTrigger()

function InitTrig_Warstomp_Copy
    TriggerRegisterAnyUnitEventBJ(gg_trg_Warstomp_Copy, EVENT_PLAYER_UNIT_SPELL_CAST)
    TriggerAddCondition(gg_trg_Warstomp_Copy, Condition(function Trig_Warstomp_Copy_Conditions))
    TriggerAddAction(gg_trg_Warstomp_Copy, function Trig_Warstomp_Actions)
endfunction
