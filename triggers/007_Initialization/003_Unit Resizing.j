//===========================================================================
// Trigger: Unit Resizing
//===========================================================================
function Trig_Unit_Resizing_Actions
    group l__g1
    unit l__u1
    group l__g2
    unit l__u2
    group l__g3
    unit l__u3
    group l__g4
    unit l__u4
    l__g1 = GetUnitsOfTypeIdAll('n000')
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        udg_Zombie_Size = GetRandomInt(1, 3)
        if udg_Zombie_Size == 1 then
            SetUnitScalePercent(l__u1, 130.00, 130.00, 130.00)
        else
            DoNothing()
        endif
        if udg_Zombie_Size == 2 then
            SetUnitScalePercent(l__u1, 140.00, 140.00, 140.00)
        else
            DoNothing()
        endif
        if udg_Zombie_Size == 3 then
            SetUnitScalePercent(l__u1, 120.00, 120.00, 120.00)
        else
            DoNothing()
        endif
    endloop
    DestroyGroup(l__g1)
    l__g2 = GetUnitsOfTypeIdAll('n005')
    loop
        l__u2 = FirstOfGroup(l__g2)
        exitwhen l__u2 == null
        GroupRemoveUnit(l__g2, l__u2)
        udg_Zombie_Size = GetRandomInt(1, 4)
        if udg_Zombie_Size == 1 then
            SetUnitScalePercent(l__u2, 130.00, 130.00, 130.00)
        else
            DoNothing()
        endif
        if udg_Zombie_Size == 2 then
            SetUnitScalePercent(l__u2, 140.00, 140.00, 140.00)
        else
            DoNothing()
        endif
        if udg_Zombie_Size == 3 then
            SetUnitScalePercent(l__u2, 150.00, 150.00, 150.00)
        else
            DoNothing()
        endif
        if udg_Zombie_Size == 4 then
            SetUnitScalePercent(l__u2, 160.00, 160.00, 160.00)
        else
            DoNothing()
        endif
    endloop
    DestroyGroup(l__g2)
    l__g3 = GetUnitsOfTypeIdAll('n008')
    loop
        l__u3 = FirstOfGroup(l__g3)
        exitwhen l__u3 == null
        GroupRemoveUnit(l__g3, l__u3)
        udg_Zombie_Size = GetRandomInt(1, 4)
        if udg_Zombie_Size == 1 then
            SetUnitScalePercent(l__u3, 130.00, 130.00, 130.00)
        else
            DoNothing()
        endif
        if udg_Zombie_Size == 2 then
            SetUnitScalePercent(l__u3, 140.00, 140.00, 140.00)
        else
            DoNothing()
        endif
        if udg_Zombie_Size == 3 then
            SetUnitScalePercent(l__u3, 150.00, 150.00, 150.00)
        else
            DoNothing()
        endif
        if udg_Zombie_Size == 4 then
            SetUnitScalePercent(l__u3, 160.00, 160.00, 160.00)
        else
            DoNothing()
        endif
    endloop
    DestroyGroup(l__g3)
    l__g4 = GetUnitsOfTypeIdAll('n009')
    loop
        l__u4 = FirstOfGroup(l__g4)
        exitwhen l__u4 == null
        GroupRemoveUnit(l__g4, l__u4)
        udg_Zombie_Size = GetRandomInt(1, 4)
        if udg_Zombie_Size == 1 then
            SetUnitScalePercent(l__u4, 130.00, 130.00, 130.00)
        else
            DoNothing()
        endif
        if udg_Zombie_Size == 2 then
            SetUnitScalePercent(l__u4, 140.00, 140.00, 140.00)
        else
            DoNothing()
        endif
        if udg_Zombie_Size == 3 then
            SetUnitScalePercent(l__u4, 150.00, 150.00, 150.00)
        else
            DoNothing()
        endif
        if udg_Zombie_Size == 4 then
            SetUnitScalePercent(l__u4, 160.00, 160.00, 160.00)
        else
            DoNothing()
        endif
    endloop
    DestroyGroup(l__g4)
endfunction

//===========================================================================
trigger gg_trg_Unit_Resizing = CreateTrigger()

