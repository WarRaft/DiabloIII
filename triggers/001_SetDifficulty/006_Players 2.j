//===========================================================================
// Trigger: Players 2
// Sets the number of players to 2, changing the difficulty accordingly.
//===========================================================================
function Trig_Players_2_Actions
    udg_GameHandicap = 100.00 * ( 2.00 / 6.00 )
    udg_XPHandicap = 100.00 * ( 3.00 / 7.00 )
    TriggerExecute(gg_trg_PlayerDifficulty)
    udg_Boss_HP = 2.00 / 6.00
endfunction

//===========================================================================
trigger gg_trg_Players_2 = CreateTrigger()

