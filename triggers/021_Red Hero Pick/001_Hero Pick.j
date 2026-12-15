//===========================================================================
// Trigger: Hero Pick
// // Character Selection Modification (Barbarian Mana Leak Tie In)
// // May 21 2009
// // Ray Maloney
// 
// 1. A Barbarian comes into play with 0 mana.
//===========================================================================
function Trig_Hero_Pick_Conditions returns boolean
    return not ( not (not udg_PlayerSelectsUnit[GetConvertedPlayerId(GetTriggerPlayer())]) ) and not ( not ( udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())] == GetTriggerUnit() ) )
endfunction

function Trig_Hero_Pick_Actions
    udg_PlayerViewing[GetConvertedPlayerId(GetTriggerPlayer())] = GetConvertedPlayerId(GetTriggerPlayer())
    udg_TempUnitGroup = GetUnitsSelectedAll(GetTriggerPlayer())
    ClearTextMessagesBJ(GetForceOfPlayer(GetTriggerPlayer()))
    if 'Otch' == GetUnitTypeId(udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())]) then
        SetPlayerName(GetTriggerPlayer(), udg_PlayerNames[GetConvertedPlayerId(GetTriggerPlayer())] + " [Barbarian]")
        DisplayTextToForce(GetForceOfPlayer(GetTriggerPlayer()), "TRIGSTR_6614")
        CreateNUnitsAtLoc(1, GetUnitTypeId(udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())]), GetTriggerPlayer(), GetRectCenter(gg_rct_Rect_019), bj_UNIT_FACING)
        UnitAddAbility(bj_lastCreatedUnit, 'A04V')
        SetPlayerAbilityAvailable(GetTriggerPlayer(), 'A04V', false)
        udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] = bj_lastCreatedUnit
        SetUnitManaBJ(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], 0)
        ReplaceUnitBJ(udg_Inventory_Dummy[GetConvertedPlayerId(GetTriggerPlayer()) - 1], 'h003', bj_UNIT_STATE_METHOD_RELATIVE)
        udg_Inventory_Dummy[GetConvertedPlayerId(GetTriggerPlayer()) - 1] = bj_lastReplacedUnit
    endif
    if 'Hamg' == GetUnitTypeId(udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())]) then
        SetPlayerName(GetTriggerPlayer(), udg_PlayerNames[GetConvertedPlayerId(GetTriggerPlayer())] + " [Wizard]")
        DisplayTextToForce(GetForceOfPlayer(GetTriggerPlayer()), "TRIGSTR_6615")
        CreateNUnitsAtLoc(1, GetUnitTypeId(udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())]), GetTriggerPlayer(), GetRectCenter(gg_rct_Rect_019), bj_UNIT_FACING)
        SetUnitColor(bj_lastCreatedUnit, GetPlayerColor(GetTriggerPlayer()))
        udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] = bj_lastCreatedUnit
        ReplaceUnitBJ(udg_Inventory_Dummy[GetConvertedPlayerId(GetTriggerPlayer()) - 1], 'h002', bj_UNIT_STATE_METHOD_RELATIVE)
        udg_Inventory_Dummy[GetConvertedPlayerId(GetTriggerPlayer()) - 1] = bj_lastReplacedUnit
    endif
    if 'Ulic' == GetUnitTypeId(udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())]) then
        SetPlayerName(GetTriggerPlayer(), udg_PlayerNames[GetConvertedPlayerId(GetTriggerPlayer())] + " [Witch Doctor]")
        DisplayTextToForce(GetForceOfPlayer(GetTriggerPlayer()), "TRIGSTR_6616")
        CreateNUnitsAtLoc(1, GetUnitTypeId(udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())]), GetTriggerPlayer(), GetRectCenter(gg_rct_Rect_019), bj_UNIT_FACING)
        udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] = bj_lastCreatedUnit
        ReplaceUnitBJ(udg_Inventory_Dummy[GetConvertedPlayerId(GetTriggerPlayer()) - 1], 'h004', bj_UNIT_STATE_METHOD_RELATIVE)
        udg_Inventory_Dummy[GetConvertedPlayerId(GetTriggerPlayer()) - 1] = bj_lastReplacedUnit
    endif
    if 'O002' == GetUnitTypeId(udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())]) then
        SetPlayerName(GetTriggerPlayer(), udg_PlayerNames[GetConvertedPlayerId(GetTriggerPlayer())] + " [Monk]")
        DisplayTextToForce(GetForceOfPlayer(GetTriggerPlayer()), "TRIGSTR_6617")
        CreateNUnitsAtLoc(1, GetUnitTypeId(udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())]), GetTriggerPlayer(), GetRectCenter(gg_rct_Rect_019), bj_UNIT_FACING)
        udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] = bj_lastCreatedUnit
        ReplaceUnitBJ(udg_Inventory_Dummy[GetConvertedPlayerId(GetTriggerPlayer()) - 1], 'h005', bj_UNIT_STATE_METHOD_RELATIVE)
        udg_Inventory_Dummy[GetConvertedPlayerId(GetTriggerPlayer()) - 1] = bj_lastReplacedUnit
    endif
    IssuePointOrderLoc( udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], "move", GetRectCenter(gg_rct_Rect_003) )
    SetCameraFieldForPlayer(GetTriggerPlayer(), CAMERA_FIELD_TARGET_DISTANCE, 1800.00, 0)
    SetPlayerStateBJ(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_LUMBER, 3)
    udg_Inventory_Revive_Count[GetConvertedPlayerId(GetTriggerPlayer())] = 3
    SelectUnitForPlayerSingle(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], GetTriggerPlayer())
    udg_PlayerSelectsUnit[GetConvertedPlayerId(GetTriggerPlayer())] = true
    udg_TempUnitArray[GetConvertedPlayerId(GetTriggerPlayer())] = null
    // Balance System
    ConditionalTriggerExecute(gg_trg_PlayerAutoAdjust)
endfunction

//===========================================================================
trigger gg_trg_Hero_Pick = CreateTrigger()

function InitTrig_Hero_Pick
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Hero_Pick, Player(0), true)
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Hero_Pick, Player(1), true)
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Hero_Pick, Player(2), true)
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Hero_Pick, Player(3), true)
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Hero_Pick, Player(4), true)
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Hero_Pick, Player(5), true)
    TriggerAddCondition(gg_trg_Hero_Pick, Condition(function Trig_Hero_Pick_Conditions))
    TriggerAddAction(gg_trg_Hero_Pick, function Trig_Hero_Pick_Actions)
endfunction
