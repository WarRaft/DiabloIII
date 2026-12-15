// The trigger is off: its code is left out of the map's script.
// //===========================================================================
// // Trigger: Time Shield
// //===========================================================================
// function Trig_Time_Shield_Conditions returns boolean
//     if ( not ( GetSpellAbilityId() == 'A00R' ) ) then
//         return false
//     endif
//     return true
// endfunction
//
// function Trig_Time_Shield_Actions
//     if ( ( GetOwningPlayer(GetTriggerUnit()) == Player(0) ) ) then
//         CreateNUnitsAtLoc(1, 'n00O', GetTriggerPlayer(), GetUnitLoc(GetTriggerUnit()), bj_UNIT_FACING)
//         udg_TimeShield[0] = GetLastCreatedUnit()
//         SetUnitAbilityLevelSwapped('A00H', GetLastCreatedUnit(), GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit()))
//         UnitAddAbilityBJ('A00N', GetTriggerUnit())
//         SetUnitAbilityLevelSwapped('A00N', GetTriggerUnit(), GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit()))
//         udg_Time_Shield_Level[0] = GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit())
//         UnitRemoveAbilityBJ('A00R', GetTriggerUnit())
//         PolledWait(12.00)
//         KillUnit(udg_TimeShield[0])
//         UnitRemoveAbilityBJ('A00N', GetTriggerUnit())
//         UnitAddAbilityBJ('A00R', GetTriggerUnit())
//         SetUnitAbilityLevelSwapped('A00R', GetTriggerUnit(), udg_Time_Shield_Level[0])
//     endif
//     if ( ( GetOwningPlayer(GetTriggerUnit()) == Player(1) ) ) then
//         CreateNUnitsAtLoc(1, 'n00O', GetTriggerPlayer(), GetUnitLoc(GetTriggerUnit()), bj_UNIT_FACING)
//         udg_TimeShield[1] = GetLastCreatedUnit()
//         SetUnitAbilityLevelSwapped('A00H', GetLastCreatedUnit(), GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit()))
//         UnitAddAbilityBJ('A00N', GetTriggerUnit())
//         SetUnitAbilityLevelSwapped('A00N', GetTriggerUnit(), GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit()))
//         udg_Time_Shield_Level[0] = GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit())
//         PolledWait(12.00)
//         KillUnit(udg_TimeShield[1])
//         UnitRemoveAbilityBJ('A00N', GetTriggerUnit())
//         UnitAddAbilityBJ('A00R', GetTriggerUnit())
//         SetUnitAbilityLevelSwapped('A00R', GetTriggerUnit(), udg_Time_Shield_Level[1])
//     endif
//     if ( ( GetOwningPlayer(GetTriggerUnit()) == Player(2) ) ) then
//         CreateNUnitsAtLoc(1, 'n00O', GetTriggerPlayer(), GetUnitLoc(GetTriggerUnit()), bj_UNIT_FACING)
//         udg_TimeShield[2] = GetLastCreatedUnit()
//         SetUnitAbilityLevelSwapped('A00H', GetLastCreatedUnit(), GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit()))
//         UnitAddAbilityBJ('A00N', GetTriggerUnit())
//         SetUnitAbilityLevelSwapped('A00N', GetTriggerUnit(), GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit()))
//         udg_Time_Shield_Level[0] = GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit())
//         PolledWait(12.00)
//         KillUnit(udg_TimeShield[2])
//         UnitRemoveAbilityBJ('A00N', GetTriggerUnit())
//         UnitAddAbilityBJ('A00R', GetTriggerUnit())
//         SetUnitAbilityLevelSwapped('A00R', GetTriggerUnit(), udg_Time_Shield_Level[2])
//     endif
//     if ( ( GetOwningPlayer(GetTriggerUnit()) == Player(3) ) ) then
//         CreateNUnitsAtLoc(1, 'n00O', GetTriggerPlayer(), GetUnitLoc(GetTriggerUnit()), bj_UNIT_FACING)
//         udg_TimeShield[3] = GetLastCreatedUnit()
//         SetUnitAbilityLevelSwapped('A00H', GetLastCreatedUnit(), GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit()))
//         UnitAddAbilityBJ('A00N', GetTriggerUnit())
//         SetUnitAbilityLevelSwapped('A00N', GetTriggerUnit(), GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit()))
//         udg_Time_Shield_Level[0] = GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit())
//         PolledWait(12.00)
//         KillUnit(udg_TimeShield[3])
//         UnitRemoveAbilityBJ('A00N', GetTriggerUnit())
//         UnitAddAbilityBJ('A00R', GetTriggerUnit())
//         SetUnitAbilityLevelSwapped('A00R', GetTriggerUnit(), udg_Time_Shield_Level[3])
//     endif
//     if ( ( GetOwningPlayer(GetTriggerUnit()) == Player(4) ) ) then
//         CreateNUnitsAtLoc(1, 'n00O', GetTriggerPlayer(), GetUnitLoc(GetTriggerUnit()), bj_UNIT_FACING)
//         udg_TimeShield[4] = GetLastCreatedUnit()
//         SetUnitAbilityLevelSwapped('A00H', GetLastCreatedUnit(), GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit()))
//         UnitAddAbilityBJ('A00N', GetTriggerUnit())
//         SetUnitAbilityLevelSwapped('A00N', GetTriggerUnit(), GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit()))
//         udg_Time_Shield_Level[0] = GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit())
//         PolledWait(12.00)
//         KillUnit(udg_TimeShield[4])
//         UnitRemoveAbilityBJ('A00N', GetTriggerUnit())
//         UnitAddAbilityBJ('A00R', GetTriggerUnit())
//         SetUnitAbilityLevelSwapped('A00R', GetTriggerUnit(), udg_Time_Shield_Level[4])
//     endif
//     if ( ( GetOwningPlayer(GetTriggerUnit()) == Player(5) ) ) then
//         CreateNUnitsAtLoc(1, 'n00O', GetTriggerPlayer(), GetUnitLoc(GetTriggerUnit()), bj_UNIT_FACING)
//         udg_TimeShield[5] = GetLastCreatedUnit()
//         SetUnitAbilityLevelSwapped('A00H', GetLastCreatedUnit(), GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit()))
//         UnitAddAbilityBJ('A00N', GetTriggerUnit())
//         SetUnitAbilityLevelSwapped('A00N', GetTriggerUnit(), GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit()))
//         udg_Time_Shield_Level[0] = GetUnitAbilityLevelSwapped('A00R', GetTriggerUnit())
//         PolledWait(12.00)
//         KillUnit(udg_TimeShield[5])
//         UnitRemoveAbilityBJ('A00N', GetTriggerUnit())
//         UnitAddAbilityBJ('A00R', GetTriggerUnit())
//         SetUnitAbilityLevelSwapped('A00R', GetTriggerUnit(), udg_Time_Shield_Level[5])
//     endif
// endfunction
//
// //===========================================================================
// trigger gg_trg_Time_Shield = CreateTrigger()
//
// function main
//     TriggerRegisterAnyUnitEventBJ(gg_trg_Time_Shield, EVENT_PLAYER_UNIT_SPELL_EFFECT)
//     TriggerAddCondition(gg_trg_Time_Shield, Condition(function Trig_Time_Shield_Conditions))
//     TriggerAddAction(gg_trg_Time_Shield, function Trig_Time_Shield_Actions)
// endfunction
