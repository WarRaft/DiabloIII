//===========================================================================
// Trigger: PlayerAutoAdjust
// // Difficulty Setter
// // June 3 2009
// // Ray Maloney
// 
// 1. Counts all of the Players in the game and stores the value
// 2. Displays the Playercount to everyone
//===========================================================================
function Trig_PlayerAutoAdjust_Actions
    udg_TempInt = 0
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if GetPlayerSlotState(ConvertedPlayer(bj_forLoopAIndex)) == PLAYER_SLOT_STATE_PLAYING and udg_HeroIsRevivable[bj_forLoopAIndex] and udg_Heroes[bj_forLoopAIndex] != null then
            udg_TempInt = udg_TempInt + 1
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    ConditionalTriggerExecute(udg_BallanceLevel[udg_TempInt])
endfunction

//===========================================================================
trigger gg_trg_PlayerAutoAdjust = CreateTrigger()

