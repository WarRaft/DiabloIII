// The trigger is off: its code is left out of the map's script.
// //===========================================================================
// // Trigger: Whirlwind
// //===========================================================================
// function Trig_Whirlwind_Conditions returns boolean
//     if ( not ( GetSpellAbilityId() == 'A002' ) ) then
//         return false
//     endif
//     return true
// endfunction
//
// function Trig_Whirlwind_Actions
//     if ( ( GetOwningPlayer(GetTriggerUnit()) == Player(0) ) ) then
//         UnitAddAbilityBJ('A019', GetTriggerUnit())
//         PolledWait(2)
//         UnitAddAbilityBJ('A00E', GetTriggerUnit())
//         UnitRemoveAbilityBJ('A019', GetTriggerUnit())
//         PolledWait(5.00)
//         UnitRemoveAbilityBJ('A00E', GetTriggerUnit())
//     else
//         DoNothing()
//     endif
//     if ( ( GetOwningPlayer(GetTriggerUnit()) == Player(1) ) ) then
//         UnitAddAbilityBJ('A019', GetTriggerUnit())
//         PolledWait(2)
//         UnitAddAbilityBJ('A00E', GetTriggerUnit())
//         UnitRemoveAbilityBJ('A019', GetTriggerUnit())
//         PolledWait(5.00)
//         UnitRemoveAbilityBJ('A00E', GetTriggerUnit())
//     else
//         DoNothing()
//     endif
//     if ( ( GetOwningPlayer(GetTriggerUnit()) == Player(2) ) ) then
//         UnitAddAbilityBJ('A019', GetTriggerUnit())
//         PolledWait(2)
//         UnitAddAbilityBJ('A00E', GetTriggerUnit())
//         UnitRemoveAbilityBJ('A019', GetTriggerUnit())
//         PolledWait(5.00)
//         UnitRemoveAbilityBJ('A00E', GetTriggerUnit())
//     else
//         DoNothing()
//     endif
//     if ( ( GetOwningPlayer(GetTriggerUnit()) == Player(3) ) ) then
//         UnitAddAbilityBJ('A019', GetTriggerUnit())
//         PolledWait(2)
//         UnitAddAbilityBJ('A00E', GetTriggerUnit())
//         UnitRemoveAbilityBJ('A019', GetTriggerUnit())
//         PolledWait(5.00)
//         UnitRemoveAbilityBJ('A00E', GetTriggerUnit())
//     else
//         DoNothing()
//     endif
//     if ( ( GetOwningPlayer(GetTriggerUnit()) == Player(4) ) ) then
//         UnitAddAbilityBJ('A019', GetTriggerUnit())
//         PolledWait(2)
//         UnitAddAbilityBJ('A00E', GetTriggerUnit())
//         UnitRemoveAbilityBJ('A019', GetTriggerUnit())
//         PolledWait(5.00)
//         UnitRemoveAbilityBJ('A00E', GetTriggerUnit())
//     else
//         DoNothing()
//     endif
//     if ( ( GetOwningPlayer(GetTriggerUnit()) == Player(5) ) ) then
//         UnitAddAbilityBJ('A019', GetTriggerUnit())
//         PolledWait(2)
//         UnitAddAbilityBJ('A00E', GetTriggerUnit())
//         UnitRemoveAbilityBJ('A019', GetTriggerUnit())
//         PolledWait(5.00)
//         UnitRemoveAbilityBJ('A00E', GetTriggerUnit())
//     else
//         DoNothing()
//     endif
// endfunction
//
// //===========================================================================
// trigger gg_trg_Whirlwind = CreateTrigger()
//
// function main
//     TriggerRegisterAnyUnitEventBJ(gg_trg_Whirlwind, EVENT_PLAYER_UNIT_SPELL_EFFECT)
//     TriggerAddCondition(gg_trg_Whirlwind, Condition(function Trig_Whirlwind_Conditions))
//     TriggerAddAction(gg_trg_Whirlwind, function Trig_Whirlwind_Actions)
// endfunction
