//===========================================================================
// Trigger: Trigger
//===========================================================================

function Trig_Trigger_Actions
    force l__f1
    integer l__i1
    player l__p1
    force l__f2
    integer l__i2
    player l__p2
    force l__f3
    integer l__i3
    player l__p3
    group l__g4
    unit l__u4
    group l__g5
    unit l__u5
    group l__g6
    unit l__u6
    DisableTrigger(GetTriggeringTrigger())
    udg_TurnCameraOff = true
    CinematicModeExBJ(true, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    PauseAllUnitsBJ(true)
    SetUnitPositionLocFacingLocBJ(udg_Heroes[1], GetRectCenter(gg_rct_Rect_112_Copy_Copy_3), GetRectCenter(gg_rct_Rect_111))
    SetUnitPositionLocFacingLocBJ(udg_Heroes[2], GetRectCenter(gg_rct_Rect_112_Copy), GetRectCenter(gg_rct_Rect_111))
    SetUnitPositionLocFacingLocBJ(udg_Heroes[3], GetRectCenter(gg_rct_Rect_112), GetRectCenter(gg_rct_Rect_111))
    SetUnitPositionLocFacingLocBJ(udg_Heroes[4], GetRectCenter(gg_rct_Rect_112_Copy_Copy), GetRectCenter(gg_rct_Rect_111))
    SetUnitPositionLocFacingLocBJ(udg_Heroes[5], GetRectCenter(gg_rct_Rect_112_Copy_Copy_2), GetRectCenter(gg_rct_Rect_111))
    SetUnitPositionLocFacingLocBJ(udg_Heroes[6], GetRectCenter(gg_rct_Rect_112_Copy_Copy_4), GetRectCenter(gg_rct_Rect_111))
    l__f1 = bj_FORCE_ALL_PLAYERS
    l__i1 = 0
    loop
        exitwhen l__i1 >= bj_MAX_PLAYER_SLOTS
        l__p1 = Player(l__i1)
        if IsPlayerInForce(l__p1, l__f1) then
            PanCameraToTimedLocForPlayer(l__p1, GetRectCenter(gg_rct_Rect_119), 3.00)
        endif
        l__i1 = l__i1 + 1
    endloop
    PolledWait(3.00)
    l__f2 = bj_FORCE_ALL_PLAYERS
    l__i2 = 0
    loop
        exitwhen l__i2 >= bj_MAX_PLAYER_SLOTS
        l__p2 = Player(l__i2)
        if IsPlayerInForce(l__p2, l__f2) then
            CameraSetEQNoiseForPlayer(l__p2, 8.00)
        endif
        l__i2 = l__i2 + 1
    endloop
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_718")
    PolledWait(3.00)
    l__f3 = bj_FORCE_ALL_PLAYERS
    l__i3 = 0
    loop
        exitwhen l__i3 >= bj_MAX_PLAYER_SLOTS
        l__p3 = Player(l__i3)
        if IsPlayerInForce(l__p3, l__f3) then
            CameraClearNoiseForPlayer(l__p3)
        endif
        l__i3 = l__i3 + 1
    endloop
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_120), "Abilities\\Spells\\Human\\ThunderClap\\ThunderClapCaster.mdl")
    KillDestructable(gg_dest_DTg7_2414)
    CinematicModeExBJ(false, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    udg_TurnCameraOff = false
    StartTimerBJ(udg_Inventory_Camera_Test, false, 0.02)
    PauseAllUnitsBJ(false)
    l__g4 = GetUnitsInRectMatching(gg_rct_Rect_111, null)
    loop
        l__u4 = FirstOfGroup(l__g4)
        exitwhen l__u4 == null
        GroupRemoveUnit(l__g4, l__u4)
        IssuePointOrderLoc( l__u4, "attack", GetRectCenter(gg_rct_Rect_112) )
    endloop
    DestroyGroup(l__g4)
    PolledWait(10.00)
    CreateNUnitsAtLoc(7, 'u004', Player(11), GetRectCenter(gg_rct_Rect_111), bj_UNIT_FACING)
    l__g5 = GetUnitsInRectMatching(gg_rct_Rect_111, null)
    loop
        l__u5 = FirstOfGroup(l__g5)
        exitwhen l__u5 == null
        GroupRemoveUnit(l__g5, l__u5)
        SetUnitColor(l__u5, ConvertPlayerColor(12))
        IssuePointOrderLoc( l__u5, "attack", GetRectCenter(gg_rct_Rect_112) )
    endloop
    DestroyGroup(l__g5)
    PolledWait(10.00)
    CreateNUnitsAtLoc(1, 'u003', Player(11), GetRectCenter(gg_rct_Rect_111), bj_UNIT_FACING)
    l__g6 = GetUnitsInRectMatching(gg_rct_Rect_111, null)
    loop
        l__u6 = FirstOfGroup(l__g6)
        exitwhen l__u6 == null
        GroupRemoveUnit(l__g6, l__u6)
        SetUnitColor(l__u6, ConvertPlayerColor(12))
        IssuePointOrderLoc( l__u6, "attack", GetRectCenter(gg_rct_Rect_112) )
    endloop
    DestroyGroup(l__g6)
endfunction

//===========================================================================
trigger gg_trg_Trigger = CreateTrigger()

function InitTrig_Trigger
    TriggerRegisterEnterRectSimple(gg_trg_Trigger, gg_rct_Rect_118)
    TriggerAddCondition(gg_trg_Trigger, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_Trigger, function Trig_Trigger_Actions)
endfunction
