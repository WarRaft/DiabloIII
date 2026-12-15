//===========================================================================
// Trigger: AutoAdjust
// // Auto adjuster
// // June 3 2009
// // Ray Maloney
// 
// 1. If a player leaves the game, then it automatically adjusts the difficulty. This trigger is turned off if a player manually raises the difficulty
// 
// #To Do: Incorporate dead players into the system, so that if a player is dead it adjusts, and if resurrected, adjusts back.
//===========================================================================
function Trig_AutoAdjust_Actions
    udg_TempInt = 0
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if udg_HeroIsRevivable[bj_forLoopAIndex] then
            udg_TempInt = udg_TempInt + 1
        else
            if GetPlayerState(ConvertedPlayer(bj_forLoopAIndex), PLAYER_STATE_RESOURCE_LUMBER) == 0 then
                SetPlayerStateBJ(ConvertedPlayer(bj_forLoopAIndex), PLAYER_STATE_RESOURCE_LUMBER, 0)
            endif
            RemoveUnit(udg_Heroes[bj_forLoopAIndex])
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    ConditionalTriggerExecute(udg_BallanceLevel[udg_TempInt])
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, udg_Colour[GetConvertedPlayerId(GetTriggerPlayer())] + ( GetPlayerName(GetTriggerPlayer()) + GetPlayerName(GetOwningPlayer(GetTriggerUnit())) ) + " has left the game. Game Auto Balanced.")
endfunction

//===========================================================================
trigger gg_trg_AutoAdjust = CreateTrigger()

function InitTrig_AutoAdjust
    TriggerRegisterPlayerEvent(gg_trg_AutoAdjust, Player(0), EVENT_PLAYER_LEAVE)
    TriggerRegisterPlayerEvent(gg_trg_AutoAdjust, Player(1), EVENT_PLAYER_LEAVE)
    TriggerRegisterPlayerEvent(gg_trg_AutoAdjust, Player(2), EVENT_PLAYER_LEAVE)
    TriggerRegisterPlayerEvent(gg_trg_AutoAdjust, Player(3), EVENT_PLAYER_LEAVE)
    TriggerRegisterPlayerEvent(gg_trg_AutoAdjust, Player(4), EVENT_PLAYER_LEAVE)
    TriggerRegisterPlayerEvent(gg_trg_AutoAdjust, Player(5), EVENT_PLAYER_LEAVE)
    TriggerAddAction(gg_trg_AutoAdjust, function Trig_AutoAdjust_Actions)
endfunction
