//===========================================================================
// Trigger: Players 5
// Sets the number of players to 5, changing the difficulty accordingly.
//===========================================================================
function Trig_Players_5_Actions
    udg_GameHandicap = 100.00 * ( 5.00 / 6.00 )
    udg_XPHandicap = 100.00 * ( 6.00 / 7.00 )
    TriggerExecute(gg_trg_PlayerDifficulty)
    udg_Boss_HP = 5.00 / 6.00
endfunction

//===========================================================================
trigger gg_trg_Players_5 = CreateTrigger()

