//===========================================================================
// Trigger: Players 1
// Sets the number of players to 1, changing the difficulty accordingly.
//===========================================================================
function Trig_Players_1_Actions
    udg_GameHandicap = 100.00 * ( 1 / 6.00 )
    udg_XPHandicap = 100.00 * ( 2.00 / 7.00 )
    TriggerExecute(gg_trg_PlayerDifficulty)
    udg_Boss_HP = 1 / 6.00
endfunction

//===========================================================================
trigger gg_trg_Players_1 = CreateTrigger()

