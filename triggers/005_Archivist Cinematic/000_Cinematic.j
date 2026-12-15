//===========================================================================
// Trigger: Cinematic
//===========================================================================
function Trig_Cinematic_Actions
    force l__f1
    integer l__i1
    player l__p1
    force l__f2
    integer l__i2
    player l__p2
    force l__f3
    integer l__i3
    player l__p3
    force l__f4
    integer l__i4
    player l__p4
    force l__f5
    integer l__i5
    player l__p5
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if udg_Inventory_Player_Is_Viewing[bj_forLoopAIndex] then
            ForceUICancelBJ(GetEnumPlayer())
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    TriggerSleepAction(0.50)
    CinematicModeExBJ(true, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    l__f1 = bj_FORCE_ALL_PLAYERS
    l__i1 = 0
    loop
        exitwhen l__i1 >= bj_MAX_PLAYER_SLOTS
        l__p1 = Player(l__i1)
        if IsPlayerInForce(l__p1, l__f1) then
            PanCameraToTimedLocForPlayer(l__p1, GetRectCenter(gg_rct_Rect_021_Copy_Copy), 0)
        endif
        l__i1 = l__i1 + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_Heroes_History[bj_forLoopAIndex] = udg_Heroes[bj_forLoopAIndex]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_Heroes[1] = null
    udg_Heroes[2] = null
    udg_Heroes[3] = null
    udg_Heroes[4] = null
    udg_Heroes[5] = null
    udg_Heroes[6] = null
    SetUnitAnimation(gg_unit_n002_0047, "spell")
    SetUnitPositionLoc(udg_Heroes[1], GetRectCenter(gg_rct_Rect_021_Copy_Copy))
    SetUnitPositionLoc(udg_Heroes[2], GetRectCenter(gg_rct_Rect_021_Copy_2_Copy))
    SetUnitPositionLoc(udg_Heroes[3], GetRectCenter(gg_rct_Rect_021_Copy_4))
    SetUnitPositionLoc(udg_Heroes[4], GetRectCenter(gg_rct_Rect_021_Copy_3_Copy_3))
    SetUnitPositionLoc(udg_Heroes[5], GetRectCenter(gg_rct_Rect_021_Copy_3_Copy_2_Copy))
    SetUnitPositionLoc(udg_Heroes[6], GetRectCenter(gg_rct_Rect_021_Copy_3_Copy_Copy))
    TriggerSleepAction(0.50)
    l__f2 = bj_FORCE_ALL_PLAYERS
    l__i2 = 0
    loop
        exitwhen l__i2 >= bj_MAX_PLAYER_SLOTS
        l__p2 = Player(l__i2)
        if IsPlayerInForce(l__p2, l__f2) then
            PanCameraToTimedLocForPlayer(l__p2, GetRectCenter(gg_rct_Rect_210), 2.00)
            SetCameraFieldForPlayer(l__p2, CAMERA_FIELD_TARGET_DISTANCE, 1600.00, 2.00)
        endif
        l__i2 = l__i2 + 1
    endloop
    IssuePointOrderLoc( udg_Heroes[1], "move", GetRectCenter(gg_rct_Rect_021_Copy_Copy_Copy) )
    IssuePointOrderLoc( udg_Heroes[2], "move", GetRectCenter(gg_rct_Rect_021_Copy_4_Copy) )
    IssuePointOrderLoc( udg_Heroes[3], "move", GetRectCenter(gg_rct_Rect_021_Copy_2_Copy_Copy) )
    IssuePointOrderLoc( udg_Heroes[4], "move", GetRectCenter(gg_rct_Rect_021_Copy_3_Copy_2_Copy_Copy) )
    IssuePointOrderLoc( udg_Heroes[5], "move", GetRectCenter(gg_rct_Rect_021_Copy_3_Copy_Copy_Copy) )
    IssuePointOrderLoc( udg_Heroes[6], "move", GetRectCenter(gg_rct_Rect_021_Copy_3_Copy_3_Copy) )
    TriggerSleepAction(4.00)
    PauseAllUnitsBJ(true)
    PauseUnit(gg_unit_n00Y_0159, false)
    SetUnitFacingToFaceLocTimed(gg_unit_n00Y_0159, GetRectCenter(gg_rct_Rect_021_Copy_Copy_Copy), 2.00)
    TriggerSleepAction(2.00)
    AddSpecialEffectTargetUnitBJ("overhead", gg_unit_n00Y_0159, "Objects\\RandomObject\\RandomObject.mdl")
    udg_Arch_SFX[0] = bj_lastCreatedEffect
    DestroyEffect(udg_Arch_SFX[0])
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 4.00, "TRIGSTR_2944")
    TriggerSleepAction(4.00)
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 6.00, "TRIGSTR_2945")
    SetUnitAnimation(gg_unit_n00Y_0159, "spell")
    AddSpecialEffectTargetUnitBJ("overhead", gg_unit_n00Y_0159, "Abilities\\Spells\\Other\\TalkToMe\\TalkToMe.mdl")
    udg_Arch_SFX[0] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n00Y_0159, "Abilities\\Spells\\Items\\VampiricPotion\\VampPotionCaster.mdl")
    udg_Arch_SFX[1] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n00Y_0159, "war3mapImported\\EerieFog.mdx")
    udg_Arch_SFX[2] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n00Y_0159, "war3mapImported\\EerieFog.mdx")
    udg_Arch_SFX[3] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n00Y_0159, "war3mapImported\\EerieFog.mdx")
    udg_Arch_SFX[4] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n00Y_0159, "war3mapImported\\EerieFog.mdx")
    udg_Arch_SFX[5] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n00Y_0159, "war3mapImported\\EerieFog.mdx")
    udg_Arch_SFX[6] = bj_lastCreatedEffect
    TriggerSleepAction(4.00)
    DestroyEffect(udg_Arch_SFX[0])
    DestroyEffect(udg_Arch_SFX[1])
    DestroyEffect(udg_Arch_SFX[2])
    DestroyEffect(udg_Arch_SFX[3])
    DestroyEffect(udg_Arch_SFX[4])
    DestroyEffect(udg_Arch_SFX[5])
    DestroyEffect(udg_Arch_SFX[6])
    SetUnitAnimation(gg_unit_n00Y_0159, "spell")
    l__f3 = bj_FORCE_ALL_PLAYERS
    l__i3 = 0
    loop
        exitwhen l__i3 >= bj_MAX_PLAYER_SLOTS
        l__p3 = Player(l__i3)
        if IsPlayerInForce(l__p3, l__f3) then
            CameraSetEQNoiseForPlayer(l__p3, 3.00)
        endif
        l__i3 = l__i3 + 1
    endloop
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n00Y_0159, "Abilities\\Spells\\NightElf\\Taunt\\TauntCaster.mdl")
    udg_Arch_SFX[7] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n00Y_0159, "war3mapImported\\FreezingRing.mdx")
    udg_Arch_SFX[8] = bj_lastCreatedEffect
    TriggerSleepAction(0.50)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        AddSpecialEffectTargetUnitBJ("origin", udg_Heroes[bj_forLoopAIndex], "Abilities\\Weapons\\Mortar\\ScatterShotTarget.mdl")
        udg_Arch_SFX[9] = bj_lastCreatedEffect
        SetUnitAnimation(udg_Heroes[bj_forLoopAIndex], "death")
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    TriggerSleepAction(2)
    SetUnitAnimation(gg_unit_n00Y_0159, "stand")
    l__f4 = bj_FORCE_ALL_PLAYERS
    l__i4 = 0
    loop
        exitwhen l__i4 >= bj_MAX_PLAYER_SLOTS
        l__p4 = Player(l__i4)
        if IsPlayerInForce(l__p4, l__f4) then
            CameraClearNoiseForPlayer(l__p4)
        endif
        l__i4 = l__i4 + 1
    endloop
    CreateNUnitsAtLoc(1, 'n005', Player(0), GetRectCenter(gg_rct_Rect_021_Copy_3_Copy_Copy), bj_UNIT_FACING)
    IssueTargetOrder( bj_lastCreatedUnit, "attack", gg_unit_n00Y_0159 )
    TriggerSleepAction(10.00)
    l__f5 = bj_FORCE_ALL_PLAYERS
    l__i5 = 0
    loop
        exitwhen l__i5 >= bj_MAX_PLAYER_SLOTS
        l__p5 = Player(l__i5)
        if IsPlayerInForce(l__p5, l__f5) then
            SetCameraFieldForPlayer(l__p5, CAMERA_FIELD_TARGET_DISTANCE, 1700.00, 0)
        endif
        l__i5 = l__i5 + 1
    endloop
    DestroyEffect(udg_Arch_SFX[0])
    DestroyEffect(udg_Arch_SFX[1])
    DestroyEffect(udg_Arch_SFX[2])
    DestroyEffect(udg_Arch_SFX[3])
    DestroyEffect(udg_Arch_SFX[4])
    DestroyEffect(udg_Arch_SFX[5])
    DestroyEffect(udg_Arch_SFX[6])
    DestroyEffect(udg_Arch_SFX[7])
    DestroyEffect(udg_Arch_SFX[8])
    DestroyEffect(udg_Arch_SFX[9])
    DestroyEffect(udg_Arch_SFX[10])
    DestroyEffect(udg_Arch_SFX[11])
    DestroyEffect(udg_Arch_SFX[12])
    DestroyEffect(udg_Arch_SFX[13])
    DestroyEffect(udg_Arch_SFX[14])
    DestroyEffect(udg_Arch_SFX[15])
    RemoveUnit(bj_lastCreatedUnit)
    CinematicModeExBJ(false, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_Heroes[bj_forLoopAIndex] = udg_Heroes_History[bj_forLoopAIndex]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    PauseAllUnitsBJ(false)
endfunction

//===========================================================================
trigger gg_trg_Cinematic = CreateTrigger()

