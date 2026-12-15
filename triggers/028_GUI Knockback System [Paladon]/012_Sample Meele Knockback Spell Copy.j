//===========================================================================
// Trigger: Sample Meele Knockback Spell Copy
//===========================================================================

function Trig_Sample_Meele_Knockback_Spell_Copy_Actions
    udg_KBA_Caster = GetTriggerUnit()
    udg_KBA_TargetUnit = GetSpellTargetUnit()
    udg_KBA_StartingPosition = GetUnitLoc(GetTriggerUnit())
    udg_KBA_Level = GetUnitAbilityLevel(GetTriggerUnit(), GetSpellAbilityId())
    udg_KBA_Speed = 7.00
    udg_KBA_DistancePerLevel = 100.00
    udg_KBA_SpecialEffects[1] = "Abilities\\Spells\\Undead\\OrbOfDeath\\OrbOfDeathMissile.mdl"
    udg_KBA_SpecialEffects[2] = "Abilities\\Spells\\Orc\\FeralSpirit\\feralspiritdone.mdl"
    udg_KBA_DestroyTrees = false
    ConditionalTriggerExecute(gg_trg_Cast_A_Knockback)
endfunction

//===========================================================================
trigger gg_trg_Sample_Meele_Knockback_Spell_Copy = CreateTrigger()

function InitTrig_Sample_Meele_Knockback_Spell_Copy
    TriggerRegisterAnyUnitEventBJ(gg_trg_Sample_Meele_Knockback_Spell_Copy, EVENT_PLAYER_UNIT_SPELL_CAST)
    TriggerAddCondition(gg_trg_Sample_Meele_Knockback_Spell_Copy, Condition(function Trig_Hundred_Fists_Conditions))
    TriggerAddAction(gg_trg_Sample_Meele_Knockback_Spell_Copy, function Trig_Sample_Meele_Knockback_Spell_Copy_Actions)
endfunction
