//===========================================================================
// Trigger: Players 6
// Sets the number of players to 6, changing the difficulty accordingly.
//===========================================================================
function Trig_Players_6_Actions
    udg_GameHandicap = 100.00 * ( 6.00 / 6.00 )
    udg_XPHandicap = 100.00 * ( 7.00 / 7.00 )
    TriggerExecute(gg_trg_PlayerDifficulty)
    udg_Boss_HP = 6.00 / 6.00
endfunction

//===========================================================================
trigger gg_trg_Players_6 = CreateTrigger()

