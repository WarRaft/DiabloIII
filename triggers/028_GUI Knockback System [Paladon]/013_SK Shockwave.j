//===========================================================================
// Trigger: SK Shockwave
//===========================================================================
function Trig_SK_Shockwave_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'ACsh' ) )
endfunction

function Trig_SK_Shockwave_Actions
    TriggerSleepAction(1.00)
    udg_KBA_Caster = GetTriggerUnit()
    udg_KBA_TargetUnit = GetSpellTargetUnit()
    udg_KBA_StartingPosition = GetUnitLoc(GetTriggerUnit())
    udg_KBA_Level = GetUnitAbilityLevel(GetTriggerUnit(), GetSpellAbilityId())
    udg_KBA_Speed = 7.00
    udg_KBA_DistancePerLevel = 200.00
    udg_KBA_SpecialEffects[1] = "Abilities\\Spells\\Undead\\OrbOfDeath\\OrbOfDeathMissile.mdl"
    udg_KBA_SpecialEffects[2] = "Abilities\\Spells\\Orc\\FeralSpirit\\feralspiritdone.mdl"
    udg_KBA_DestroyTrees = false
    ConditionalTriggerExecute(gg_trg_Cast_A_Knockback)
endfunction

//===========================================================================
trigger gg_trg_SK_Shockwave = CreateTrigger()

function InitTrig_SK_Shockwave
    TriggerRegisterAnyUnitEventBJ(gg_trg_SK_Shockwave, EVENT_PLAYER_UNIT_SPELL_CAST)
    TriggerAddCondition(gg_trg_SK_Shockwave, Condition(function Trig_SK_Shockwave_Conditions))
    TriggerAddAction(gg_trg_SK_Shockwave, function Trig_SK_Shockwave_Actions)
endfunction
