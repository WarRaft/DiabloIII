//===========================================================================
// Trigger: Hero Repick
//===========================================================================
function Trig_Hero_Repick_Conditions returns boolean
    return not ( not (not udg_DisableRepick[GetConvertedPlayerId(GetTriggerPlayer())]) )
endfunction

function Trig_Hero_Repick_Actions
    RemoveUnit(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())])
    udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] = null
    udg_PlayerSelectsUnit[GetConvertedPlayerId(GetTriggerPlayer())] = false
endfunction

//===========================================================================
trigger gg_trg_Hero_Repick = CreateTrigger()

function InitTrig_Hero_Repick
    TriggerRegisterPlayerChatEvent(gg_trg_Hero_Repick, Player(0), "-repick", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Hero_Repick, Player(1), "-repick", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Hero_Repick, Player(2), "-repick", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Hero_Repick, Player(3), "-repick", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Hero_Repick, Player(4), "-repick", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Hero_Repick, Player(5), "-repick", true)
    TriggerAddCondition(gg_trg_Hero_Repick, Condition(function Trig_Hero_Repick_Conditions))
    TriggerAddAction(gg_trg_Hero_Repick, function Trig_Hero_Repick_Actions)
endfunction
