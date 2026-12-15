//===========================================================================
// Trigger: TP Death
//===========================================================================
function Trig_TP_Death_Actions
    force l__f1
    integer l__i1
    player l__p1
    UnitRemoveAbility(GetTriggerUnit(), 'A04D')
    ModifyGateBJ(bj_GATEOPERATION_OPEN, gg_dest_ITtg_1395)
    PlaySoundBJ(gg_snd_gates)
    ModifyGateBJ(bj_GATEOPERATION_OPEN, gg_dest_LTg3_0659)
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 8.00, "TRIGSTR_2468")
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n004_0142, "war3mapImported\\BloodEX-Special-2.mdx")
    DestroyEffect(bj_lastCreatedEffect)
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\BloodEX-Special-2.mdx")
    DestroyEffect(bj_lastCreatedEffect)
    EnableTrigger(gg_trg_Dungeon_Exit)
    DisableTrigger(gg_trg_Decaying_Room)
    DisableTrigger(gg_trg_Boss_Music)
    TriggerSleepAction(1.00)
    EndThematicMusic()
    PlayThematicMusic("Sound\\Music\\mp3Music\\HeroicVictory.mp3")
    l__f1 = bj_FORCE_ALL_PLAYERS
    l__i1 = 0
    loop
        exitwhen l__i1 >= bj_MAX_PLAYER_SLOTS
        l__p1 = Player(l__i1)
        if IsPlayerInForce(l__p1, l__f1) then
            CameraClearNoiseForPlayer(l__p1)
        endif
        l__i1 = l__i1 + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        SetUnitColor(udg_Heroes[bj_forLoopAIndex], GetPlayerColor(GetOwningPlayer(udg_Heroes[bj_forLoopAIndex])))
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

//===========================================================================
trigger gg_trg_TP_Death = CreateTrigger()

function InitTrig_TP_Death
    TriggerRegisterUnitEvent(gg_trg_TP_Death, gg_unit_n004_0142, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_TP_Death, function Trig_TP_Death_Actions)
endfunction
