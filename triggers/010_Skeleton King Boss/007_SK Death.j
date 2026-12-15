//===========================================================================
// Trigger: SK Death
//===========================================================================
function Trig_SK_Death_Actions
    udg_Random_Item_Drop = GetRandomInt(1, 3)
    if udg_Random_Item_Drop == 1 then
        DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_2348")
    else
        DoNothing()
    endif
    if udg_Random_Item_Drop == 2 then
        DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_2349")
    else
        DoNothing()
    endif
    if udg_Random_Item_Drop == 3 then
        DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_2350")
    else
        DoNothing()
    endif
    SetUnitAnimation(gg_unit_n002_0047, "attack slam")
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[0] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[1] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[2] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[3] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[4] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[5] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[6] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[7] = bj_lastCreatedEffect
    TriggerSleepAction(0.50)
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[8] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[9] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[10] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[11] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[12] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[13] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[14] = bj_lastCreatedEffect
    TriggerSleepAction(2.00)
    DisableTrigger(gg_trg_Boss_Music)
    EndThematicMusic()
    PlayThematicMusic("Sound\\Music\\mp3Music\\HeroicVictory.mp3")
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\AncientExplode.mdx")
    udg_SK_Death_Anim[15] = bj_lastCreatedEffect
    ModifyGateBJ(bj_GATEOPERATION_OPEN, gg_dest_DTg7_5859)
    CreateNUnitsAtLoc(1, 'n00H', Player(9), GetRectCenter(gg_rct_Rect_093), bj_UNIT_FACING)
    udg_Cain = bj_lastCreatedUnit
    IssuePointOrderLoc( udg_Cain, "move", GetRectCenter(gg_rct_Region_106) )
    DestroyEffect(udg_SK_Death_Anim[0])
    DestroyEffect(udg_SK_Death_Anim[1])
    DestroyEffect(udg_SK_Death_Anim[2])
    DestroyEffect(udg_SK_Death_Anim[3])
    DestroyEffect(udg_SK_Death_Anim[4])
    DestroyEffect(udg_SK_Death_Anim[5])
    DestroyEffect(udg_SK_Death_Anim[6])
    DestroyEffect(udg_SK_Death_Anim[7])
    DestroyEffect(udg_SK_Death_Anim[8])
    DestroyEffect(udg_SK_Death_Anim[9])
    DestroyEffect(udg_SK_Death_Anim[10])
    DestroyEffect(udg_SK_Death_Anim[11])
    DestroyEffect(udg_SK_Death_Anim[12])
    DestroyEffect(udg_SK_Death_Anim[13])
    DestroyEffect(udg_SK_Death_Anim[14])
    DestroyEffect(udg_SK_Death_Anim[15])
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_1157")
    TriggerSleepAction(4.00)
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_1158")
    SetUnitAnimation(udg_Cain, "spell attack")
    TriggerSleepAction(2.00)
    SetUnitAnimation(udg_Cain, "stand")
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_143), "Abilities\\Spells\\Human\\MassTeleport\\MassTeleportTo.mdl")
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_220), "Abilities\\Spells\\Human\\MassTeleport\\MassTeleportTo.mdl")
    DisableTrigger(GetTriggeringTrigger())
    EnableTrigger(gg_trg_SK_Port_01)
    PlaySoundBJ(gg_snd_gates)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        SetUnitColor(udg_Heroes[bj_forLoopAIndex], GetPlayerColor(GetOwningPlayer(udg_Heroes[bj_forLoopAIndex])))
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

//===========================================================================
trigger gg_trg_SK_Death = CreateTrigger()

function InitTrig_SK_Death
    TriggerRegisterUnitEvent(gg_trg_SK_Death, gg_unit_n002_0047, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_SK_Death, function Trig_SK_Death_Actions)
endfunction
