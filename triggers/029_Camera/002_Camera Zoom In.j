// The trigger is off: its code is left out of the map's script.
// //===========================================================================
// // Trigger: Camera Zoom In
// //===========================================================================
// function Trig_Camera_Zoom_In_Actions
//     udg_Camera_Distance = GetCameraField(CAMERA_FIELD_TARGET_DISTANCE)
//     if ( ( udg_Camera_Distance <= 1000.00 ) ) then
//         DoNothing()
//     else
//         SetCameraFieldForPlayer(GetTriggerPlayer(), CAMERA_FIELD_TARGET_DISTANCE, ( GetCameraField(CAMERA_FIELD_TARGET_DISTANCE) - 300.00 ), 1.00)
//     endif
// endfunction
//
// //===========================================================================
// trigger gg_trg_Camera_Zoom_In = CreateTrigger()
//
// function main
//     TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Zoom_In, Player(0), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_UP)
//     TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Zoom_In, Player(1), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_UP)
//     TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Zoom_In, Player(2), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_UP)
//     TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Zoom_In, Player(3), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_UP)
//     TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Zoom_In, Player(4), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_UP)
//     TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Zoom_In, Player(5), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_UP)
//     TriggerAddAction(gg_trg_Camera_Zoom_In, function Trig_Camera_Zoom_In_Actions)
// endfunction
