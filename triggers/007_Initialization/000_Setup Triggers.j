//===========================================================================
// Trigger: Setup Triggers
//===========================================================================
function Trig_Setup_Triggers_Actions
    force l__f1
    integer l__i1
    player l__p1
    force l__f2
    integer l__i2
    player l__p2
    group l__g3
    unit l__u3
    force l__f4
    integer l__i4
    player l__p4
    SetReservedLocalHeroButtons(1)
    CinematicFilterGenericBJ(0.60, BLEND_MODE_MODULATE_2X, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0.00, 0.00, 0.00, 0.00, 80.00, 70.00, 40.00, 90.00)
    SetSkyModel("Environment\\Sky\\FelwoodSky\\FelwoodSky.mdl")
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_PlayerNames[bj_forLoopAIndex] = GetPlayerName(ConvertedPlayer(bj_forLoopAIndex))
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    PauseUnit(gg_unit_Otch_0033, true)
    PauseUnit(gg_unit_n00L_0171, true)
    SetUnitInvulnerable(gg_unit_n00L_0171, true)
    PauseUnit(gg_unit_Hamg_0043, true)
    PauseUnit(gg_unit_Ulic_0044, true)
    PauseUnit(gg_unit_n00I_0097, true)
    PauseUnit(gg_unit_n00I_0096, true)
    PauseUnit(gg_unit_n00H_0095, true)
    l__f1 = bj_FORCE_ALL_PLAYERS
    l__i1 = 0
    loop
        exitwhen l__i1 >= bj_MAX_PLAYER_SLOTS
        l__p1 = Player(l__i1)
        if IsPlayerInForce(l__p1, l__f1) then
            CameraSetupApplyForPlayer(true, gg_cam_Camera_017_Copy, l__p1, 8.00)
        endif
        l__i1 = l__i1 + 1
    endloop
    CinematicModeExBJ(true, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 5.00, "TRIGSTR_6171")
    // Set Quests
    CreateQuestBJ(bj_QUESTTYPE_REQ_DISCOVERED, "TRIGSTR_6172", "TRIGSTR_6173", "ReplaceableTextures\\CommandButtons\\BTN_CR_Souldshot.blp")
    CreateQuestBJ(bj_QUESTTYPE_REQ_DISCOVERED, "TRIGSTR_6174", "TRIGSTR_6175", "ReplaceableTextures\\CommandButtons\\BTN_CR_ROTHE_Mana_Pendant.blp")
    CreateQuestBJ(bj_QUESTTYPE_REQ_DISCOVERED, "TRIGSTR_6176", "TRIGSTR_6177", "ReplaceableTextures\\CommandButtons\\BTN_Whirlwind.BLP")
    CreateQuestBJ(bj_QUESTTYPE_REQ_DISCOVERED, "TRIGSTR_6178", "TRIGSTR_6179", "ReplaceableTextures\\CommandButtons\\BTNEngravedSword.blp")
    CreateQuestBJ(bj_QUESTTYPE_REQ_DISCOVERED, "TRIGSTR_6180", "TRIGSTR_6181", "ReplaceableTextures\\CommandButtons\\BTNCeremonialLocketOrc.BLP")
    CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, "TRIGSTR_6182", "TRIGSTR_6183", "ReplaceableTextures\\CommandButtons\\BTN_Barbarian.blp")
    CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, "TRIGSTR_6184", "TRIGSTR_6185", "ReplaceableTextures\\CommandButtons\\BTN_WitchDoctor.blp")
    CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, "TRIGSTR_6186", "TRIGSTR_6187", "ReplaceableTextures\\CommandButtons\\BTN_Wizard.blp")
    CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, "TRIGSTR_6686", "TRIGSTR_6687", "ReplaceableTextures\\CommandButtons\\BTN_Monk.blp")
    ModifyGateBJ(bj_GATEOPERATION_OPEN, gg_dest_Dofw_1188)
    ModifyGateBJ(bj_GATEOPERATION_OPEN, gg_dest_Dofw_11443)
    ModifyGateBJ(bj_GATEOPERATION_OPEN, gg_dest_ITg3_1079)
    ModifyGateBJ(bj_GATEOPERATION_OPEN, gg_dest_LTg1_1008)
    SetDestructableInvulnerable(gg_dest_YTce_5112, true)
    SetDestructableInvulnerable(gg_dest_ZTsg_2322, true)
    SetDestructableInvulnerable(gg_dest_DTg1_3773, true)
    SetDestructableInvulnerable(gg_dest_ATg1_1708, true)
    SetDestructableInvulnerable(gg_dest_ITtg_1395, true)
    SetDestructableInvulnerable(gg_dest_ATg1_5126, true)
    SetUnitAnimation(gg_unit_n002_0047, "death")
    UseTimeOfDayBJ(false)
    SetFloatGameState(GAME_STATE_TIME_OF_DAY, 24.00)
    TriggerSleepAction(8.00)
    CinematicModeExBJ(false, bj_FORCE_ALL_PLAYERS, bj_CINEMODE_INTERFACEFADE)
    EnableTrigger(gg_trg_Selection_Camera)
    MultiboardDisplay(bj_lastCreatedMultiboard, false)
    PlayThematicMusic("Sound\\Music\\mp3Music\\BloodElfTheme.mp3")
    // Set Inventory Dummy Variables
    udg_Inventory_Dummy[0] = gg_unit_h003_0389
    udg_Inventory_Dummy[1] = gg_unit_h003_0417
    udg_Inventory_Dummy[2] = gg_unit_h003_0488
    udg_Inventory_Dummy[3] = gg_unit_h003_0524
    udg_Inventory_Dummy[4] = gg_unit_h003_0560
    udg_Inventory_Dummy[5] = gg_unit_h003_0596
    SetPlayerAllianceStateBJ(Player(11), Player(10), bj_ALLIANCE_ALLIED_VISION)
    SetPlayerAllianceStateBJ(Player(10), Player(11), bj_ALLIANCE_ALLIED_VISION)
    l__f2 = bj_FORCE_ALL_PLAYERS
    l__i2 = 0
    loop
        exitwhen l__i2 >= bj_MAX_PLAYER_SLOTS
        l__p2 = Player(l__i2)
        if IsPlayerInForce(l__p2, l__f2) then
            SetPlayerAllianceStateBJ(l__p2, Player(9), bj_ALLIANCE_ALLIED)
            SetPlayerAllianceStateBJ(Player(9), l__p2, bj_ALLIANCE_ALLIED)
        endif
        l__i2 = l__i2 + 1
    endloop
    SetPlayerAllianceStateBJ(Player(10), Player(9), bj_ALLIANCE_UNALLIED)
    SetPlayerAllianceStateBJ(Player(11), Player(9), bj_ALLIANCE_UNALLIED)
    SetPlayerAllianceStateBJ(Player(9), Player(11), bj_ALLIANCE_UNALLIED)
    SetPlayerAllianceStateBJ(Player(9), Player(10), bj_ALLIANCE_UNALLIED)
    l__g3 = GetUnitsOfTypeIdAll('n000')
    loop
        l__u3 = FirstOfGroup(l__g3)
        exitwhen l__u3 == null
        GroupRemoveUnit(l__g3, l__u3)
        udg_Zombie_Size = GetRandomInt(1, 3)
        if udg_Zombie_Size == 1 then
            SetUnitScalePercent(l__u3, 80.00, 80.00, 80.00)
        endif
    endloop
    DestroyGroup(l__g3)
    SetUnitInvulnerable(gg_unit_n007_0225, true)
    SetUnitInvulnerable(gg_unit_n00G_0079, true)
    SetUnitInvulnerable(gg_unit_n00G_0077, true)
    SetUnitInvulnerable(gg_unit_n00G_0078, true)
    SetUnitInvulnerable(gg_unit_n00G_0002, true)
    udg_Trees[0] = gg_unit_n00G_0077
    udg_Trees[1] = gg_unit_n00G_0078
    udg_Trees[2] = gg_unit_n00G_0002
    udg_Trees[3] = gg_unit_n00G_0079
    SetUnitAnimation(gg_unit_n00G_0002, "death")
    SetUnitAnimation(gg_unit_n00G_0079, "death")
    SetUnitAnimation(gg_unit_n00G_0077, "death")
    SetUnitAnimation(gg_unit_n00G_0078, "death")
    l__f4 = bj_FORCE_ALL_PLAYERS
    l__i4 = 0
    loop
        exitwhen l__i4 >= bj_MAX_PLAYER_SLOTS
        l__p4 = Player(l__i4)
        if IsPlayerInForce(l__p4, l__f4) then
            CreateFogModifierRectBJ(true, l__p4, FOG_OF_WAR_VISIBLE, gg_rct_Region_163)
            CreateFogModifierRectBJ(true, l__p4, FOG_OF_WAR_VISIBLE, gg_rct_Region_164)
            CreateFogModifierRectBJ(true, l__p4, FOG_OF_WAR_VISIBLE, gg_rct_Rect_196)
            CreateFogModifierRectBJ(true, l__p4, FOG_OF_WAR_VISIBLE, bj_mapInitialPlayableArea)
        endif
        l__i4 = l__i4 + 1
    endloop
    TriggerSleepAction(1.00)
    udg_blood_sfx[0] = "war3mapImported\\BloodEX-Special-2.mdl"
    udg_blood_sfx[1] = "war3mapImported\\BloodEX-NoSplat.mdl"
    udg_blood_sfx[2] = "war3mapImported\\BloodEX.mdl"
    udg_blood_sfx[3] = "war3mapImported\\SmallBloodEX-NoSplat.mdl"
    udg_blood_sfx[4] = "war3mapImported\\SmallBloodEX.mdl"
endfunction

//===========================================================================
trigger gg_trg_Setup_Triggers = CreateTrigger()

