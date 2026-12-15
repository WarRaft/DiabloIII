//===========================================================================
// Trigger: Inventory Variables ALSO IMPORTANT
//===========================================================================
function Trig_Inventory_Variables_ALSO_IMPORTANT_Actions
    group l__g1
    unit l__u1
    // Camera hovering over the inventory areas - Change camera according to the players locations.
    udg_Colour[1] = "|cffffda06"
    udg_Colour[2] = "|cffffda06"
    udg_Colour[3] = "|cffffda06"
    udg_Colour[4] = "|cffffda06"
    udg_Colour[5] = "|cffffda06"
    udg_Colour[6] = "|cffffda06"
    udg_Inventory_Camera[1] = gg_cam_Inventory_P1
    udg_Inventory_Camera[2] = gg_cam_Inventory_P2
    udg_Inventory_Camera[3] = gg_cam_Inventory_P3
    udg_Inventory_Camera[4] = gg_cam_Inventory_P4
    udg_Inventory_Camera[5] = gg_cam_Inventory_P5
    udg_Inventory_Camera[6] = gg_cam_Inventory_P6
    // Turn Off/On ItemPickUp to prevent conflict
    udg_PickItemTrigger[1] = gg_trg_ItemPickup_P1_vJass
    udg_PickItemTrigger[2] = gg_trg_ItemPickup_P2_vJass
    udg_PickItemTrigger[3] = gg_trg_ItemPickup_P3_vJass
    udg_PickItemTrigger[4] = gg_trg_ItemPickup_P4_vJass
    udg_PickItemTrigger[5] = gg_trg_ItemPickup_P5_vJass
    udg_PickItemTrigger[6] = gg_trg_ItemPickup_P6_vJass
    // Regions covering the inventory area - Set the regions to their areas.
    udg_Inventory_Visibility_Over_Invt[1] = gg_rct_Inventory_Part_1
    udg_Inventory_Visibility_Over_Invt[2] = gg_rct_Inventory_Part_2
    udg_Inventory_Visibility_Over_Invt[3] = gg_rct_Inventory_Part_3
    udg_Inventory_Visibility_Over_Invt[4] = gg_rct_Inventory_Part_4
    udg_Inventory_Visibility_Over_Invt[5] = gg_rct_Inventory_Part_5
    udg_Inventory_Visibility_Over_Invt[6] = gg_rct_Inventory_Part_6
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        l__g1 = GetUnitsInRectMatching(udg_Inventory_Visibility_Over_Invt[bj_forLoopAIndex], null)
        loop
            l__u1 = FirstOfGroup(l__g1)
            exitwhen l__u1 == null
            GroupRemoveUnit(l__g1, l__u1)
            SetUnitVertexColorBJ(l__u1, 100, 100, 100, 100.00)
        endloop
        DestroyGroup(l__g1)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    EnableTrigger(gg_trg_Inventory_Camera)
    StartTimerBJ(udg_Inventory_Camera_Test, false, 0.01)
    EnableTrigger(gg_trg_Inventory_Switch_Camera)
endfunction

//===========================================================================
trigger gg_trg_Inventory_Variables_ALSO_IMPORTANT = CreateTrigger()

