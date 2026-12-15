//===========================================================================
// Trigger: Skeleton King Intro
//===========================================================================
function Trig_Skeleton_King_Intro_Actions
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
    PauseUnit(gg_unit_n00L_0171, false)
    SetUnitInvulnerable(gg_unit_n00L_0171, false)
    ModifyGateBJ(bj_GATEOPERATION_OPEN, gg_dest_Dofw_11443)
    CinematicModeExBJ(true, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    StopMusic(true)
    PlaySoundBJ(gg_snd_speech)
    PauseAllUnitsBJ(true)
    PauseUnit(gg_unit_n00L_0171, false)
    SetUnitOwner(gg_unit_n002_0047, Player(0), false)
    l__f1 = bj_FORCE_ALL_PLAYERS
    l__i1 = 0
    loop
        exitwhen l__i1 >= bj_MAX_PLAYER_SLOTS
        l__p1 = Player(l__i1)
        if IsPlayerInForce(l__p1, l__f1) then
            PanCameraToTimedLocForPlayer(l__p1, GetRectCenter(gg_rct_Rect_102), 4.00)
        endif
        l__i1 = l__i1 + 1
    endloop
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 8.00, "TRIGSTR_1025")
    PolledWait(8.00)
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 8.00, "TRIGSTR_1026")
    l__f2 = bj_FORCE_ALL_PLAYERS
    l__i2 = 0
    loop
        exitwhen l__i2 >= bj_MAX_PLAYER_SLOTS
        l__p2 = Player(l__i2)
        if IsPlayerInForce(l__p2, l__f2) then
            PanCameraToTimedLocForPlayer(l__p2, GetRectCenter(gg_rct_Rect_143), 2.00)
        endif
        l__i2 = l__i2 + 1
    endloop
    IssueTargetOrder( gg_unit_n00L_0171, "possession", gg_unit_n002_0047 )
    PolledWait(2)
    SetUnitAnimation(gg_unit_n002_0047, "spell")
    PolledWait(4.00)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_Heroes[bj_forLoopAIndex] = udg_Heroes_History[bj_forLoopAIndex]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    SetUnitPositionLoc(udg_Heroes[1], GetRectCenter(gg_rct_Rect_021_Copy))
    SetUnitPositionLoc(udg_Heroes[2], GetRectCenter(gg_rct_Rect_021))
    SetUnitPositionLoc(udg_Heroes[3], GetRectCenter(gg_rct_Rect_021_Copy_2))
    SetUnitPositionLoc(udg_Heroes[4], GetRectCenter(gg_rct_Rect_021_Copy_3_Copy_2))
    SetUnitPositionLoc(udg_Heroes[5], GetRectCenter(gg_rct_Rect_021_Copy_3_Copy))
    SetUnitPositionLoc(udg_Heroes[6], GetRectCenter(gg_rct_Rect_021_Copy_3))
    PauseAllUnitsBJ(false)
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n002_0047, "Abilities\\Spells\\NightElf\\BattleRoar\\RoarCaster.mdl")
    SetUnitColor(gg_unit_n002_0047, GetPlayerColor(Player(9)))
    CinematicModeExBJ(false, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    TriggerExecute(gg_trg_Boss_Music)
    DestructableRestoreLife(gg_dest_DTg7_5859, GetDestructableMaxLife(bj_lastCreatedDestructable), true)
    SetDestructableInvulnerable(gg_dest_DTg7_5859, true)
    RemoveUnit(gg_unit_n00H_0095)
    RemoveUnit(gg_unit_n00I_0096)
    RemoveUnit(gg_unit_n00I_0097)
    DisableTrigger(GetTriggeringTrigger())
endfunction

//===========================================================================
trigger gg_trg_Skeleton_King_Intro = CreateTrigger()

function InitTrig_Skeleton_King_Intro
    TriggerRegisterDeathEvent(gg_trg_Skeleton_King_Intro, gg_dest_DTg7_5859)
    TriggerAddAction(gg_trg_Skeleton_King_Intro, function Trig_Skeleton_King_Intro_Actions)
endfunction
