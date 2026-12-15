//===========================================================================
// Trigger: DropItems
//===========================================================================
function Trig_DropItems_Actions
    // Player 1
    if udg_TempInt == 1 then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 34
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            udg_rect = GetUnitLoc(udg_Heroes[udg_TempInt])
            CreateItemLoc(udg_A_Item_Type_1[bj_forLoopAIndex], udg_rect)
            RemoveLocation(udg_rect)
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
    // Player 2
    if udg_TempInt == 2 then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 34
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            udg_rect = GetUnitLoc(udg_Heroes[udg_TempInt])
            CreateItemLoc(udg_A_Item_Type_2[bj_forLoopAIndex], udg_rect)
            RemoveLocation(udg_rect)
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
    // Player 3
    if udg_TempInt == 3 then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 34
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            udg_rect = GetUnitLoc(udg_Heroes[udg_TempInt])
            CreateItemLoc(udg_A_Item_Type_3[bj_forLoopAIndex], udg_rect)
            RemoveLocation(udg_rect)
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
    // Player 4
    if udg_TempInt == 4 then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 34
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            udg_rect = GetUnitLoc(udg_Heroes[udg_TempInt])
            CreateItemLoc(udg_A_Item_Type_4[bj_forLoopAIndex], udg_rect)
            RemoveLocation(udg_rect)
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
    // Player 5
    if udg_TempInt == 5 then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 34
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            udg_rect = GetUnitLoc(udg_Heroes[udg_TempInt])
            CreateItemLoc(udg_A_Item_Type_5[bj_forLoopAIndex], udg_rect)
            RemoveLocation(udg_rect)
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
    // Player 6
    if udg_TempInt == 6 then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 34
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            udg_rect = GetUnitLoc(udg_Heroes[udg_TempInt])
            CreateItemLoc(udg_A_Item_Type_6[bj_forLoopAIndex], udg_rect)
            RemoveLocation(udg_rect)
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
endfunction

//===========================================================================
trigger gg_trg_DropItems = CreateTrigger()

