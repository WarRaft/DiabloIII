// The trigger is off: its code is left out of the map's script.
// //===========================================================================
// // Trigger: Revive Hero On command
// //===========================================================================
// function Trig_Revive_Hero_On_command_Actions
//     if ( ( IsUnitAliveBJ(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())]) == true ) ) then
//         DisplayTextToForce(GetForceOfPlayer(GetTriggerPlayer()), "TRIGSTR_5687")
//     else
//         if ( ( udg_ReviveAlreadyInUse[GetConvertedPlayerId(GetTriggerPlayer())] == true ) ) then
//             DisplayTextToForce(GetForceOfPlayer(GetTriggerPlayer()), "TRIGSTR_5685")
//         else
//             if ( ( udg_Inventory_Revive_Count[GetConvertedPlayerId(GetTriggerPlayer())] > 0 ) ) then
//                 udg_rect = udg_DeathLocations[GetConvertedPlayerId(GetTriggerPlayer())]
//                 SetPlayerStateBJ(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_LUMBER, ( GetPlayerState(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_LUMBER) - 1 ))
//                 ReviveHeroLoc(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], udg_rect, true)
//                 udg_Revive[( GetConvertedPlayerId(GetTriggerPlayer()) - 1 )] = false
//                 call RemoveLocation(udg_rect)
//                 set DEAD[IND[GetPlayerId(GetTriggerPlayer())]] = false
//                 udg_Revive_Check = GetPlayerState(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_LUMBER)
//             else
//                 DisplayTextToForce(GetForceOfPlayer(GetTriggerPlayer()), "TRIGSTR_5686")
//             endif
//         endif
//     endif
// endfunction
//
// //===========================================================================
// trigger gg_trg_Revive_Hero_On_command = CreateTrigger()
//
// function main
//     TriggerRegisterPlayerChatEvent(gg_trg_Revive_Hero_On_command, Player(0), "-revive", true)
//     TriggerRegisterPlayerChatEvent(gg_trg_Revive_Hero_On_command, Player(1), "-revive", true)
//     TriggerRegisterPlayerChatEvent(gg_trg_Revive_Hero_On_command, Player(2), "-revive", true)
//     TriggerRegisterPlayerChatEvent(gg_trg_Revive_Hero_On_command, Player(3), "-revive", true)
//     TriggerRegisterPlayerChatEvent(gg_trg_Revive_Hero_On_command, Player(4), "-revive", true)
//     TriggerRegisterPlayerChatEvent(gg_trg_Revive_Hero_On_command, Player(5), "-revive", true)
//     TriggerAddAction(gg_trg_Revive_Hero_On_command, function Trig_Revive_Hero_On_command_Actions)
// endfunction
