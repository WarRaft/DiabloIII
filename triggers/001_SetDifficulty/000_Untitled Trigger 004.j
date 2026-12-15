// The trigger is off: its code is left out of the map's script.
// //===========================================================================
// // Trigger: Untitled Trigger 004
// //===========================================================================
// function Trig_Untitled_Trigger_004_Actions
//     // Put this First
//     DisableTrigger(gg_trg_Inventory_Switch_Camera)
//     bj_forLoopAIndex = 1
//     bj_forLoopAIndexEnd = 6
//     loop
//         exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
//         if ( ( udg_Inventory_Player_Is_Viewing[GetForLoopIndexA()] == true ) ) then
//             udg_DisablingDueCinematic[GetForLoopIndexA()] = true
//             udg_Inventory_Player_Is_Viewing[GetForLoopIndexA()] = false
//         endif
//         bj_forLoopAIndex = bj_forLoopAIndex + 1
//     endloop
//     // Everything else here
//     // Everything else here
//     // Everything else here
//     TriggerSleepAction(10.00)
//     // Everything else here
//     // Everything else here
//     // Everything else here
//     // Put this Last
//     bj_forLoopAIndex = 1
//     bj_forLoopAIndexEnd = 6
//     loop
//         exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
//         if ( ( udg_DisablingDueCinematic[GetForLoopIndexA()] == true ) ) then
//             udg_DisablingDueCinematic[GetForLoopIndexA()] = false
//             udg_Inventory_Player_Is_Viewing[GetForLoopIndexA()] = true
//         endif
//         bj_forLoopAIndex = bj_forLoopAIndex + 1
//     endloop
//     EnableTrigger(gg_trg_Inventory_Switch_Camera)
// endfunction
//
// //===========================================================================
// trigger gg_trg_Untitled_Trigger_004 = CreateTrigger()
//
// function main
//     TriggerRegisterPlayerChatEvent(gg_trg_Untitled_Trigger_004, Player(0), "cinematic", true)
//     TriggerAddAction(gg_trg_Untitled_Trigger_004, function Trig_Untitled_Trigger_004_Actions)
// endfunction
