//===========================================================================
// Trigger: Players Default
// // Players Default
// // June 3 2009
// // Ray Maloney
// 
// 1. Sets the player numbers and experience rates to the default settings.
//===========================================================================
function Trig_Players_Default_Actions
    udg_BallanceLevel[1] = gg_trg_Players_1
    udg_BallanceLevel[2] = gg_trg_Players_2
    udg_BallanceLevel[3] = gg_trg_Players_3
    udg_BallanceLevel[4] = gg_trg_Players_4
    udg_BallanceLevel[5] = gg_trg_Players_5
    udg_BallanceLevel[6] = gg_trg_Players_6
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if GetPlayerSlotState(ConvertedPlayer(bj_forLoopAIndex)) == PLAYER_SLOT_STATE_PLAYING then
            udg_HeroIsRevivable[bj_forLoopAIndex] = true
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    TriggerExecute(gg_trg_PlayerAutoAdjust)
endfunction

//===========================================================================
trigger gg_trg_Players_Default = CreateTrigger()

