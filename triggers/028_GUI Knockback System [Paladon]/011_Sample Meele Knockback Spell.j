//===========================================================================
// Trigger: Sample Meele Knockback Spell
//===========================================================================
function Trig_Sample_Meele_Knockback_Spell_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'ACfb' ) )
endfunction

function Trig_Sample_Meele_Knockback_Spell_Actions
    udg_KBA_Caster = GetTriggerUnit()
    udg_KBA_TargetUnit = GetSpellTargetUnit()
    udg_KBA_StartingPosition = GetUnitLoc(GetTriggerUnit())
    udg_KBA_Level = GetUnitAbilityLevel(GetTriggerUnit(), GetSpellAbilityId())
    udg_KBA_Speed = 7.00
    udg_KBA_DistancePerLevel = 250.00
    udg_KBA_SpecialEffects[1] = "Abilities\\Spells\\Undead\\OrbOfDeath\\OrbOfDeathMissile.mdl"
    udg_KBA_SpecialEffects[2] = "Abilities\\Spells\\Orc\\FeralSpirit\\feralspiritdone.mdl"
    udg_KBA_DestroyTrees = false
    ConditionalTriggerExecute(gg_trg_Cast_A_Knockback)
endfunction

//===========================================================================
trigger gg_trg_Sample_Meele_Knockback_Spell = CreateTrigger()

function InitTrig_Sample_Meele_Knockback_Spell
    TriggerRegisterAnyUnitEventBJ(gg_trg_Sample_Meele_Knockback_Spell, EVENT_PLAYER_UNIT_SPELL_CAST)
    TriggerAddCondition(gg_trg_Sample_Meele_Knockback_Spell, Condition(function Trig_Sample_Meele_Knockback_Spell_Conditions))
    TriggerAddAction(gg_trg_Sample_Meele_Knockback_Spell, function Trig_Sample_Meele_Knockback_Spell_Actions)
endfunction
