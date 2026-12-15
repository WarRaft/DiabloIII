//===========================================================================
// Trigger: Inventory Use potion
//===========================================================================
function Trig_Inventory_Use_potion_Actions
    // Player 1
    if GetManipulatingUnit() == udg_Heroes[1] then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 4
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if GetManipulatedItem() == UnitItemInSlotBJ(GetManipulatingUnit(), bj_forLoopAIndex) then
                // Remove Value
                udg_A_Item_Class_1[bj_forLoopAIndex + 15] = GetItemType(null)
                udg_A_Item_Type_1[bj_forLoopAIndex + 15] = GetItemTypeId(null)
                // Delete icon & Selection Circle
                RemoveDestructable(udg_Inventory_Item_Player1[bj_forLoopAIndex + 15])
                RemoveDestructable(udg_Selection_Circle[bj_forLoopAIndex + 15])
                // Reset Selection
                udg_Inventory_Item_Player1[bj_forLoopAIndex + 15] = null
                udg_A_Inventory_Item_ID_Player1[bj_forLoopAIndex + 15] = 0
                udg_Inventory_Selected_Is_True[bj_forLoopAIndex + 15] = false
                udg_Inventory_Selected_Slot[bj_forLoopAIndex + 15] = 0
                RemoveItem(GetManipulatedItem())
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
    // Player 2
    if GetManipulatingUnit() == udg_Heroes[2] then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 4
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if GetManipulatedItem() == UnitItemInSlotBJ(GetManipulatingUnit(), bj_forLoopAIndex) then
                // Remove Value
                udg_A_Item_Class_2[bj_forLoopAIndex + 15] = GetItemType(null)
                udg_A_Item_Type_2[bj_forLoopAIndex + 15] = GetItemTypeId(null)
                // Delete icon & Selection Circle
                RemoveDestructable(udg_Inventory_Item_Player2[bj_forLoopAIndex + 15])
                RemoveDestructable(udg_Selection_Circle[bj_forLoopAIndex + 15])
                // Reset Selection
                udg_Inventory_Item_Player2[bj_forLoopAIndex + 15] = null
                udg_A_Inventory_Item_ID_Player2[bj_forLoopAIndex + 15] = 0
                udg_Inventory_Selected_Is_True[bj_forLoopAIndex + 15] = false
                udg_Inventory_Selected_Slot[bj_forLoopAIndex + 15] = 0
                RemoveItem(GetManipulatedItem())
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
    // Player 3
    if GetManipulatingUnit() == udg_Heroes[3] then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 4
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if GetManipulatedItem() == UnitItemInSlotBJ(GetManipulatingUnit(), bj_forLoopAIndex) then
                udg_TempInt = bj_forLoopAIndex + 15
                // Remove Value
                udg_A_Item_Class_3[bj_forLoopAIndex + 15] = GetItemType(null)
                udg_A_Item_Type_3[bj_forLoopAIndex + 15] = GetItemTypeId(null)
                // Delete icon & Selection Circle
                RemoveDestructable(udg_Inventory_Item_Player3[bj_forLoopAIndex + 15])
                RemoveDestructable(udg_Selection_Circle[bj_forLoopAIndex + 15])
                // Reset Selection
                udg_Inventory_Item_Player3[bj_forLoopAIndex + 15] = null
                udg_A_Inventory_Item_ID_Player3[bj_forLoopAIndex + 15] = 0
                udg_Inventory_Selected_Is_True[bj_forLoopAIndex + 15] = false
                udg_Inventory_Selected_Slot[bj_forLoopAIndex + 15] = 0
                RemoveItem(GetManipulatedItem())
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
    // Player 4
    if GetManipulatingUnit() == udg_Heroes[4] then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 4
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if GetManipulatedItem() == UnitItemInSlotBJ(GetManipulatingUnit(), bj_forLoopAIndex) then
                udg_TempInt = bj_forLoopAIndex + 15
                // Remove Value
                udg_A_Item_Class_4[bj_forLoopAIndex + 15] = GetItemType(null)
                udg_A_Item_Type_4[bj_forLoopAIndex + 15] = GetItemTypeId(null)
                // Delete icon & Selection Circle
                RemoveDestructable(udg_Inventory_Item_Player4[udg_TempInt])
                RemoveDestructable(udg_Selection_Circle[udg_TempInt])
                // Reset Selection
                udg_Inventory_Item_Player4[udg_TempInt] = null
                udg_A_Inventory_Item_ID_Player4[udg_TempInt] = 0
                udg_Inventory_Selected_Is_True[udg_TempInt] = false
                udg_Inventory_Selected_Slot[udg_TempInt] = 0
                RemoveItem(GetManipulatedItem())
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
    // Player 5
    if GetManipulatingUnit() == udg_Heroes[5] then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 4
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if GetManipulatedItem() == UnitItemInSlotBJ(GetManipulatingUnit(), bj_forLoopAIndex) then
                udg_TempInt = bj_forLoopAIndex + 15
                // Remove Value
                udg_A_Item_Class_5[udg_TempInt] = GetItemType(null)
                udg_A_Item_Type_5[udg_TempInt] = GetItemTypeId(null)
                // Delete icon & Selection Circle
                RemoveDestructable(udg_Inventory_Item_Player5[udg_TempInt])
                RemoveDestructable(udg_Selection_Circle[udg_TempInt])
                // Reset Selection
                udg_Inventory_Item_Player5[udg_TempInt] = null
                udg_A_Inventory_Item_ID_Player5[udg_TempInt] = 0
                udg_Inventory_Selected_Is_True[udg_TempInt] = false
                udg_Inventory_Selected_Slot[udg_TempInt] = 0
                RemoveItem(GetManipulatedItem())
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
    // Player 6
    if GetManipulatingUnit() == udg_Heroes[6] then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 4
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if GetManipulatedItem() == UnitItemInSlotBJ(GetManipulatingUnit(), bj_forLoopAIndex) then
                udg_TempInt = bj_forLoopAIndex + 15
                // Remove Value
                udg_A_Item_Class_6[udg_TempInt] = GetItemType(null)
                udg_A_Item_Type_6[udg_TempInt] = GetItemTypeId(null)
                // Delete icon & Selection Circle
                RemoveDestructable(udg_Inventory_Item_Player6[udg_TempInt])
                RemoveDestructable(udg_Selection_Circle[udg_TempInt])
                // Reset Selection
                udg_Inventory_Item_Player6[udg_TempInt] = null
                udg_A_Inventory_Item_ID_Player6[udg_TempInt] = 0
                udg_Inventory_Selected_Is_True[udg_TempInt] = false
                udg_Inventory_Selected_Slot[udg_TempInt] = 0
                RemoveItem(GetManipulatedItem())
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
endfunction

//===========================================================================
trigger gg_trg_Inventory_Use_potion = CreateTrigger()

function InitTrig_Inventory_Use_potion
    TriggerRegisterAnyUnitEventBJ(gg_trg_Inventory_Use_potion, EVENT_PLAYER_UNIT_USE_ITEM)
    TriggerAddAction(gg_trg_Inventory_Use_potion, function Trig_Inventory_Use_potion_Actions)
endfunction
