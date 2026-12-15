//===========================================================================
// Trigger: Dance
//===========================================================================
function Trig_Dance_Actions
    if GetUnitTypeId(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())]) == 'Otch' then
        SetUnitAnimation(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], "Stand Victory")
    endif
    if GetUnitTypeId(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())]) == 'Ulic' then
        SetUnitAnimation(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], "Stand Victory")
    endif
    if GetUnitTypeId(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())]) == 'Hamg' then
        SetUnitAnimation(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], "Spell")
    endif
    if GetUnitTypeId(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())]) == 'O002' then
        SetUnitAnimation(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], "STAND READY")
    endif
endfunction

//===========================================================================
trigger gg_trg_Dance = CreateTrigger()

function InitTrig_Dance
    TriggerRegisterPlayerChatEvent(gg_trg_Dance, Player(0), "-dance", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Dance, Player(1), "-dance", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Dance, Player(2), "-dance", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Dance, Player(3), "-dance", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Dance, Player(4), "-dance", true)
    TriggerRegisterPlayerChatEvent(gg_trg_Dance, Player(5), "-dance", true)
    TriggerAddAction(gg_trg_Dance, function Trig_Dance_Actions)
endfunction
