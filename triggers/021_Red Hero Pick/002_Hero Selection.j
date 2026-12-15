//===========================================================================
// Trigger: Hero Selection
//===========================================================================
function Trig_Hero_Selection_Conditions returns boolean
    return not ( not (not udg_PlayerSelectsUnit[GetConvertedPlayerId(GetTriggerPlayer())]) )
endfunction

function Trig_Hero_Selection_Actions
    if udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())] != GetTriggerUnit() and GetUnitTypeId(GetTriggerUnit()) == 'Hamg' then
        ClearTextMessagesBJ(GetForceOfPlayer(GetTriggerPlayer()))
        DisplayTextToForce(GetForceOfPlayer(GetTriggerPlayer()), "TRIGSTR_6688")
    endif
    if udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())] != GetTriggerUnit() and GetUnitTypeId(GetTriggerUnit()) == 'O002' then
        ClearTextMessagesBJ(GetForceOfPlayer(GetTriggerPlayer()))
        DisplayTextToForce(GetForceOfPlayer(GetTriggerPlayer()), "TRIGSTR_6681")
    endif
    if udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())] != GetTriggerUnit() and GetUnitTypeId(GetTriggerUnit()) == 'Otch' then
        ClearTextMessagesBJ(GetForceOfPlayer(GetTriggerPlayer()))
        DisplayTextToForce(GetForceOfPlayer(GetTriggerPlayer()), "TRIGSTR_6689")
    endif
    if udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())] != GetTriggerUnit() and GetUnitTypeId(GetTriggerUnit()) == 'Ulic' then
        ClearTextMessagesBJ(GetForceOfPlayer(GetTriggerPlayer()))
        DisplayTextToForce(GetForceOfPlayer(GetTriggerPlayer()), "TRIGSTR_6690")
    endif
    udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())] = GetTriggerUnit()
endfunction

//===========================================================================
trigger gg_trg_Hero_Selection = CreateTrigger()

function InitTrig_Hero_Selection
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Hero_Selection, Player(0), true)
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Hero_Selection, Player(1), true)
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Hero_Selection, Player(2), true)
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Hero_Selection, Player(3), true)
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Hero_Selection, Player(4), true)
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Hero_Selection, Player(5), true)
    TriggerAddCondition(gg_trg_Hero_Selection, Condition(function Trig_Hero_Selection_Conditions))
    TriggerAddAction(gg_trg_Hero_Selection, function Trig_Hero_Selection_Actions)
endfunction
