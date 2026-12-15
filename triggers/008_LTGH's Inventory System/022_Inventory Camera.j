//===========================================================================
// Trigger: Inventory Camera
//===========================================================================
function Trig_Inventory_Camera_Conditions returns boolean
    return not ( not (not udg_TurnCameraOff) )
endfunction

function Trig_Inventory_Camera_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if udg_Inventory_Player_Is_Viewing[bj_forLoopAIndex] then
            CameraSetupApplyForPlayer(true, udg_Inventory_Camera[bj_forLoopAIndex], ConvertedPlayer(bj_forLoopAIndex), 0.01)
        else
            if udg_Heroes[bj_forLoopAIndex] != null then
                udg_rect = GetUnitLoc(udg_Heroes[udg_PlayerViewing[bj_forLoopAIndex]])
                PanCameraToTimedLocForPlayer(ConvertedPlayer(bj_forLoopAIndex), udg_rect, 0.10)
                SetCameraFieldForPlayer(ConvertedPlayer(bj_forLoopAIndex), CAMERA_FIELD_ANGLE_OF_ATTACK, 315.00, 0.01)
                SetCameraFieldForPlayer(ConvertedPlayer(bj_forLoopAIndex), CAMERA_FIELD_ROTATION, 140.00, 0.01)
                udg_z = GetCameraField(CAMERA_FIELD_ZOFFSET)+300 - (256- GetLocationZ(udg_rect))-GetCameraTargetPositionZ()
                SetCameraFieldForPlayer(ConvertedPlayer(bj_forLoopAIndex), CAMERA_FIELD_ZOFFSET, udg_z, 0.05)
                RemoveLocation(udg_rect)
            endif
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    StartTimerBJ(udg_Inventory_Camera_Test, false, 0.02)
endfunction

//===========================================================================
trigger gg_trg_Inventory_Camera = CreateTrigger()

function InitTrig_Inventory_Camera
    DisableTrigger(gg_trg_Inventory_Camera)
    TriggerRegisterTimerExpireEvent(gg_trg_Inventory_Camera, udg_Inventory_Camera_Test)
    TriggerAddCondition(gg_trg_Inventory_Camera, Condition(function Trig_Inventory_Camera_Conditions))
    TriggerAddAction(gg_trg_Inventory_Camera, function Trig_Inventory_Camera_Actions)
endfunction
