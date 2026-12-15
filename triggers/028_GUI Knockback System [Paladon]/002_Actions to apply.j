// The trigger is off: its code is left out of the map's script.
// //===========================================================================
// // Trigger: Actions to apply
// //===========================================================================
// function Trig_Actions_to_apply_Actions
//     // This is the caster of the knockback.
//     // If you use spells, it´s mostly the 'triggering unit' or the 'casting unit'.
//     udg_KBA_Caster = GetTriggerUnit()
//     //  
//     // This is the unit knocked back. Set this variable to the unit which should receive the knockback.
//     // Use for example 'Target unit of ability being cast' or 'picked unit', 'attacking unit', 'casting unit', 'triggering unit' or whatever.
//     udg_KBA_TargetUnit = GetSpellTargetUnit()
//     //  
//     // This is the location from where the unit should be knocked back.
//     // Don´t set this location to the position of the unit which should be knocked back.
//     udg_KBA_StartingPosition = GetUnitLoc(GetSpellAbilityUnit())
//     //  
//     // This saves the level of the spell.
//     // If the level shouldn´t influence the knockback, set the variable to 1.
//     udg_KBA_Level = GetUnitAbilityLevelSwapped(GetSpellAbilityId(), GetTriggerUnit())
//     //  
//     // This determines the speed of the knockback.
//     // If you set the speed to 0, the unit won´t move.
//     udg_KBA_Speed = 7.00
//     //  
//     // This determines the distance knockbacked per level of the spell.
//     // If the level shouldn´t influence the knockback, simply set this variable to the distance you wish.
//     udg_KBA_DistancePerLevel = 100.00
//     //  
//     // The following both variables store the path of the effects used.
//     // Effect[1] is more often used than Effect[2].
//     udg_KBA_SpecialEffects[1] = "Abilities\\Spells\\Human\\FlakCannons\\FlakTarget.mdl"
//     udg_KBA_SpecialEffects[2] = "Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl"
//     //  
//     // Set the following variable to 'false' to allow trees to survive a collision with a knocked unit.
//     // Set the following variable to 'true' to kill trees upon collision with a knocked unit.
//     udg_KBA_DestroyTrees = false
//     //  
//     // After setting the needed variables we start the knockback.
//     ConditionalTriggerExecute(gg_trg_Cast_A_Knockback)
//     // Done. The unit knockbacked if the trigger triggers.
// endfunction
//
// //===========================================================================
// trigger gg_trg_Actions_to_apply = CreateTrigger()
//
// function main
//     TriggerAddAction(gg_trg_Actions_to_apply, function Trig_Actions_to_apply_Actions)
// endfunction
