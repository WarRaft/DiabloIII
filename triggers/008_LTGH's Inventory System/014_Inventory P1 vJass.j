// @vjass.enable=1
//TESH.scrollpos=182
//TESH.alwaysfold=0

//Testing
function Trig_TESTING_Func007Func001Func001Func001C returns boolean
    return not ( not ( UnitItemInSlotBJ(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], bj_forLoopBIndex) == null ) )
endfunction

function Trig_TESTING_Func007Func001Func001C returns boolean
    return not ( not ( GetUnitUserData(GetTriggerUnit()) - 15 != bj_forLoopBIndex ) )
endfunction


//Prevent unnessisary removal of abilities
function Trig_DenyRemoveAbility returns boolean
    return not ( not ( udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] >= 1 ) ) and not ( not ( udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] <= 12 ) )
endfunction

function Trig_Inventory_P1_GUI_Copy_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'e001' ) ) and not ( not ( GetTriggerPlayer() == Player(0) ) )
endfunction

function Trig_Inventory_P1_GUI_Copy_Func004Func001C returns boolean
    return not ( not ( GetUnitUserData(GetTriggerUnit()) == udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] ) )
endfunction





function Trig_Inventory_P1_GUI_Copy_Func004Func017Func006Func001Func001C returns boolean
    return not ( not ( udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == udg_A_Potion_Item_Type_Pickup[bj_forLoopAIndex] ) )
endfunction


function Trig_Inventory_P1_GUI_Copy_Func004Func017Func009Func001C returns boolean
    return not ( not ( udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == udg_A_Helmet_Item_Type[bj_forLoopAIndex] ) )
endfunction

function Trig_Inventory_P1_GUI_Copy_Func004Func017Func011Func001C returns boolean
    return not ( not ( udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == udg_A_Shoulders_Item_Type[bj_forLoopAIndex] ) )
endfunction



function Trig_Inventory_P1_GUI_Copy_Func004Func017Func017Func001C returns boolean
    return not ( not ( udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == udg_A_Pants_Item_Type[bj_forLoopAIndex] ) )
endfunction


function Trig_Inventory_P1_GUI_Copy_Func004Func017Func021Func001C returns boolean
    return not ( not ( udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == udg_A_Boots_Item_Type[bj_forLoopAIndex] ) )
endfunction






function Trig_Inventory_P1_GUI_Copy_Func006Func005Func001Func001C returns boolean
    return not ( not ( udg_A_Inventory_Item_ID_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == bj_forLoopAIndex ) )
endfunction







function Trig_Inventory_P1_GUI_Copy_Func006Func011Func001Func001Func002C returns boolean
    return not ( not ( UnitItemInSlotBJ(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] - 15) != null ) )
endfunction


function Trig_Inventory_P1_GUI_Copy_Func006Func011Func004C returns boolean
    return GetUnitUserData(GetTriggerUnit()) == 16 or GetUnitUserData(GetTriggerUnit()) == 17 or GetUnitUserData(GetTriggerUnit()) == 18 or GetUnitUserData(GetTriggerUnit()) == 19
endfunction


function Trig_Inventory_P1_GUI_Copy_Func006Func013Func001Func001Func002Func003C returns boolean
    return udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] == 13 or udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] == 14 or udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] == 15
endfunction





function Trig_Inventory_P1_GUI_Copy_Func006Func015Func002C returns boolean
    return not ( not ( GetUnitUserData(GetTriggerUnit()) == 1 ) )
endfunction


function Trig_Inventory_P1_GUI_Copy_Func006Func015Func004C returns boolean
    return not ( not ( GetUnitUserData(GetTriggerUnit()) == 2 ) )
endfunction


function Trig_Inventory_P1_GUI_Copy_Func006Func015Func006C returns boolean
    return not ( not ( GetUnitUserData(GetTriggerUnit()) == 6 ) )
endfunction


function Trig_Inventory_P1_GUI_Copy_Func006Func015Func008C returns boolean
    return not ( not ( GetUnitUserData(GetTriggerUnit()) == 8 ) )
endfunction

function Trig_Inventory_P1_GUI_Copy_Func006Func015Func011C returns boolean
    return GetUnitUserData(GetTriggerUnit()) == 1 or GetUnitUserData(GetTriggerUnit()) == 2 or GetUnitUserData(GetTriggerUnit()) == 3 or GetUnitUserData(GetTriggerUnit()) == 4 or GetUnitUserData(GetTriggerUnit()) == 6 or GetUnitUserData(GetTriggerUnit()) == 7 or GetUnitUserData(GetTriggerUnit()) == 8 or GetUnitUserData(GetTriggerUnit()) == 9 or GetUnitUserData(GetTriggerUnit()) == 12
endfunction




function Trig_Inventory_P1_GUI_Copy_Func006Func017Func006Func002C returns boolean
    return udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] == 16 or udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] == 17 or udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] == 18 or udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] == 19
endfunction








function Trig_Inventory_P1_GUI_Copy_Func006C returns boolean
    return not ( not ( udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] == 1 ) ) and not ( not IsUnitAliveBJ(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())]) )
endfunction

function Trig_Inventory_P1_GUI_Copy_Actions
    ClearSelectionForPlayer( GetTriggerPlayer() )
    SelectUnitForPlayerSingle( udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], GetTriggerPlayer() )
    // Select a slot
    if not ( not (not udg_Inventory_Selected_Is_True[GetConvertedPlayerId(GetTriggerPlayer())]) ) and not ( not ( udg_A_Inventory_Item_ID_Player1[GetUnitUserData(GetTriggerUnit())] != 0 ) ) then
        if Trig_Inventory_P1_GUI_Copy_Func004Func001C() then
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
            // Delete Selection Circle
            RemoveDestructable( udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())] )
            udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())] = null
            // Reset Selection
            udg_Inventory_Selected_Is_True[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = false
            udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
            return
        endif
        // Removes old selection circle
        RemoveDestructable( udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())] )
        udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())] = null
        // Set New Circle
        udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = GetUnitUserData(GetTriggerUnit())
        udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 0
        // Create a new selection circle
        udg_rect = GetUnitLoc(GetTriggerUnit())
        CreateDestructableLoc( 'B00Z', udg_rect, 270.00, 9.20, 0 )
        RemoveLocation(udg_rect)
        udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())] = bj_lastCreatedDestructable
        udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = GetUnitUserData(GetTriggerUnit())
        udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 1
        // Show Multiboard
        // Remove Selection and Hide Multiboard if already selected
        if true then
            // Weapon
            if not ( not ( udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == ITEM_TYPE_ARTIFACT ) ) then
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = 100
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    if not ( not ( udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == udg_A_Weapon_Item_Type[bj_forLoopAIndex] ) ) then
                        if GetLocalPlayer() == GetTriggerPlayer() then
                        MultiboardDisplay(udg_A_Multiboard_Weapons[bj_forLoopAIndex], true)
                        MultiboardMinimize(udg_A_Multiboard_Weapons[bj_forLoopAIndex], false)
                        endif
                    endif
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
                // Chest
            endif
            // Chest
            if not ( not ( udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == ITEM_TYPE_CAMPAIGN ) ) then
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = 100
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    if not ( not ( udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == udg_A_Chest_Item_Type[bj_forLoopAIndex] ) ) then
                        if GetLocalPlayer() == GetTriggerPlayer() then
                        MultiboardDisplay(udg_A_Multiboard_Chest[bj_forLoopAIndex], true)
                        MultiboardMinimize(udg_A_Multiboard_Chest[bj_forLoopAIndex], false)
                        endif
                    endif
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
            endif
            // Potions
            if not ( not ( udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == ITEM_TYPE_POWERUP ) ) then
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = 100
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    if Trig_Inventory_P1_GUI_Copy_Func004Func017Func006Func001Func001C() then
                        if GetLocalPlayer() == GetTriggerPlayer() then
                        MultiboardDisplay(udg_A_Multiboard_Potions[bj_forLoopAIndex], true)
                        endif
                    endif
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
            endif
            // All Other Item
            // Helmet
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 100
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                if Trig_Inventory_P1_GUI_Copy_Func004Func017Func009Func001C() then
                    if GetLocalPlayer() == GetTriggerPlayer() then
                    MultiboardDisplay(udg_A_Multiboard_Helmet[bj_forLoopAIndex], true)
                    endif
                endif
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            // Shoulders
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 100
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                if Trig_Inventory_P1_GUI_Copy_Func004Func017Func011Func001C() then
                    if GetLocalPlayer() == GetTriggerPlayer() then
                    MultiboardDisplay(udg_A_Multiboard_Shoulders[bj_forLoopAIndex], true)
                    endif
                endif
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            // Neckless
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 100
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                if not ( not ( udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == udg_A_Neckless_Item_Type[bj_forLoopAIndex] ) ) then
                    if GetLocalPlayer() == GetTriggerPlayer() then
                    MultiboardDisplay(udg_A_Multiboard_Neckless[bj_forLoopAIndex], true)
                    endif
                endif
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            // Gloves
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 100
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                if not ( not ( udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == udg_A_Gloves_Item_Type[bj_forLoopAIndex] ) ) then
                    if GetLocalPlayer() == GetTriggerPlayer() then
                    MultiboardDisplay(udg_A_Multiboard_Gloves[bj_forLoopAIndex], true)
                    endif
                endif
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            // Pants
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 100
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                if Trig_Inventory_P1_GUI_Copy_Func004Func017Func017Func001C() then
                    if GetLocalPlayer() == GetTriggerPlayer() then
                    MultiboardDisplay(udg_A_Multiboard_Pants[bj_forLoopAIndex], true)
                    endif
                endif
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            // Belt
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 100
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                if not ( not ( udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == udg_A_Belt_Item_Type[bj_forLoopAIndex] ) ) then
                    if GetLocalPlayer() == GetTriggerPlayer() then
                    MultiboardDisplay(udg_A_Multiboard_Belt[bj_forLoopAIndex], true)
                    endif
                endif
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            // Boots
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 100
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                if Trig_Inventory_P1_GUI_Copy_Func004Func017Func021Func001C() then
                    if GetLocalPlayer() == GetTriggerPlayer() then
                    MultiboardDisplay(udg_A_Multiboard_Boots[bj_forLoopAIndex], true)
                    endif
                endif
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            // Ring
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 100
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                if not ( not ( udg_A_Item_Type_1[GetUnitUserData(GetTriggerUnit())] == udg_A_Ring_Item_Type[bj_forLoopAIndex] ) ) then
                    if GetLocalPlayer() == GetTriggerPlayer() then
                    MultiboardDisplay(udg_A_Multiboard_Ring[bj_forLoopAIndex], true)
                    endif
                endif
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            return
        endif
    endif
    // Equipping time!
    if Trig_Inventory_P1_GUI_Copy_Func006C() then
        // Removes old selection circle
        RemoveDestructable( udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())] )
        udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())] = null
        // One handed weapons
        if not ( not ( GetUnitUserData(GetTriggerUnit()) == 10 ) ) and not ( not ( udg_A_Inventory_Item_ID_Player1[10] == 0 ) ) and not ( not ( udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == ITEM_TYPE_ARTIFACT ) ) then
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 100
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                if Trig_Inventory_P1_GUI_Copy_Func006Func005Func001Func001C() then
                    // Temporary Solution: Restricts heroes' ability to add two weapons of same type to prevent bugs.
                    if not ( not ( udg_A_Item_Type_1[11] == udg_A_Weapon_Item_Type[bj_forLoopAIndex] ) ) then
                        // Remove old icon
                        udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        // Reset Selection
                        if GetLocalPlayer() == GetTriggerPlayer() then
                        MultiboardDisplay(udg_A_Multiboard_Weapons[bj_forLoopAIndex], false)
                        endif
                        return
                    else
                        udg_A_Inventory_Item_ID_Player1[GetUnitUserData(GetTriggerUnit())] = bj_forLoopAIndex
                        // Add Bonuses
                        udg_A_Item_Ability_1_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Weapon_Item_Ability_1[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_2[GetUnitUserData(GetTriggerUnit())] = udg_A_Weapon_Item_Ability_2[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_3[GetUnitUserData(GetTriggerUnit())] = udg_A_Weapon_Item_Ability_3[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_4[GetUnitUserData(GetTriggerUnit())] = udg_A_Weapon_Item_Ability_4[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_5[GetUnitUserData(GetTriggerUnit())] = udg_A_Weapon_Item_Ability_5[bj_forLoopAIndex]
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_1[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_2[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_3[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_4[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_5[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        // Create new icon
                        udg_rect = GetUnitLoc(GetTriggerUnit())
                        CreateDestructableLoc( udg_A_Weapon_Item_Icon[bj_forLoopAIndex], GetUnitLoc(GetTriggerUnit()), 270.00, 6.50, 1 )
                        RemoveLocation(udg_rect)
                        udg_Inventory_Item_Player1[GetUnitUserData(GetTriggerUnit())] = bj_lastCreatedDestructable
                        // Switch Values between slot
                        udg_A_Item_Class_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                        udg_A_Item_Type_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                        udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemType(null)
                        udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemTypeId(null)
                        // Remove old icon
                        RemoveDestructable( udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] )
                        // Reset Selection
                        udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = null
                        udg_A_Inventory_Item_ID_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = 0
                        udg_Inventory_Selected_Is_True[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = false
                        udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        if GetLocalPlayer() == GetTriggerPlayer() then
                        MultiboardDisplay(udg_A_Multiboard_Weapons[bj_forLoopAIndex], false)
                        endif
                        return
                    endif
                endif
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
        endif
        // Want to Duelwield?
        if not ( not ( 'Otch' == GetUnitTypeId(udg_Heroes_History[GetConvertedPlayerId(GetTriggerPlayer())]) ) ) and not ( not ( GetUnitUserData(GetTriggerUnit()) == 11 ) ) and not ( not ( udg_A_Inventory_Item_ID_Player1[11] == 0 ) ) and not ( not ( udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == ITEM_TYPE_ARTIFACT ) ) then
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 100
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                if Trig_Inventory_P1_GUI_Copy_Func006Func005Func001Func001C() then
                    // Temporary Solution: Restricts heroes' ability to add two weapons of same type to prevent bugs.
                    if not ( not ( udg_A_Item_Type_1[10] == udg_A_Weapon_Item_Type[bj_forLoopAIndex] ) ) then
                        // Remove old icon
                        udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        // Reset Selection
                        if GetLocalPlayer() == GetTriggerPlayer() then
                        MultiboardDisplay(udg_A_Multiboard_Weapons[bj_forLoopAIndex], false)
                        endif
                        return
                    else
                        udg_A_Inventory_Item_ID_Player1[GetUnitUserData(GetTriggerUnit())] = bj_forLoopAIndex
                        // Add Bonuses
                        udg_A_Item_Ability_1_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Weapon_Item_Ability_1[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_2[GetUnitUserData(GetTriggerUnit())] = udg_A_Weapon_Item_Ability_2[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_3[GetUnitUserData(GetTriggerUnit())] = udg_A_Weapon_Item_Ability_3[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_4[GetUnitUserData(GetTriggerUnit())] = udg_A_Weapon_Item_Ability_4[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_5[GetUnitUserData(GetTriggerUnit())] = udg_A_Weapon_Item_Ability_5[bj_forLoopAIndex]
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_1[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_2[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_3[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_4[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_5[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        // Create new icon
                        udg_rect = GetUnitLoc(GetTriggerUnit())
                        CreateDestructableLoc( udg_A_Weapon_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 6.50, 1 )
                        RemoveLocation(udg_rect)
                        udg_Inventory_Item_Player1[GetUnitUserData(GetTriggerUnit())] = bj_lastCreatedDestructable
                        // Switch Values between slot
                        udg_A_Item_Class_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                        udg_A_Item_Type_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                        udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemType(null)
                        udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemTypeId(null)
                        // Remove old icon
                        RemoveDestructable( udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] )
                        // Reset Selection
                        udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = null
                        udg_A_Inventory_Item_ID_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = 0
                        udg_Inventory_Selected_Is_True[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = false
                        udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        if GetLocalPlayer() == GetTriggerPlayer() then
                        MultiboardDisplay(udg_A_Multiboard_Weapons[bj_forLoopAIndex], false)
                        endif
                        return
                    endif
                endif
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
        endif
        // Chest Armour
        if not ( not ( GetUnitUserData(GetTriggerUnit()) == 5 ) ) and not ( not ( udg_A_Inventory_Item_ID_Player1[5] == 0 ) ) and not ( not ( udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == ITEM_TYPE_CAMPAIGN ) ) then
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 100
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                if Trig_Inventory_P1_GUI_Copy_Func006Func005Func001Func001C() then
                    udg_A_Inventory_Item_ID_Player1[GetUnitUserData(GetTriggerUnit())] = bj_forLoopAIndex
                    // Add Bonuses
                    udg_A_Item_Ability_1_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Chest_Item_Ability_1[bj_forLoopAIndex]
                    udg_A_Item_Ability_1_2[GetUnitUserData(GetTriggerUnit())] = udg_A_Chest_Item_Ability_2[bj_forLoopAIndex]
                    udg_A_Item_Ability_1_3[GetUnitUserData(GetTriggerUnit())] = udg_A_Chest_Item_Ability_3[bj_forLoopAIndex]
                    udg_A_Item_Ability_1_4[GetUnitUserData(GetTriggerUnit())] = udg_A_Chest_Item_Ability_4[bj_forLoopAIndex]
                    udg_A_Item_Ability_1_5[GetUnitUserData(GetTriggerUnit())] = udg_A_Chest_Item_Ability_5[bj_forLoopAIndex]
                    UnitAddAbilityBJ( udg_A_Item_Ability_1_1[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                    UnitAddAbilityBJ( udg_A_Item_Ability_1_2[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                    UnitAddAbilityBJ( udg_A_Item_Ability_1_3[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                    UnitAddAbilityBJ( udg_A_Item_Ability_1_4[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                    UnitAddAbilityBJ( udg_A_Item_Ability_1_5[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                    // Create new icon
                    udg_rect = GetUnitLoc(GetTriggerUnit())
                    CreateDestructableLoc( udg_A_Chest_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 6.50, 1 )
                    RemoveLocation(udg_rect)
                    udg_Inventory_Item_Player1[GetUnitUserData(GetTriggerUnit())] = bj_lastCreatedDestructable
                    // Switch Values between slot
                    udg_A_Item_Class_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                    udg_A_Item_Type_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                    udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemType(null)
                    udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemTypeId(null)
                    // Remove old icon
                    RemoveDestructable( udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] )
                    // Reset Selection
                    udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = null
                    udg_A_Inventory_Item_ID_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = 0
                    udg_Inventory_Selected_Is_True[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = false
                    udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                    udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                    if GetLocalPlayer() == GetTriggerPlayer() then
                    MultiboardDisplay(udg_A_Multiboard_Chest[bj_forLoopAIndex], false)
                    endif
                    return
                endif
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
        endif
        // Potions
        if not ( not ( udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == ITEM_TYPE_POWERUP ) ) and not ( not ( udg_A_Inventory_Item_ID_Player1[GetUnitUserData(GetTriggerUnit())] == 0 ) ) and not ( not Trig_Inventory_P1_GUI_Copy_Func006Func011Func004C() ) then
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 100
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                if Trig_Inventory_P1_GUI_Copy_Func004Func017Func006Func001Func001C() then
                    if Trig_Inventory_P1_GUI_Copy_Func006Func011Func001Func001Func002C() then
                        RemoveItem( UnitItemInSlotBJ(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] - 15) )
                    endif
                    DisableTrigger( udg_PickItemTrigger[GetConvertedPlayerId(GetTriggerPlayer())] )
                    udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = udg_A_Potion_Item_Type_Pickup[bj_forLoopAIndex]
                    //
                    udg_TempBoolean = false
                    udg_TempInt = bj_forLoopAIndex
                    udg_Temp_Item_Array[1] = null
                    udg_Temp_Item_Array[2] = null
                    udg_Temp_Item_Array[3] = null
                    udg_Temp_Item_Array[4] = null
                    bj_forLoopBIndex = 1
                    bj_forLoopBIndexEnd = 4
                    loop
                        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
                        if Trig_Untitled_Trigger_001_Func001Func001C() then
                            if Trig_TESTING_Func007Func001Func001C() then
                                if Trig_TESTING_Func007Func001Func001Func001C() then
                                    UnitAddItemByIdSwapped( 'ratf', udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                                    udg_Temp_Item_Array[bj_forLoopBIndex] = bj_lastCreatedItem
                                endif
                            else
                                UnitAddItemByIdSwapped( udg_A_Potion_Item_Type_Usable[udg_TempInt], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                                RemoveItem( udg_Temp_Item_Array[1] )
                                udg_Temp_Item_Array[1] = null
                                RemoveItem( udg_Temp_Item_Array[2] )
                                udg_Temp_Item_Array[2] = null
                                RemoveItem( udg_Temp_Item_Array[3] )
                                udg_Temp_Item_Array[3] = null
                                RemoveItem( udg_Temp_Item_Array[4] )
                                udg_Temp_Item_Array[4] = null
                                udg_TempBoolean = true
                            endif
                        endif
                        bj_forLoopBIndex = bj_forLoopBIndex + 1
                    endloop
                    //
                    udg_Inventory_Potions_Player1[GetUnitUserData(GetTriggerUnit())] = bj_lastCreatedItem
                    EnableTrigger( udg_PickItemTrigger[GetConvertedPlayerId(GetTriggerPlayer())] )
                    udg_A_Inventory_Item_ID_Player1[GetUnitUserData(GetTriggerUnit())] = udg_A_Inventory_Item_ID_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                    udg_Inventory_Potions_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = null
                    UnitDropItemSlotBJ( udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], bj_lastCreatedItem, GetUnitUserData(GetTriggerUnit()) - 15 )
                    // Delete icon & Selection Circle
                    RemoveDestructable( udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())] )
                    // Create new icon
                    udg_rect = GetUnitLoc(GetTriggerUnit())
                    CreateDestructableLoc( GetDestructableTypeId(udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]), udg_rect, 270.00, 6.50, 1 )
                    RemoveLocation(udg_rect)
                    udg_Inventory_Item_Player1[GetUnitUserData(GetTriggerUnit())] = bj_lastCreatedDestructable
                    // Switch Values between slot
                    udg_A_Item_Class_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                    udg_A_Item_Type_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                    udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemType(null)
                    udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemTypeId(null)
                    // Remove old icon
                    RemoveDestructable( udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] )
                    // Reset Selection
                    udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = null
                    udg_A_Inventory_Item_ID_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = 0
                    udg_Inventory_Selected_Is_True[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = false
                    udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                    udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                    if GetLocalPlayer() == GetTriggerPlayer() then
                    MultiboardDisplay(udg_A_Multiboard_Potions[bj_forLoopAIndex], false)
                    endif
                    return
                endif
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
        endif
        
        // Every other item.
        if not ( not ( udg_A_Inventory_Item_ID_Player1[GetUnitUserData(GetTriggerUnit())] == 0 ) ) and not ( not ( udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] == ITEM_TYPE_CHARGED ) ) and not ( not Trig_Inventory_P1_GUI_Copy_Func006Func015Func011C() ) then
            // Helmet
            if Trig_Inventory_P1_GUI_Copy_Func006Func015Func002C() then
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = 100
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    if Trig_Inventory_P1_GUI_Copy_Func004Func017Func009Func001C() then
                        udg_A_Inventory_Item_ID_Player1[GetUnitUserData(GetTriggerUnit())] = bj_forLoopAIndex
                        // Add Bonuses
                        udg_A_Item_Ability_1_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Helmet_Item_Ability_1[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_2[GetUnitUserData(GetTriggerUnit())] = udg_A_Helmet_Item_Ability_2[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_3[GetUnitUserData(GetTriggerUnit())] = udg_A_Helmet_Item_Ability_3[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_4[GetUnitUserData(GetTriggerUnit())] = udg_A_Helmet_Item_Ability_4[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_5[GetUnitUserData(GetTriggerUnit())] = udg_A_Helmet_Item_Ability_5[bj_forLoopAIndex]
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_1[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_2[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_3[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_4[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_5[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        // Create new icon
                        udg_rect = GetUnitLoc(GetTriggerUnit())
                        CreateDestructableLoc( udg_A_Helmet_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 6.50, 1 )
                        RemoveLocation(udg_rect)
                        udg_Inventory_Item_Player1[GetUnitUserData(GetTriggerUnit())] = bj_lastCreatedDestructable
                        // Switch Values between slot
                        udg_A_Item_Class_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                        udg_A_Item_Type_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                        udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemType(null)
                        udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemTypeId(null)
                        // Remove old icon
                        RemoveDestructable( udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] )
                        // Reset Selection
                        udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = null
                        udg_A_Inventory_Item_ID_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = 0
                        udg_Inventory_Selected_Is_True[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = false
                        udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        if GetLocalPlayer() == GetTriggerPlayer() then
                        MultiboardDisplay(udg_A_Multiboard_Helmet[bj_forLoopAIndex], false)
                        endif
                        return
                    endif
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
            endif
            // Shoulders
            if Trig_Inventory_P1_GUI_Copy_Func006Func015Func004C() then
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = 100
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    if Trig_Inventory_P1_GUI_Copy_Func004Func017Func011Func001C() then
                        udg_A_Inventory_Item_ID_Player1[GetUnitUserData(GetTriggerUnit())] = bj_forLoopAIndex
                        // Add Bonuses
                        udg_A_Item_Ability_1_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Shoulders_Item_Ability_1[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_2[GetUnitUserData(GetTriggerUnit())] = udg_A_Shoulders_Item_Ability_2[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_3[GetUnitUserData(GetTriggerUnit())] = udg_A_Shoulders_Item_Ability_3[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_4[GetUnitUserData(GetTriggerUnit())] = udg_A_Shoulders_Item_Ability_4[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_5[GetUnitUserData(GetTriggerUnit())] = udg_A_Shoulders_Item_Ability_5[bj_forLoopAIndex]
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_1[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_2[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_3[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_4[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_5[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        // Create new icon
                        udg_rect = GetUnitLoc(GetTriggerUnit())
                        CreateDestructableLoc( udg_A_Shoulders_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 6.50, 1 )
                        RemoveLocation(udg_rect)
                        udg_Inventory_Item_Player1[GetUnitUserData(GetTriggerUnit())] = bj_lastCreatedDestructable
                        // Switch Values between slot
                        udg_A_Item_Class_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                        udg_A_Item_Type_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                        udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemType(null)
                        udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemTypeId(null)
                        // Remove old icon
                        RemoveDestructable( udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] )
                        // Reset Selection
                        udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = null
                        udg_A_Inventory_Item_ID_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = 0
                        udg_Inventory_Selected_Is_True[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = false
                        udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        if GetLocalPlayer() == GetTriggerPlayer() then
                        MultiboardDisplay(udg_A_Multiboard_Shoulders[bj_forLoopAIndex], false)
                        endif
                        return
                    endif
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
            endif
            // Pants
            if Trig_Inventory_P1_GUI_Copy_Func006Func015Func006C() then
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = 100
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    if Trig_Inventory_P1_GUI_Copy_Func004Func017Func017Func001C() then
                        udg_A_Inventory_Item_ID_Player1[GetUnitUserData(GetTriggerUnit())] = bj_forLoopAIndex
                        // Add Bonuses
                        udg_A_Item_Ability_1_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Pants_Item_Ability_1[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_2[GetUnitUserData(GetTriggerUnit())] = udg_A_Pants_Item_Ability_2[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_3[GetUnitUserData(GetTriggerUnit())] = udg_A_Pants_Item_Ability_3[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_4[GetUnitUserData(GetTriggerUnit())] = udg_A_Pants_Item_Ability_4[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_5[GetUnitUserData(GetTriggerUnit())] = udg_A_Pants_Item_Ability_5[bj_forLoopAIndex]
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_1[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_2[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_3[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_4[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_5[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        // Create new icon
                        udg_rect = GetUnitLoc(GetTriggerUnit())
                        CreateDestructableLoc( udg_A_Pants_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 6.50, 1 )
                        RemoveLocation(udg_rect)
                        udg_Inventory_Item_Player1[GetUnitUserData(GetTriggerUnit())] = bj_lastCreatedDestructable
                        // Switch Values between slot
                        udg_A_Item_Class_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                        udg_A_Item_Type_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                        udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemType(null)
                        udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemTypeId(null)
                        // Remove old icon
                        RemoveDestructable( udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] )
                        // Reset Selection
                        udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = null
                        udg_A_Inventory_Item_ID_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = 0
                        udg_Inventory_Selected_Is_True[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = false
                        udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        if GetLocalPlayer() == GetTriggerPlayer() then
                        MultiboardDisplay(udg_A_Multiboard_Pants[bj_forLoopAIndex], false)
                        endif
                        return
                    endif
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
            endif
            // Boots
            if Trig_Inventory_P1_GUI_Copy_Func006Func015Func008C() then
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = 100
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    if Trig_Inventory_P1_GUI_Copy_Func004Func017Func021Func001C() then
                        udg_A_Inventory_Item_ID_Player1[GetUnitUserData(GetTriggerUnit())] = bj_forLoopAIndex
                        // Add Bonuses
                        udg_A_Item_Ability_1_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Boots_Item_Ability_1[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_2[GetUnitUserData(GetTriggerUnit())] = udg_A_Boots_Item_Ability_2[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_3[GetUnitUserData(GetTriggerUnit())] = udg_A_Boots_Item_Ability_3[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_4[GetUnitUserData(GetTriggerUnit())] = udg_A_Boots_Item_Ability_4[bj_forLoopAIndex]
                        udg_A_Item_Ability_1_5[GetUnitUserData(GetTriggerUnit())] = udg_A_Boots_Item_Ability_5[bj_forLoopAIndex]
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_1[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_2[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_3[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_4[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        UnitAddAbilityBJ( udg_A_Item_Ability_1_5[GetUnitUserData(GetTriggerUnit())], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                        // Create new icon
                        udg_rect = GetUnitLoc(GetTriggerUnit())
                        CreateDestructableLoc( udg_A_Boots_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 6.50, 1 )
                        RemoveLocation(udg_rect)
                        udg_Inventory_Item_Player1[GetUnitUserData(GetTriggerUnit())] = bj_lastCreatedDestructable
                        // Switch Values between slot
                        udg_A_Item_Class_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                        udg_A_Item_Type_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                        udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemType(null)
                        udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemTypeId(null)
                        // Remove old icon
                        RemoveDestructable( udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] )
                        // Reset Selection
                        udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = null
                        udg_A_Inventory_Item_ID_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = 0
                        udg_Inventory_Selected_Is_True[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = false
                        udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                        if GetLocalPlayer() == GetTriggerPlayer() then
                        MultiboardDisplay(udg_A_Multiboard_Boots[bj_forLoopAIndex], false)
                        endif
                        return
                    endif
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
            endif
        endif
        // Drop Item
        if not ( not ( GetTriggerUnit() == gg_unit_e001_0388 ) ) then
            if Trig_DenyRemoveAbility() then
                UnitRemoveAbilityBJ( udg_A_Item_Ability_1_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                UnitRemoveAbilityBJ( udg_A_Item_Ability_1_2[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                UnitRemoveAbilityBJ( udg_A_Item_Ability_1_3[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                UnitRemoveAbilityBJ( udg_A_Item_Ability_1_4[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                UnitRemoveAbilityBJ( udg_A_Item_Ability_1_5[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
            endif
            // If Ress are equipped
            if not ( not Trig_Inventory_P1_GUI_Copy_Func006Func013Func001Func001Func002Func003C() ) then
                udg_Inventory_Revive_Count[GetConvertedPlayerId(GetTriggerPlayer())] = udg_Inventory_Revive_Count[GetConvertedPlayerId(GetTriggerPlayer())] - 1
                SetPlayerStateBJ( GetTriggerPlayer(), PLAYER_STATE_RESOURCE_LUMBER, udg_Inventory_Revive_Count[GetConvertedPlayerId(GetTriggerPlayer())] )
            endif
            // If Potions are equipped
            if not ( not Trig_Inventory_P1_GUI_Copy_Func006Func017Func006Func002C() ) then
                bj_forLoopBIndex = 1
                bj_forLoopBIndexEnd = 3
                loop
                    exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
                    RemoveItem( UnitItemInSlotBJ(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] - 15) )
                    udg_Inventory_Potions_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] - 15] = null
                    bj_forLoopBIndex = bj_forLoopBIndex + 1
                endloop
            endif
            udg_rect = GetUnitLoc(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())])
            CreateItemLoc( udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]], udg_rect )
            RemoveLocation(udg_rect)
            // Delete Selection Circle
            RemoveDestructable( udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())] )
            udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())] = null
            // Switch Values between slot
            udg_A_Item_Class_1[GetUnitUserData(GetTriggerUnit())] = GetItemType(null)
            udg_A_Item_Type_1[GetUnitUserData(GetTriggerUnit())] = GetItemTypeId(null)
            udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemType(null)
            udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemTypeId(null)
            // Delete old Icon
            RemoveDestructable( udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] )
            // Reset Selection
            udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = null
            udg_A_Inventory_Item_ID_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = 0
            udg_Inventory_Selected_Is_True[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = false
            udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 0
            udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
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
            return
        endif
        // Move Slot
        bj_forLoopAIndex = 20
        bj_forLoopAIndexEnd = 34
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if not ( not ( udg_A_Inventory_Item_ID_Player1[bj_forLoopAIndex] == 0 ) ) and not ( not ( GetUnitUserData(GetTriggerUnit()) == bj_forLoopAIndex ) ) then
                if Trig_DenyRemoveAbility() then
                    UnitRemoveAbilityBJ( udg_A_Item_Ability_1_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                    UnitRemoveAbilityBJ( udg_A_Item_Ability_1_2[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                    UnitRemoveAbilityBJ( udg_A_Item_Ability_1_3[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                    UnitRemoveAbilityBJ( udg_A_Item_Ability_1_4[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                    UnitRemoveAbilityBJ( udg_A_Item_Ability_1_5[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]], udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())] )
                endif
                // If Ress are equipped
                if not ( not Trig_Inventory_P1_GUI_Copy_Func006Func013Func001Func001Func002Func003C() ) then
                    bj_forLoopBIndex = 1
                    bj_forLoopBIndexEnd = 3
                    loop
                        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
                        udg_Inventory_Revive_Count[GetConvertedPlayerId(GetTriggerPlayer())] = udg_Inventory_Revive_Count[GetConvertedPlayerId(GetTriggerPlayer())] - 1
                        SetPlayerStateBJ( GetTriggerPlayer(), PLAYER_STATE_RESOURCE_LUMBER, udg_Inventory_Revive_Count[GetConvertedPlayerId(GetTriggerPlayer())] )
                        bj_forLoopBIndex = bj_forLoopBIndex + 1
                    endloop
                endif
                // If Potions are equipped
                if not ( not Trig_Inventory_P1_GUI_Copy_Func006Func017Func006Func002C() ) then
                    bj_forLoopBIndex = 1
                    bj_forLoopBIndexEnd = 3
                    loop
                        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
                        RemoveItem( UnitItemInSlotBJ(udg_Heroes[GetConvertedPlayerId(GetTriggerPlayer())], udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] - 15) )
                        udg_Inventory_Potions_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] - 15] = bj_lastCreatedItem
                        bj_forLoopBIndex = bj_forLoopBIndex + 1
                    endloop
                endif
                // Delete Selection Circle
                RemoveDestructable( udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())] )
                udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())] = null
                // Create new icon
                udg_rect = GetUnitLoc(GetTriggerUnit())
                CreateDestructableLoc( GetDestructableTypeId(udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]), udg_rect, 270.00, 9.20, 1 )
                RemoveLocation(udg_rect)
                udg_Inventory_Item_Player1[GetUnitUserData(GetTriggerUnit())] = bj_lastCreatedDestructable
                // Switch Values between slot
                RemoveDestructable( udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] )
                // Switch Values between slot
                udg_A_Inventory_Item_ID_Player1[GetUnitUserData(GetTriggerUnit())] = udg_A_Inventory_Item_ID_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                udg_A_Item_Class_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                udg_A_Item_Type_1[GetUnitUserData(GetTriggerUnit())] = udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]]
                udg_A_Item_Class_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemType(null)
                udg_A_Item_Type_1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = GetItemTypeId(null)
                // Reset Selection
                udg_Inventory_Item_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = null
                udg_A_Inventory_Item_ID_Player1[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = 0
                udg_Inventory_Selected_Is_True[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = false
                udg_Inventory_Selected_True_False[GetConvertedPlayerId(GetTriggerPlayer())] = 0
                udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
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
                return
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        // Reset Selection
        udg_Inventory_Selected_Is_True[udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())]] = false
        udg_Inventory_Selected_Slot[GetConvertedPlayerId(GetTriggerPlayer())] = 0
    endif
endfunction

//===========================================================================
function InitTrig_Inventory_P1_vJass
    gg_trg_Inventory_P1_vJass = CreateTrigger(  )
    TriggerRegisterPlayerSelectionEventBJ( gg_trg_Inventory_P1_vJass, Player(0), true )
    TriggerRegisterPlayerSelectionEventBJ( gg_trg_Inventory_P1_vJass, Player(1), true )
    TriggerRegisterPlayerSelectionEventBJ( gg_trg_Inventory_P1_vJass, Player(2), true )
    TriggerRegisterPlayerSelectionEventBJ( gg_trg_Inventory_P1_vJass, Player(3), true )
    TriggerRegisterPlayerSelectionEventBJ( gg_trg_Inventory_P1_vJass, Player(4), true )
    TriggerRegisterPlayerSelectionEventBJ( gg_trg_Inventory_P1_vJass, Player(5), true )
    TriggerAddCondition( gg_trg_Inventory_P1_vJass, Condition( function Trig_Inventory_P1_GUI_Copy_Conditions ) )
    TriggerAddAction( gg_trg_Inventory_P1_vJass, function Trig_Inventory_P1_GUI_Copy_Actions )
endfunction
