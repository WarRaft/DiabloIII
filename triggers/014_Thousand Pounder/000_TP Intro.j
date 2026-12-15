//===========================================================================
// Trigger: TP Intro
//===========================================================================
function Trig_TP_Intro_Actions
    force l__f1
    integer l__i1
    player l__p1
    force l__f2
    integer l__i2
    player l__p2
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if udg_Inventory_Player_Is_Viewing[bj_forLoopAIndex] then
            ForceUICancelBJ(ConvertedPlayer(bj_forLoopAIndex))
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    TriggerSleepAction(0.40)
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
    CinematicModeExBJ(true, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    l__f1 = bj_FORCE_ALL_PLAYERS
    l__i1 = 0
    loop
        exitwhen l__i1 >= bj_MAX_PLAYER_SLOTS
        l__p1 = Player(l__i1)
        if IsPlayerInForce(l__p1, l__f1) then
            CameraSetupApplyForPlayer(true, gg_cam_Camera_020, l__p1, 4.00)
            CameraSetEQNoiseForPlayer(l__p1, 4.00)
        endif
        l__i1 = l__i1 + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_149), "war3mapImported\\EerieFog.mdx")
        udg_SK_Death_Anim[bj_forLoopAIndex] = bj_lastCreatedEffect
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_SK_Death_Anim[bj_forLoopAIndex] = bj_lastCreatedEffect
    PolledWait(1.00)
    SetUnitAnimation(gg_unit_uaco_0183, "Stand Work Gold")
    SetUnitAnimation(gg_unit_uaco_0182, "Stand Work Gold")
    SetUnitAnimation(gg_unit_uaco_0215, "Stand Work Gold")
    SetUnitAnimation(gg_unit_uaco_0216, "Stand Work Gold")
    SetUnitAnimation(gg_unit_uaco_0217, "Stand Work Gold")
    PolledWait(2.00)
    SetUnitAnimation(gg_unit_uaco_0183, "Stand Work Gold")
    SetUnitAnimation(gg_unit_uaco_0182, "Stand Work Gold")
    SetUnitAnimation(gg_unit_uaco_0215, "Stand Work Gold")
    SetUnitAnimation(gg_unit_uaco_0216, "Stand Work Gold")
    SetUnitAnimation(gg_unit_uaco_0217, "Stand Work Gold")
    KillUnit(gg_unit_nvlw_0049)
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_nvlw_0049, "war3mapImported\\BloodEX-NoSplat.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    KillUnit(gg_unit_nvlw_0088)
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_nvlw_0088, "war3mapImported\\BloodEX-NoSplat.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    KillUnit(gg_unit_nvlw_0052)
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_nvlw_0052, "war3mapImported\\BloodEX-NoSplat.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    PolledWait(3.00)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        DestroyEffect(udg_SK_Death_Anim[bj_forLoopAIndex])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    SetUnitAnimation(gg_unit_uaco_0183, "Stand Work Gold")
    SetUnitAnimation(gg_unit_uaco_0182, "Stand Work Gold")
    SetUnitAnimation(gg_unit_uaco_0215, "Stand Work Gold")
    SetUnitAnimation(gg_unit_uaco_0216, "Stand Work Gold")
    SetUnitAnimation(gg_unit_uaco_0217, "Stand Work Gold")
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 8.00, "TRIGSTR_6455")
    SetUnitPositionLoc(gg_unit_n004_0142, GetRectCenter(gg_rct_Rect_149))
    AddSpecialEffectTargetUnitBJ("chest", gg_unit_n004_0142, "war3mapImported\\BigBloodEX-NoSplat-NoGutz-2.mdx")
    DestroyEffect(bj_lastCreatedEffect)
    AddSpecialEffectTargetUnitBJ("chest", gg_unit_n004_0142, "war3mapImported\\BloodEX-Special-2.mdx")
    DestroyEffect(bj_lastCreatedEffect)
    TriggerSleepAction(0.10)
    KillUnit(gg_unit_uaco_0183)
    KillUnit(gg_unit_uaco_0182)
    KillUnit(gg_unit_uaco_0215)
    KillUnit(gg_unit_uaco_0216)
    KillUnit(gg_unit_uaco_0217)
    TriggerSleepAction(0.50)
    CinematicModeExBJ(false, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    l__f2 = bj_FORCE_ALL_PLAYERS
    l__i2 = 0
    loop
        exitwhen l__i2 >= bj_MAX_PLAYER_SLOTS
        l__p2 = Player(l__i2)
        if IsPlayerInForce(l__p2, l__f2) then
            CameraClearNoiseForPlayer(l__p2)
        endif
        l__i2 = l__i2 + 1
    endloop
    ModifyGateBJ(bj_GATEOPERATION_CLOSE, gg_dest_LTg3_0659)
    SetDestructableInvulnerable(gg_dest_LTg3_0659, true)
    TriggerExecute(gg_trg_Boss_Music)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_Heroes[bj_forLoopAIndex] = udg_Heroes_History[bj_forLoopAIndex]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    SetUnitPositionLoc(udg_Heroes[1], GetRectCenter(gg_rct_Rect_074))
    SetUnitPositionLoc(udg_Heroes[2], GetRectCenter(gg_rct_Rect_076))
    SetUnitPositionLoc(udg_Heroes[3], GetRectCenter(gg_rct_Rect_075))
    SetUnitPositionLoc(udg_Heroes[4], GetRectCenter(gg_rct_Rect_079))
    SetUnitPositionLoc(udg_Heroes[5], GetRectCenter(gg_rct_Rect_077))
    SetUnitPositionLoc(udg_Heroes[6], GetRectCenter(gg_rct_Rect_078))
    DisableTrigger(GetTriggeringTrigger())
endfunction

//===========================================================================
trigger gg_trg_TP_Intro = CreateTrigger()

function InitTrig_TP_Intro
    TriggerRegisterDeathEvent(gg_trg_TP_Intro, gg_dest_LTg3_0659)
    TriggerAddAction(gg_trg_TP_Intro, function Trig_TP_Intro_Actions)
endfunction
