// The trigger is off: its code is left out of the map's script.
// //===========================================================================
// // Trigger: BlockUnusableItems
// //===========================================================================
// function Trig_BlockUnusableItems_Actions
//     udg_TempBoolean = true
//     bj_forLoopAIndex = 1
//     bj_forLoopAIndexEnd = 100
//     loop
//         exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
//         if ( ( udg_TempBoolean == false ) ) then
//         else
//             if ( ( ( GetItemTypeId(GetManipulatedItem()) == udg_A_Belt_Item_Type[GetForLoopIndexA()] ) or ( GetItemTypeId(GetManipulatedItem()) == udg_A_Boots_Item_Type[GetForLoopIndexA()] ) or ( GetItemTypeId(GetManipulatedItem()) == udg_A_Gloves_Item_Type[GetForLoopIndexA()] ) or ( GetItemTypeId(GetManipulatedItem()) == udg_A_Neckless_Item_Type[GetForLoopIndexA()] ) or ( GetItemTypeId(GetManipulatedItem()) == udg_A_Ring_Item_Type[GetForLoopIndexB()] ) ) ) then
//                 udg_TempBoolean = false
//             endif
//         endif
//         bj_forLoopAIndex = bj_forLoopAIndex + 1
//     endloop
// endfunction
//
// //===========================================================================
// trigger gg_trg_BlockUnusableItems = CreateTrigger()
//
// function main
//     TriggerAddAction(gg_trg_BlockUnusableItems, function Trig_BlockUnusableItems_Actions)
// endfunction
