function Trig_Rain_of_Fire_Filter1 returns boolean
    return GetOwningPlayer(GetFilterUnit()) == Player(0)
endfunction

function Trig_Rain_of_Fire_Filter2 returns boolean
    return GetOwningPlayer(GetFilterUnit()) == Player(1)
endfunction

function Trig_Rain_of_Fire_Filter3 returns boolean
    return GetOwningPlayer(GetFilterUnit()) == Player(2)
endfunction

function Trig_Rain_of_Fire_Filter4 returns boolean
    return GetOwningPlayer(GetFilterUnit()) == Player(3)
endfunction

function Trig_Rain_of_Fire_Filter5 returns boolean
    return GetOwningPlayer(GetFilterUnit()) == Player(4)
endfunction

function Trig_Rain_of_Fire_Filter6 returns boolean
    return GetOwningPlayer(GetFilterUnit()) == Player(5)
endfunction

//===========================================================================
// Trigger: Rain of Fire
//===========================================================================
function Trig_Rain_of_Fire_Actions
    group l__g1
    unit l__u1
    group l__g2
    unit l__u2
    group l__g3
    unit l__u3
    group l__g4
    unit l__u4
    group l__g5
    unit l__u5
    group l__g6
    unit l__u6
    udg_RainOfFire_No = GetRandomInt(1, 9)
    if udg_RainOfFire_No == 1 then
        udg_FireRegion = gg_rct_Rect_072
    endif
    if udg_RainOfFire_No == 2 then
        udg_FireRegion = gg_rct_Rect_071
    endif
    if udg_RainOfFire_No == 3 then
        udg_FireRegion = gg_rct_Rect_169
    endif
    if udg_RainOfFire_No == 4 then
        udg_FireRegion = gg_rct_Rect_170
    endif
    if udg_RainOfFire_No == 5 then
        udg_FireRegion = gg_rct_Rect_142
    endif
    if udg_RainOfFire_No == 6 then
        udg_FireRegion = gg_rct_Rect_171
    endif
    if udg_RainOfFire_No == 7 then
        udg_FireRegion = gg_rct_Rect_069
    endif
    if udg_RainOfFire_No == 8 then
        udg_FireRegion = gg_rct_Rect_172
    endif
    if udg_RainOfFire_No == 9 then
        udg_FireRegion = gg_rct_Rect_070
    endif
    AddSpecialEffectLocBJ(GetRectCenter(udg_FireRegion), "war3mapImported\\Meteor.mdx")
    udg_RainOfFire = bj_lastCreatedEffect
    TriggerSleepAction(1.00)
    l__g1 = GetUnitsInRangeOfLocMatching(250.00, GetRectCenter(udg_FireRegion), Condition(function Trig_Rain_of_Fire_Filter1))
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        SetUnitLifeBJ(l__u1, GetUnitStateSwap(UNIT_STATE_LIFE, l__u1) - 350.00)
    endloop
    DestroyGroup(l__g1)
    l__g2 = GetUnitsInRangeOfLocMatching(250.00, GetRectCenter(udg_FireRegion), Condition(function Trig_Rain_of_Fire_Filter2))
    loop
        l__u2 = FirstOfGroup(l__g2)
        exitwhen l__u2 == null
        GroupRemoveUnit(l__g2, l__u2)
        SetUnitLifeBJ(l__u2, GetUnitStateSwap(UNIT_STATE_LIFE, l__u2) - 350.00)
    endloop
    DestroyGroup(l__g2)
    l__g3 = GetUnitsInRangeOfLocMatching(250.00, GetRectCenter(udg_FireRegion), Condition(function Trig_Rain_of_Fire_Filter3))
    loop
        l__u3 = FirstOfGroup(l__g3)
        exitwhen l__u3 == null
        GroupRemoveUnit(l__g3, l__u3)
        SetUnitLifeBJ(l__u3, GetUnitStateSwap(UNIT_STATE_LIFE, l__u3) - 350.00)
    endloop
    DestroyGroup(l__g3)
    l__g4 = GetUnitsInRangeOfLocMatching(250.00, GetRectCenter(udg_FireRegion), Condition(function Trig_Rain_of_Fire_Filter4))
    loop
        l__u4 = FirstOfGroup(l__g4)
        exitwhen l__u4 == null
        GroupRemoveUnit(l__g4, l__u4)
        SetUnitLifeBJ(l__u4, GetUnitStateSwap(UNIT_STATE_LIFE, l__u4) - 350.00)
    endloop
    DestroyGroup(l__g4)
    l__g5 = GetUnitsInRangeOfLocMatching(250.00, GetRectCenter(udg_FireRegion), Condition(function Trig_Rain_of_Fire_Filter5))
    loop
        l__u5 = FirstOfGroup(l__g5)
        exitwhen l__u5 == null
        GroupRemoveUnit(l__g5, l__u5)
        SetUnitLifeBJ(l__u5, GetUnitStateSwap(UNIT_STATE_LIFE, l__u5) - 350.00)
    endloop
    DestroyGroup(l__g5)
    l__g6 = GetUnitsInRangeOfLocMatching(250.00, GetRectCenter(udg_FireRegion), Condition(function Trig_Rain_of_Fire_Filter6))
    loop
        l__u6 = FirstOfGroup(l__g6)
        exitwhen l__u6 == null
        GroupRemoveUnit(l__g6, l__u6)
        SetUnitLifeBJ(l__u6, GetUnitStateSwap(UNIT_STATE_LIFE, l__u6) - 350.00)
    endloop
    DestroyGroup(l__g6)
    TriggerSleepAction(1.00)
    DestroyEffect(udg_RainOfFire)
endfunction

//===========================================================================
trigger gg_trg_Rain_of_Fire = CreateTrigger()

function InitTrig_Rain_of_Fire
    DisableTrigger(gg_trg_Rain_of_Fire)
    TriggerRegisterTimerEvent(gg_trg_Rain_of_Fire, 2.50, true)
    TriggerAddAction(gg_trg_Rain_of_Fire, function Trig_Rain_of_Fire_Actions)
endfunction
