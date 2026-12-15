// @vjass.enable=1
//TESH.scrollpos=46
//TESH.alwaysfold=0
// The one which prevents items that don't 'work' being picked up.
 //from being*
function Trig_Untitled_Trigger_001_Func001Func001C returns boolean
    return not ( not (not udg_TempBoolean) )
endfunction



function Trig_Untitled_Trigger_001_Func002Func001Func001C returns boolean
    return not ( not (GetItemTypeId(GetManipulatedItem()) == udg_A_Belt_Item_Type[bj_forLoopAIndex] or GetItemTypeId(GetManipulatedItem()) == udg_A_Boots_Item_Type[bj_forLoopAIndex] or GetItemTypeId(GetManipulatedItem()) == udg_A_Gloves_Item_Type[bj_forLoopAIndex] or GetItemTypeId(GetManipulatedItem()) == udg_A_Neckless_Item_Type[bj_forLoopAIndex] or GetItemTypeId(GetManipulatedItem()) == udg_A_Ring_Item_Type[bj_forLoopAIndex]) )
endfunction

///////////////////////////////////////////////////////////////////////////////////////////
function Trig_ItemPickup_P1_Conditions returns boolean
    return not ( not ( udg_Heroes[1] == GetTriggerUnit() ) )
endfunction

function Trig_ItemPickup_P1_Func005Func001Func001C returns boolean
    return not ( not ( bj_forLoopAIndex == 34 ) ) and not ( not (not udg_Inventory_Found_Slot) )
endfunction



function Trig_ItemPickup_P1_Func012Func001Func001C returns boolean
    return not ( not ( GetItemLevel(GetManipulatedItem()) == bj_forLoopAIndex ) )
endfunction

function Trig_ItemPickup_P1_Func012C returns boolean
    return not ( not ( GetItemType(GetManipulatedItem()) == ITEM_TYPE_ARTIFACT ) )
endfunction


function Trig_ItemPickup_P1_Func014C returns boolean
    return not ( not ( GetItemType(GetManipulatedItem()) == ITEM_TYPE_CAMPAIGN ) )
endfunction


function Trig_ItemPickup_P1_Func016C returns boolean
    return not ( not ( GetItemType(GetManipulatedItem()) == ITEM_TYPE_POWERUP ) )
endfunction



function Trig_ItemPickup_P1_Func020Func002Func001C returns boolean
    return not ( not ( GetItemTypeId(GetManipulatedItem()) == udg_A_Helmet_Item_Type[bj_forLoopAIndex] ) )
endfunction


function Trig_ItemPickup_P1_Func020Func006Func001C returns boolean
    return not ( not ( GetItemTypeId(GetManipulatedItem()) == udg_A_Neckless_Item_Type[bj_forLoopAIndex] ) )
endfunction

function Trig_ItemPickup_P1_Func020Func008Func001C returns boolean
    return not ( not ( GetItemTypeId(GetManipulatedItem()) == udg_A_Gloves_Item_Type[bj_forLoopAIndex] ) )
endfunction

function Trig_ItemPickup_P1_Func020Func010Func001C returns boolean
    return not ( not ( GetItemTypeId(GetManipulatedItem()) == udg_A_Pants_Item_Type[bj_forLoopAIndex] ) )
endfunction

function Trig_ItemPickup_P1_Func020Func012Func001C returns boolean
    return not ( not ( GetItemTypeId(GetManipulatedItem()) == udg_A_Belt_Item_Type[bj_forLoopAIndex] ) )
endfunction

function Trig_ItemPickup_P1_Func020Func014Func001C returns boolean
    return not ( not ( GetItemTypeId(GetManipulatedItem()) == udg_A_Boots_Item_Type[bj_forLoopAIndex] ) )
endfunction

function Trig_ItemPickup_P1_Func020Func016Func001C returns boolean
    return not ( not ( GetItemTypeId(GetManipulatedItem()) == udg_A_Ring_Item_Type[bj_forLoopAIndex] ) )
endfunction


function Trig_ItemPickup_P1_Func020C returns boolean
    return not ( not ( GetItemType(GetManipulatedItem()) == ITEM_TYPE_CHARGED ) )
endfunction

// HERE!

function Trig_ItemPickup_P1_Func123A returns boolean
    return not ( not ( 'ankh' == GetItemTypeId(GetManipulatedItem()) ) )
endfunction

function Trig_ItemPickup_P1_Actions
    udg_Selection_Circle[GetConvertedPlayerId(GetTriggerPlayer())] = null
    udg_A_Inventory_FirstEmpty_Player1 = 0
    udg_Inventory_Found_Slot = false
    bj_forLoopAIndex = 20
    bj_forLoopAIndexEnd = 34
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if not ( not (not ( not ( udg_Inventory_Item_Player1[bj_forLoopAIndex] == null ) ) and not ( not (not udg_Inventory_Found_Slot) )) ) then
            udg_A_Inventory_FirstEmpty_Player1 = bj_forLoopAIndex
            udg_Inventory_Found_Slot = true
        else
            if Trig_ItemPickup_P1_Func005Func001Func001C() then
                udg_rect = GetUnitLoc(GetManipulatingUnit())
                CreateItemLoc( GetItemTypeId(GetManipulatedItem()), udg_rect )
                RemoveLocation(udg_rect)
                RemoveItem( GetManipulatedItem() )
                return
            endif
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    ////////
    udg_TempBoolean = true
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 100
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if not Trig_Untitled_Trigger_001_Func001Func001C() then
            if Trig_Untitled_Trigger_001_Func002Func001Func001C() then
                udg_TempBoolean = false
                udg_rect = GetUnitLoc(GetManipulatingUnit())
                CreateItemLoc( GetItemTypeId(GetManipulatedItem()), udg_rect )
                RemoveLocation(udg_rect)
                RemoveItem( GetManipulatedItem() )
                return
            endif
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    // Store data of the item
    udg_A_Item_Class_1[udg_A_Inventory_FirstEmpty_Player1] = GetItemType(GetManipulatedItem())
    udg_A_Item_Type_1[udg_A_Inventory_FirstEmpty_Player1] = GetItemTypeId(GetManipulatedItem())
    udg_A_Inventory_Item_ID_Player1[udg_A_Inventory_FirstEmpty_Player1] = GetItemLevel(GetManipulatedItem())
    udg_Inventory_Empty_Player1[udg_A_Inventory_FirstEmpty_Player1] = false
    // Weapons - Class: Artifacts
    if Trig_ItemPickup_P1_Func012C() then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 100
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if Trig_ItemPickup_P1_Func012Func001Func001C() then
                udg_rect = GetUnitLoc(udg_Inventory_Unit_ID1[udg_A_Inventory_FirstEmpty_Player1])
                CreateDestructableLoc( udg_A_Weapon_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 9.20, 1 )
                RemoveLocation(udg_rect)
                udg_Inventory_Item_Player1[udg_A_Inventory_FirstEmpty_Player1] = bj_lastCreatedDestructable
                // Store data of the item
                udg_A_Weapon_Item_Level_1[udg_A_Inventory_FirstEmpty_Player1] = GetItemLevel(GetManipulatedItem())
                udg_A_Item_Ability_1_1[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Weapon_Item_Ability_1[bj_forLoopAIndex]
                udg_A_Item_Ability_1_2[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Weapon_Item_Ability_2[bj_forLoopAIndex]
                udg_A_Item_Ability_1_3[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Weapon_Item_Ability_3[bj_forLoopAIndex]
                udg_A_Item_Ability_1_4[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Weapon_Item_Ability_4[bj_forLoopAIndex]
                udg_A_Item_Ability_1_5[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Weapon_Item_Ability_5[bj_forLoopAIndex]
                // Remove item
                RemoveItem( GetManipulatedItem() )
                return
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
    // Chest Armour - Class: Campaign
    if Trig_ItemPickup_P1_Func014C() then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 100
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if Trig_ItemPickup_P1_Func012Func001Func001C() then
                udg_rect = GetUnitLoc(udg_Inventory_Unit_ID1[udg_A_Inventory_FirstEmpty_Player1])
                CreateDestructableLoc( udg_A_Chest_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 9.20, 1 )
                RemoveLocation(udg_rect)
                udg_Inventory_Item_Player1[udg_A_Inventory_FirstEmpty_Player1] = bj_lastCreatedDestructable
                // Store data of the item
                udg_A_Chest_Item_Level_1[udg_A_Inventory_FirstEmpty_Player1] = GetItemLevel(GetManipulatedItem())
                udg_A_Item_Ability_1_1[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Chest_Item_Ability_1[bj_forLoopAIndex]
                udg_A_Item_Ability_1_2[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Chest_Item_Ability_2[bj_forLoopAIndex]
                udg_A_Item_Ability_1_3[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Chest_Item_Ability_3[bj_forLoopAIndex]
                udg_A_Item_Ability_1_4[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Chest_Item_Ability_4[bj_forLoopAIndex]
                udg_A_Item_Ability_1_5[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Chest_Item_Ability_5[bj_forLoopAIndex]
                // Remove item
                RemoveItem( GetManipulatedItem() )
                return
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
    // Potions - Class: Power Ups
    if Trig_ItemPickup_P1_Func016C() then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 100
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if Trig_ItemPickup_P1_Func012Func001Func001C() then
                // Create icon and set variable
                udg_rect = GetUnitLoc(udg_Inventory_Unit_ID1[udg_A_Inventory_FirstEmpty_Player1])
                CreateDestructableLoc( udg_A_Potion_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 9.20, 1 )
                RemoveLocation(udg_rect)
                udg_Inventory_Item_Player1[udg_A_Inventory_FirstEmpty_Player1] = bj_lastCreatedDestructable
                // Store data of the item
                udg_A_Potion_Item_Level_1[udg_A_Inventory_FirstEmpty_Player1] = GetItemLevel(GetManipulatedItem())
                // Remove item
                RemoveItem( GetManipulatedItem() )
                return
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
    // Add Ankh if item equals to ankh... kinda obvious heh?

    if Trig_ItemPickup_P1_Func123A() then
        udg_A_Item_Class_1[udg_A_Inventory_FirstEmpty_Player1] = GetItemType(null)
        udg_A_Item_Type_1[udg_A_Inventory_FirstEmpty_Player1] = GetItemTypeId(null)
        udg_A_Inventory_Item_ID_Player1[udg_A_Inventory_FirstEmpty_Player1] = GetItemLevel(null)
        udg_Inventory_Empty_Player1[udg_A_Inventory_FirstEmpty_Player1] = true
        udg_Inventory_Revive_Count[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = udg_Inventory_Revive_Count[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] + 1
        SetPlayerStateBJ( GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_LUMBER, udg_Inventory_Revive_Count[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] )
        RemoveItem( GetManipulatedItem() )
        return
    endif
    
    // All Other Items - Class: Charged
    if Trig_ItemPickup_P1_Func020C() then
        // Helmet
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 100
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if Trig_ItemPickup_P1_Func020Func002Func001C() then
                // Create icon and set variable, end trigger.
                udg_rect = GetUnitLoc(udg_Inventory_Unit_ID1[udg_A_Inventory_FirstEmpty_Player1])
                CreateDestructableLoc( udg_A_Helmet_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 9.20, 1 )
                RemoveLocation(udg_rect)
                udg_Inventory_Item_Player1[udg_A_Inventory_FirstEmpty_Player1] = bj_lastCreatedDestructable
                // Store data of the item
                udg_A_Helmet_Item_Level_1[udg_A_Inventory_FirstEmpty_Player1] = GetItemLevel(GetManipulatedItem())
                udg_A_Item_Ability_1_1[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Helmet_Item_Ability_1[bj_forLoopAIndex]
                udg_A_Item_Ability_1_2[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Helmet_Item_Ability_2[bj_forLoopAIndex]
                udg_A_Item_Ability_1_3[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Helmet_Item_Ability_3[bj_forLoopAIndex]
                udg_A_Item_Ability_1_4[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Helmet_Item_Ability_4[bj_forLoopAIndex]
                udg_A_Item_Ability_1_5[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Helmet_Item_Ability_5[bj_forLoopAIndex]
                // Remove item
                RemoveItem( GetManipulatedItem() )
                return
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        // Shoulder
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 100
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if Trig_ItemPickup_P1_Func020Func002Func001C() then
                udg_rect = GetUnitLoc(udg_Inventory_Unit_ID1[udg_A_Inventory_FirstEmpty_Player1])
                CreateDestructableLoc( udg_A_Shoulders_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 9.20, 1 )
                RemoveLocation(udg_rect)
                udg_Inventory_Item_Player1[udg_A_Inventory_FirstEmpty_Player1] = bj_lastCreatedDestructable
                // Store data of the item
                udg_A_Shoulders_Item_Level_1[bj_forLoopAIndex] = GetItemLevel(GetManipulatedItem())
                udg_A_Item_Ability_1_1[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Shoulders_Item_Ability_1[bj_forLoopAIndex]
                udg_A_Item_Ability_1_2[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Shoulders_Item_Ability_2[bj_forLoopAIndex]
                udg_A_Item_Ability_1_3[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Shoulders_Item_Ability_3[bj_forLoopAIndex]
                udg_A_Item_Ability_1_4[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Shoulders_Item_Ability_4[bj_forLoopAIndex]
                udg_A_Item_Ability_1_5[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Shoulders_Item_Ability_5[bj_forLoopAIndex]
                // Remove item
                RemoveItem( GetManipulatedItem() )
                return
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        // Neckless
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 100
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if Trig_ItemPickup_P1_Func020Func006Func001C() then
                udg_rect = GetUnitLoc(udg_Inventory_Unit_ID1[udg_A_Inventory_FirstEmpty_Player1])
                CreateDestructableLoc( udg_A_Neckless_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 9.20, 1 )
                RemoveLocation(udg_rect)
                udg_Inventory_Item_Player1[udg_A_Inventory_FirstEmpty_Player1] = bj_lastCreatedDestructable
                // Store data of the item
                udg_A_Neckless_Item_Level_1[bj_forLoopAIndex] = GetItemLevel(GetManipulatedItem())
                udg_A_Item_Ability_1_1[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Neckless_Item_Ability_1[bj_forLoopAIndex]
                udg_A_Item_Ability_1_2[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Neckless_Item_Ability_2[bj_forLoopAIndex]
                udg_A_Item_Ability_1_3[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Neckless_Item_Ability_3[bj_forLoopAIndex]
                udg_A_Item_Ability_1_4[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Neckless_Item_Ability_4[bj_forLoopAIndex]
                udg_A_Item_Ability_1_5[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Neckless_Item_Ability_5[bj_forLoopAIndex]
                // Remove item
                RemoveItem( GetManipulatedItem() )
                return
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        // Gloves
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 100
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if Trig_ItemPickup_P1_Func020Func008Func001C() then
                udg_rect = GetUnitLoc(udg_Inventory_Unit_ID1[udg_A_Inventory_FirstEmpty_Player1])
                CreateDestructableLoc( udg_A_Gloves_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 9.20, 1 )
                RemoveLocation(udg_rect)
                udg_Inventory_Item_Player1[udg_A_Inventory_FirstEmpty_Player1] = bj_lastCreatedDestructable
                // Store data of the item
                udg_A_Gloves_Item_Level_1[bj_forLoopAIndex] = GetItemLevel(GetManipulatedItem())
                udg_A_Item_Ability_1_1[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Gloves_Item_Ability_1[bj_forLoopAIndex]
                udg_A_Item_Ability_1_2[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Gloves_Item_Ability_2[bj_forLoopAIndex]
                udg_A_Item_Ability_1_3[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Gloves_Item_Ability_3[bj_forLoopAIndex]
                udg_A_Item_Ability_1_4[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Gloves_Item_Ability_4[bj_forLoopAIndex]
                udg_A_Item_Ability_1_5[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Gloves_Item_Ability_5[bj_forLoopAIndex]
                // Remove item
                RemoveItem( GetManipulatedItem() )
                return
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        // Pants
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 100
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if Trig_ItemPickup_P1_Func020Func010Func001C() then
                udg_rect = GetUnitLoc(udg_Inventory_Unit_ID1[udg_A_Inventory_FirstEmpty_Player1])
                CreateDestructableLoc( udg_A_Pants_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 9.20, 1 )
                RemoveLocation(udg_rect)
                udg_Inventory_Item_Player1[udg_A_Inventory_FirstEmpty_Player1] = bj_lastCreatedDestructable
                // Store data of the item
                udg_A_Pants_Item_Level_1[udg_A_Inventory_FirstEmpty_Player1] = GetItemLevel(GetManipulatedItem())
                udg_A_Item_Ability_1_1[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Pants_Item_Ability_1[bj_forLoopAIndex]
                udg_A_Item_Ability_1_2[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Pants_Item_Ability_2[bj_forLoopAIndex]
                udg_A_Item_Ability_1_3[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Pants_Item_Ability_3[bj_forLoopAIndex]
                udg_A_Item_Ability_1_4[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Pants_Item_Ability_4[bj_forLoopAIndex]
                udg_A_Item_Ability_1_5[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Pants_Item_Ability_5[bj_forLoopAIndex]
                // Remove item
                RemoveItem( GetManipulatedItem() )
                return
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        // Belt
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 100
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if Trig_ItemPickup_P1_Func020Func012Func001C() then
                udg_rect = GetUnitLoc(udg_Inventory_Unit_ID1[udg_A_Inventory_FirstEmpty_Player1])
                CreateDestructableLoc( udg_A_Belt_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 9.20, 1 )
                RemoveLocation(udg_rect)
                udg_Inventory_Item_Player1[udg_A_Inventory_FirstEmpty_Player1] = bj_lastCreatedDestructable
                // Store data of the item
                udg_A_Belt_Item_Level_1[bj_forLoopAIndex] = GetItemLevel(GetManipulatedItem())
                udg_A_Item_Ability_1_1[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Belt_Item_Ability_1[bj_forLoopAIndex]
                udg_A_Item_Ability_1_2[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Belt_Item_Ability_2[bj_forLoopAIndex]
                udg_A_Item_Ability_1_3[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Belt_Item_Ability_3[bj_forLoopAIndex]
                udg_A_Item_Ability_1_4[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Belt_Item_Ability_4[bj_forLoopAIndex]
                udg_A_Item_Ability_1_5[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Belt_Item_Ability_5[bj_forLoopAIndex]
                // Remove item
                RemoveItem( GetManipulatedItem() )
                return
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        // Boots
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 100
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if Trig_ItemPickup_P1_Func020Func014Func001C() then
                udg_rect = GetUnitLoc(udg_Inventory_Unit_ID1[udg_A_Inventory_FirstEmpty_Player1])
                CreateDestructableLoc( udg_A_Boots_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 9.20, 1 )
                RemoveLocation(udg_rect)
                udg_Inventory_Item_Player1[udg_A_Inventory_FirstEmpty_Player1] = bj_lastCreatedDestructable
                // Store data of the item
                udg_A_Boots_Item_Level_1[bj_forLoopAIndex] = GetItemLevel(GetManipulatedItem())
                udg_A_Item_Ability_1_1[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Boots_Item_Ability_1[bj_forLoopAIndex]
                udg_A_Item_Ability_1_2[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Boots_Item_Ability_2[bj_forLoopAIndex]
                udg_A_Item_Ability_1_3[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Boots_Item_Ability_3[bj_forLoopAIndex]
                udg_A_Item_Ability_1_4[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Boots_Item_Ability_4[bj_forLoopAIndex]
                udg_A_Item_Ability_1_5[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Boots_Item_Ability_5[bj_forLoopAIndex]
                // Remove item
                RemoveItem( GetManipulatedItem() )
                return
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        // Ring
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = 100
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if Trig_ItemPickup_P1_Func020Func016Func001C() then
                udg_rect = GetUnitLoc(udg_Inventory_Unit_ID1[udg_A_Inventory_FirstEmpty_Player1])
                CreateDestructableLoc( udg_A_Ring_Item_Icon[bj_forLoopAIndex], udg_rect, 270.00, 9.20, 1 )
                RemoveLocation(udg_rect)
                udg_Inventory_Item_Player1[udg_A_Inventory_FirstEmpty_Player1] = bj_lastCreatedDestructable
                // Store data of the item
                udg_A_Ring_Item_Level_1[bj_forLoopAIndex] = GetItemLevel(GetManipulatedItem())
                udg_A_Item_Ability_1_1[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Ring_Item_Ability_1[bj_forLoopAIndex]
                udg_A_Item_Ability_1_2[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Ring_Item_Ability_2[bj_forLoopAIndex]
                udg_A_Item_Ability_1_3[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Ring_Item_Ability_3[bj_forLoopAIndex]
                udg_A_Item_Ability_1_4[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Ring_Item_Ability_4[bj_forLoopAIndex]
                udg_A_Item_Ability_1_5[udg_A_Inventory_FirstEmpty_Player1] = udg_A_Ring_Item_Ability_5[bj_forLoopAIndex]
                // Remove item
                RemoveItem( GetManipulatedItem() )
                return
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
endfunction

//===========================================================================
function InitTrig_ItemPickup_P1_vJass
    gg_trg_ItemPickup_P1_vJass = CreateTrigger(  )
    TriggerRegisterAnyUnitEventBJ( gg_trg_ItemPickup_P1_vJass, EVENT_PLAYER_UNIT_PICKUP_ITEM )
    TriggerAddCondition( gg_trg_ItemPickup_P1_vJass, Condition( function Trig_ItemPickup_P1_Conditions ) )
    TriggerAddAction( gg_trg_ItemPickup_P1_vJass, function Trig_ItemPickup_P1_Actions )
endfunction


