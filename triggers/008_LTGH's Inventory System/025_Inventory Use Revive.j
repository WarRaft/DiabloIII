// The trigger is off: its code is left out of the map's script.
// //===========================================================================
// // Trigger: Inventory Use Revive
// //===========================================================================
// function Trig_Inventory_Use_Revive_Conditions returns boolean
//     if ( not ( GetDyingUnit() == udg_Heroes[GetConvertedPlayerId(GetOwningPlayer(GetDyingUnit()))] ) ) then
//         return false
//     endif
//     return true
// endfunction
//
// function Trig_Inventory_Use_Revive_Actions
//     udg_DeathLocations[GetConvertedPlayerId(GetOwningPlayer(GetDyingUnit()))] = GetUnitLoc(udg_Heroes[GetConvertedPlayerId(GetOwningPlayer(GetDyingUnit()))])
//     if ( ( udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] == GetDyingUnit() ) and ( udg_Inventory_Revive_Count[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] > 0 ) ) then
//         udg_ReviveAlreadyInUse[GetConvertedPlayerId(GetOwningPlayer(GetDyingUnit()))] = true
//         set DEAD[IND[GetPlayerId(GetTriggerPlayer())]] = true
//         udg_Inventory_Revive_Count[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = ( udg_Inventory_Revive_Count[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] - 1 )
//         SetPlayerStateBJ(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_LUMBER, udg_Inventory_Revive_Count[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
//         udg_rect = GetUnitLoc(GetDyingUnit())
//         CreateNUnitsAtLoc(1, 'n00K', Player(PLAYER_NEUTRAL_PASSIVE), udg_rect, bj_UNIT_FACING)
//         ShowUnitHide(GetLastCreatedUnit())
//         udg_Inventory_Revive_Dummy[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = GetLastCreatedUnit()
//         CreateDestructableLoc('B01D', udg_rect, 315.00, 1, 0)
//         SetDestructableInvulnerableBJ(GetLastCreatedDestructable(), true)
//         udg_Inventory_Revive_Stone[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = GetLastCreatedDestructable()
//         call RemoveLocation(udg_rect)
//         TriggerSleepAction(7.00)
//         udg_ReviveAlreadyInUse[GetConvertedPlayerId(GetOwningPlayer(GetDyingUnit()))] = false
//         set DEAD[IND[GetPlayerId(GetTriggerPlayer())]] = false
//         RemoveDestructable(udg_Inventory_Revive_Stone[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
//         udg_rect = GetUnitLoc(GetDyingUnit())
//         ReviveHeroLoc(GetTriggerUnit(), udg_rect, true)
//         call RemoveLocation(udg_rect)
//         RemoveUnit(udg_Inventory_Revive_Dummy[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
//         return
//         // Delete Selection Circle
//         RemoveDestructable(udg_Selection_Circle[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
//         udg_Selection_Circle[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = null
//         // Reset Selection
//         udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = 0
//         udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = 0
//     else
//         DisplayTextToForce(GetPlayersAll(), ( udg_Colour[GetConvertedPlayerId(GetTriggerPlayer())] + ( GetPlayerName(GetOwningPlayer(GetDyingUnit())) + " has no more lives left.|r" ) ))
//         DisplayTextToForce(GetPlayersAll(), "TRIGSTR_5684")
//         set DEAD[IND[GetPlayerId(GetTriggerPlayer())]] = true
//     endif
// endfunction
//
// //===========================================================================
// trigger gg_trg_Inventory_Use_Revive = CreateTrigger()
//
// function main
//     TriggerRegisterAnyUnitEventBJ(gg_trg_Inventory_Use_Revive, EVENT_PLAYER_UNIT_DEATH)
//     TriggerAddCondition(gg_trg_Inventory_Use_Revive, Condition(function Trig_Inventory_Use_Revive_Conditions))
//     TriggerAddAction(gg_trg_Inventory_Use_Revive, function Trig_Inventory_Use_Revive_Actions)
// endfunction
