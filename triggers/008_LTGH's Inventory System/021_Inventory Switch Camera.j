destructable array trg__Inventory_Switch_Camera_e1
integer trg__Inventory_Switch_Camera_n1 = 0
destructable array trg__Inventory_Switch_Camera_e2
integer trg__Inventory_Switch_Camera_n2 = 0

function Trig_Inventory_Switch_Camera_Gather1
    trg__Inventory_Switch_Camera_e1[trg__Inventory_Switch_Camera_n1] = GetEnumDestructable()
    trg__Inventory_Switch_Camera_n1 = trg__Inventory_Switch_Camera_n1 + 1
endfunction

function Trig_Inventory_Switch_Camera_Gather2
    trg__Inventory_Switch_Camera_e2[trg__Inventory_Switch_Camera_n2] = GetEnumDestructable()
    trg__Inventory_Switch_Camera_n2 = trg__Inventory_Switch_Camera_n2 + 1
endfunction

//===========================================================================
// Trigger: Inventory Switch Camera
//===========================================================================
function Trig_Inventory_Switch_Camera_Conditions returns boolean
    return not ( not ( udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] != null ) ) and not ( not (not udg_TurnCameraOff) )
endfunction

function Trig_Inventory_Switch_Camera_Actions
    integer l__i1
    destructable l__e1
    integer l__i2
    destructable l__e2
    if not udg_Inventory_Player_Is_Viewing[GetConvertedPlayerId(GetTriggerPlayer())] then
        PauseUnit(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], true)
        udg_Inventory_Player_Is_Viewing[GetConvertedPlayerId(GetTriggerPlayer())] = true
        if GetLocalPlayer() == GetTriggerPlayer() then
        DisplayCineFilter(false)
        EnableDragSelect(false, false)
        EnablePreSelect(false, false)
        endif
        CreateFogModifierRectBJ(true, GetTriggerPlayer(), FOG_OF_WAR_VISIBLE, udg_Inventory_Visibility_Over_Invt[GetConvertedPlayerId(GetTriggerPlayer())])
        CameraSetupApplyForPlayer(true, udg_Inventory_Camera[GetConvertedPlayerId(GetTriggerPlayer())], GetTriggerPlayer(), 0)
        SelectUnitForPlayerSingle(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], GetTriggerPlayer())
        trg__Inventory_Switch_Camera_n1 = 0
        EnumDestructablesInRect(udg_Inventory_Visibility_Over_Invt[GetConvertedPlayerId(GetTriggerPlayer())], null, function Trig_Inventory_Switch_Camera_Gather1)
        l__i1 = 0
        loop
            exitwhen l__i1 >= trg__Inventory_Switch_Camera_n1
            l__e1 = trg__Inventory_Switch_Camera_e1[l__i1]
            ShowDestructable(l__e1, true)
            l__i1 = l__i1 + 1
        endloop
        DEAD[IND[GetPlayerId(GetTriggerPlayer())]] = true
    else
        PauseUnit(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], false)
        udg_Inventory_Player_Is_Viewing[GetConvertedPlayerId(GetTriggerPlayer())] = false
        if GetLocalPlayer() == GetTriggerPlayer() then
        EnableDragSelect(true, true)
        EnablePreSelect(true, true)
        DisplayCineFilter(true)
        endif
        CreateFogModifierRectBJ(true, GetTriggerPlayer(), FOG_OF_WAR_FOGGED, udg_Inventory_Visibility_Over_Invt[GetConvertedPlayerId(GetTriggerPlayer())])
        udg_rect = GetUnitLoc(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())])
        PanCameraToTimedLocForPlayer(GetTriggerPlayer(), udg_rect, 0)
        RemoveLocation(udg_rect)
        SetCameraFieldForPlayer(GetTriggerPlayer(), CAMERA_FIELD_TARGET_DISTANCE, 1800.00, 0.00)
        SelectUnitForPlayerSingle(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], GetTriggerPlayer())
        trg__Inventory_Switch_Camera_n2 = 0
        EnumDestructablesInRect(udg_Inventory_Visibility_Over_Invt[GetConvertedPlayerId(GetTriggerPlayer())], null, function Trig_Inventory_Switch_Camera_Gather2)
        l__i2 = 0
        loop
            exitwhen l__i2 >= trg__Inventory_Switch_Camera_n2
            l__e2 = trg__Inventory_Switch_Camera_e2[l__i2]
            ShowDestructable(l__e2, false)
            l__i2 = l__i2 + 1
        endloop
        // Delete Selection Circle
        RemoveDestructable(udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())])
        udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())] = null
        udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 0
        udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
        // Hide multiboard
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 100
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if GetLocalPlayer() == GetTriggerPlayer() then
            MultiboardDisplay(udg_A_Multiboard_Helmet[bj_forLoopAIndex], false)
            MultiboardDisplay(udg_A_Multiboard_Shoulders[bj_forLoopAIndex], false)
            MultiboardDisplay(udg_A_Multiboard_Neckless[bj_forLoopAIndex], false)
            MultiboardDisplay(udg_A_Multiboard_Gloves[bj_forLoopAIndex], false)
            MultiboardDisplay(udg_A_Multiboard_Chest[bj_forLoopAIndex], false)
            MultiboardDisplay(udg_A_Multiboard_Pants[bj_forLoopAIndex], false)
            MultiboardDisplay(udg_A_Multiboard_Belt[bj_forLoopAIndex], false)
            MultiboardDisplay(udg_A_Multiboard_Boots[bj_forLoopAIndex], false)
            MultiboardDisplay(udg_A_Multiboard_Ring[bj_forLoopAIndex], false)
            MultiboardDisplay(udg_A_Multiboard_Weapons[bj_forLoopAIndex], false)
            MultiboardDisplay(udg_A_Multiboard_Ress[bj_forLoopAIndex], false)
            MultiboardDisplay(udg_A_Multiboard_Potions[bj_forLoopAIndex], false)
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        DEAD[IND[GetPlayerId(GetTriggerPlayer())]] = false
    endif
endfunction

//===========================================================================
trigger gg_trg_Inventory_Switch_Camera = CreateTrigger()

function InitTrig_Inventory_Switch_Camera
    DisableTrigger(gg_trg_Inventory_Switch_Camera)
    TriggerRegisterPlayerEvent(gg_trg_Inventory_Switch_Camera, Player(0), EVENT_PLAYER_END_CINEMATIC)
    TriggerRegisterPlayerEvent(gg_trg_Inventory_Switch_Camera, Player(1), EVENT_PLAYER_END_CINEMATIC)
    TriggerRegisterPlayerEvent(gg_trg_Inventory_Switch_Camera, Player(2), EVENT_PLAYER_END_CINEMATIC)
    TriggerRegisterPlayerEvent(gg_trg_Inventory_Switch_Camera, Player(3), EVENT_PLAYER_END_CINEMATIC)
    TriggerRegisterPlayerEvent(gg_trg_Inventory_Switch_Camera, Player(4), EVENT_PLAYER_END_CINEMATIC)
    TriggerRegisterPlayerEvent(gg_trg_Inventory_Switch_Camera, Player(5), EVENT_PLAYER_END_CINEMATIC)
    TriggerAddCondition(gg_trg_Inventory_Switch_Camera, Condition(function Trig_Inventory_Switch_Camera_Conditions))
    TriggerAddAction(gg_trg_Inventory_Switch_Camera, function Trig_Inventory_Switch_Camera_Actions)
endfunction
