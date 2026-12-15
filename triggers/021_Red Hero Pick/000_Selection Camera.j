//===========================================================================
// Trigger: Selection Camera
//===========================================================================
function Trig_Selection_Camera_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if not udg_PlayerSelectsUnit[bj_forLoopAIndex] then
            CameraSetupApplyForPlayer(true, gg_cam_Camera_017_Copy, ConvertedPlayer(bj_forLoopAIndex), 0.10)
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

//===========================================================================
trigger gg_trg_Selection_Camera = CreateTrigger()

function InitTrig_Selection_Camera
    DisableTrigger(gg_trg_Selection_Camera)
    TriggerRegisterTimerEvent(gg_trg_Selection_Camera, 0.10, true)
    TriggerAddAction(gg_trg_Selection_Camera, function Trig_Selection_Camera_Actions)
endfunction
