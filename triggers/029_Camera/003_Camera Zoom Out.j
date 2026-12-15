// The trigger is off: its code is left out of the map's script.
// //===========================================================================
// // Trigger: Camera Zoom Out
// //===========================================================================
// function Trig_Camera_Zoom_Out_Actions
//     udg_Camera_Distance = GetCameraField(CAMERA_FIELD_TARGET_DISTANCE)
//     if ( ( udg_Camera_Distance >= 2000.00 ) ) then
//         DoNothing()
//     else
//         SetCameraFieldForPlayer(GetTriggerPlayer(), CAMERA_FIELD_TARGET_DISTANCE, ( GetCameraField(CAMERA_FIELD_TARGET_DISTANCE) + 300.00 ), 1.00)
//     endif
// endfunction
//
// //===========================================================================
// trigger gg_trg_Camera_Zoom_Out = CreateTrigger()
//
// function main
//     TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Zoom_Out, Player(0), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_DOWN)
//     TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Zoom_Out, Player(1), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_DOWN)
//     TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Zoom_Out, Player(2), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_DOWN)
//     TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Zoom_Out, Player(3), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_DOWN)
//     TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Zoom_Out, Player(4), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_DOWN)
//     TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Zoom_Out, Player(5), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_DOWN)
//     TriggerAddAction(gg_trg_Camera_Zoom_Out, function Trig_Camera_Zoom_Out_Actions)
// endfunction
