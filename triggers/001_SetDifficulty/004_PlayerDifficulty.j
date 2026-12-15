//===========================================================================
// Trigger: PlayerDifficulty
// // Difficulty Setter
// // May 21 2009
// // Ray Maloney
// 
// 1. Sets the xp gain and monster hp based on the number of players in the game
//===========================================================================
function Trig_PlayerDifficulty_Actions
    SetPlayerHandicapBJ(Player(11), udg_GameHandicap)
    SetPlayerHandicapBJ(Player(10), udg_GameHandicap)
    SetPlayerHandicapXPBJ(Player(0), udg_XPHandicap)
    SetPlayerHandicapXPBJ(Player(1), udg_XPHandicap)
    SetPlayerHandicapXPBJ(Player(2), udg_XPHandicap)
    SetPlayerHandicapXPBJ(Player(3), udg_XPHandicap)
    SetPlayerHandicapXPBJ(Player(4), udg_XPHandicap)
    SetPlayerHandicapXPBJ(Player(5), udg_XPHandicap)
endfunction

//===========================================================================
trigger gg_trg_PlayerDifficulty = CreateTrigger()

