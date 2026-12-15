// The trigger is off: its code is left out of the map's script.
// //===========================================================================
// // Trigger: TESTING
// //===========================================================================
// function Trig_TESTING_Actions
//     udg_TempBoolean = false
//     udg_TempInt = GetForLoopIndexA()
//     udg_Temp_Item_Array[1] = null
//     udg_Temp_Item_Array[2] = null
//     udg_Temp_Item_Array[3] = null
//     udg_Temp_Item_Array[4] = null
//     bj_forLoopBIndex = 1
//     bj_forLoopBIndexEnd = 4
//     loop
//         exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
//         if ( ( udg_TempBoolean == false ) ) then
//             if ( ( ( GetUnitUserData(GetTriggerUnit()) - 15 ) != GetForLoopIndexB() ) ) then
//                 if ( ( UnitItemInSlotBJ(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], GetForLoopIndexB()) == null ) ) then
//                     UnitAddItemByIdSwapped('ratf', udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())])
//                     udg_Temp_Item_Array[GetForLoopIndexB()] = GetLastCreatedItem()
//                 endif
//             else
//                 RemoveItem(udg_Temp_Item_Array[1])
//                 udg_Temp_Item_Array[1] = null
//                 RemoveItem(udg_Temp_Item_Array[2])
//                 udg_Temp_Item_Array[2] = null
//                 RemoveItem(udg_Temp_Item_Array[3])
//                 udg_Temp_Item_Array[3] = null
//                 RemoveItem(udg_Temp_Item_Array[4])
//                 udg_Temp_Item_Array[4] = null
//                 udg_TempBoolean = true
//             endif
//         endif
//         bj_forLoopBIndex = bj_forLoopBIndex + 1
//     endloop
// endfunction
//
// //===========================================================================
// trigger gg_trg_TESTING = CreateTrigger()
//
// function main
//     TriggerAddAction(gg_trg_TESTING, function Trig_TESTING_Actions)
// endfunction
