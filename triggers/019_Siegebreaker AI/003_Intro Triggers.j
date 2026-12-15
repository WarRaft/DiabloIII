//===========================================================================
// Trigger: Intro Triggers
//===========================================================================
function Trig_Intro_Triggers_Conditions returns boolean
    return not ( not ( udg_Tree_Deaths == 4 ) )
endfunction

function Trig_Intro_Triggers_Actions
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
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if udg_Inventory_Player_Is_Viewing[bj_forLoopAIndex] then
            ForceUICancelBJ(ConvertedPlayer(bj_forLoopAIndex))
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    TriggerSleepAction(1.00)
    RemoveDestructable(gg_dest_YTfb_6824)
    RemoveDestructable(gg_dest_YTfb_6837)
    RemoveDestructable(gg_dest_YTfb_6853)
    DisableTrigger(gg_trg_Trees_Die)
    DisableTrigger(GetTriggeringTrigger())
    udg_Tree_Deaths = udg_Tree_Deaths + 1
    SetUnitInvulnerable(gg_unit_n007_0225, false)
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
    PauseAllUnitsBJ(true)
    PauseUnit(gg_unit_n007_0225, false)
    l__f1 = bj_FORCE_ALL_PLAYERS
    l__i1 = 0
    loop
        exitwhen l__i1 >= bj_MAX_PLAYER_SLOTS
        l__p1 = Player(l__i1)
        if IsPlayerInForce(l__p1, l__f1) then
            PanCameraToTimedLocForPlayer(l__p1, GetRectCenter(gg_rct_Rect_057), 4.00)
        endif
        l__i1 = l__i1 + 1
    endloop
    PolledWait(4.00)
    l__f2 = bj_FORCE_ALL_PLAYERS
    l__i2 = 0
    loop
        exitwhen l__i2 >= bj_MAX_PLAYER_SLOTS
        l__p2 = Player(l__i2)
        if IsPlayerInForce(l__p2, l__f2) then
            CameraSetEQNoiseForPlayer(l__p2, 6.00)
        endif
        l__i2 = l__i2 + 1
    endloop
    PolledWait(1.50)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_059), "war3mapImported\\ExplosionBIG.mdx")
    KillDestructable(gg_dest_ZTsg_2322)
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
    IssuePointOrderLoc( gg_unit_n007_0225, "move", GetRectCenter(gg_rct_Rect_057_Copy) )
    SetUnitMoveSpeed(gg_unit_n007_0225, 512.00)
    SetUnitAnimation(gg_unit_n007_0225, "walk fast")
    l__f4 = bj_FORCE_ALL_PLAYERS
    l__i4 = 0
    loop
        exitwhen l__i4 >= bj_MAX_PLAYER_SLOTS
        l__p4 = Player(l__i4)
        if IsPlayerInForce(l__p4, l__f4) then
            PanCameraToTimedLocForPlayer(l__p4, GetRectCenter(gg_rct_Rect_057_Copy), 3.00)
        endif
        l__i4 = l__i4 + 1
    endloop
    PolledWait(3.00)
    SetUnitMoveSpeed(gg_unit_n007_0225, GetUnitDefaultMoveSpeed(gg_unit_n007_0225))
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n007_0225, "Abilities\\Spells\\NightElf\\BattleRoar\\RoarCaster.mdl")
    SetUnitAnimation(gg_unit_n007_0225, "spell")
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_242")
    PolledWait(1.50)
    IssueImmediateOrder( gg_unit_n007_0225, "stop" )
    ModifyGateBJ(bj_GATEOPERATION_CLOSE, gg_dest_Dofw_1188)
    SetUnitPositionLoc(udg_Heroes_History[1], GetRectCenter(gg_rct_Rect_061))
    SetUnitPositionLoc(udg_Heroes_History[2], GetRectCenter(gg_rct_Rect_061_Copy_2))
    SetUnitPositionLoc(udg_Heroes_History[3], GetRectCenter(gg_rct_Rect_061_Copy))
    SetUnitPositionLoc(udg_Heroes_History[4], GetRectCenter(gg_rct_Rect_061_Copy_3))
    SetUnitPositionLoc(udg_Heroes_History[5], GetRectCenter(gg_rct_Rect_061_Copy_4))
    SetUnitPositionLoc(udg_Heroes_History[6], GetRectCenter(gg_rct_Rect_061_Copy_5))
    SetDestructableInvulnerable(gg_dest_Dofw_1188, true)
    PauseAllUnitsBJ(false)
    CinematicModeExBJ(false, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    TriggerExecute(gg_trg_Boss_Music)
    SetUnitOwner(gg_unit_n007_0225, Player(10), false)
    IssuePointOrderLoc( gg_unit_n007_0225, "attack", GetRectCenter(gg_rct_Rect_172) )
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_Heroes[bj_forLoopAIndex] = udg_Heroes_History[bj_forLoopAIndex]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

//===========================================================================
trigger gg_trg_Intro_Triggers = CreateTrigger()

function InitTrig_Intro_Triggers
    DisableTrigger(gg_trg_Intro_Triggers)
    TriggerRegisterTimerEvent(gg_trg_Intro_Triggers, 2, true)
    TriggerAddCondition(gg_trg_Intro_Triggers, Condition(function Trig_Intro_Triggers_Conditions))
    TriggerAddAction(gg_trg_Intro_Triggers, function Trig_Intro_Triggers_Actions)
endfunction
