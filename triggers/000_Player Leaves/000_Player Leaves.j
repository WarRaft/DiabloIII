//===========================================================================
// Trigger: Player Leaves
//===========================================================================
function Trig_Player_Leaves_Actions
    ConditionalTriggerExecute(gg_trg_DropItems)
    udg_HeroIsRevivable[GetConvertedPlayerId(GetTriggerPlayer())] = false
    RemoveUnit(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())])
endfunction

//===========================================================================
trigger gg_trg_Player_Leaves = CreateTrigger()

function InitTrig_Player_Leaves
    TriggerRegisterPlayerEvent(gg_trg_Player_Leaves, Player(0), EVENT_PLAYER_LEAVE)
    TriggerRegisterPlayerEvent(gg_trg_Player_Leaves, Player(1), EVENT_PLAYER_LEAVE)
    TriggerRegisterPlayerEvent(gg_trg_Player_Leaves, Player(2), EVENT_PLAYER_LEAVE)
    TriggerRegisterPlayerEvent(gg_trg_Player_Leaves, Player(3), EVENT_PLAYER_LEAVE)
    TriggerRegisterPlayerEvent(gg_trg_Player_Leaves, Player(4), EVENT_PLAYER_LEAVE)
    TriggerRegisterPlayerEvent(gg_trg_Player_Leaves, Player(5), EVENT_PLAYER_LEAVE)
    TriggerAddAction(gg_trg_Player_Leaves, function Trig_Player_Leaves_Actions)
endfunction
