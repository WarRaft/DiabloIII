//===========================================================================
// Trigger: Chest Trap
//===========================================================================
function Trig_Chest_Trap_Actions
    force l__f1
    integer l__i1
    player l__p1
    DisableTrigger(GetTriggeringTrigger())
    DisableTrigger(gg_trg_Ghouls)
    ModifyGateBJ(bj_GATEOPERATION_CLOSE, gg_dest_Dofw_11443)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        SetUnitPositionLoc(udg_Heroes[bj_forLoopAIndex], GetRectCenter(gg_rct_Region_084))
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    l__f1 = bj_FORCE_ALL_PLAYERS
    l__i1 = 0
    loop
        exitwhen l__i1 >= bj_MAX_PLAYER_SLOTS
        l__p1 = Player(l__i1)
        if IsPlayerInForce(l__p1, l__f1) then
            PanCameraToTimedLocForPlayer(l__p1, GetRectCenter(gg_rct_Region_084), 0)
        endif
        l__i1 = l__i1 + 1
    endloop
    TriggerSleepAction(1.00)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[0] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[1] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[2] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[3] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[4] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[5] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[6] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[7] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[8] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[9] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy_2_Copy), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[10] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy_2_Copy), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[11] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy_2_Copy), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[12] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy_2_Copy), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[13] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy_2_Copy), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[14] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy_2), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[15] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy_2), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[16] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy_2), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[17] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy_2), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[18] = bj_lastCreatedEffect
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy_2), "war3mapImported\\EerieFog.mdx")
    udg_SK_Death_Anim[19] = bj_lastCreatedEffect
    TriggerSleepAction(4.00)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088), "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCasterOverhead.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    CreateNUnitsAtLoc(1, 'n00E', Player(11), GetRectCenter(gg_rct_Region_088), bj_UNIT_FACING)
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Region_084) )
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy), "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCasterOverhead.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    CreateNUnitsAtLoc(1, 'n00E', Player(11), GetRectCenter(gg_rct_Region_088_Copy), bj_UNIT_FACING)
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Region_084) )
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy_2), "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCasterOverhead.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    CreateNUnitsAtLoc(1, 'n00E', Player(11), GetRectCenter(gg_rct_Region_088_Copy_2_Copy), bj_UNIT_FACING)
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Region_084) )
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy_2_Copy), "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCasterOverhead.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    CreateNUnitsAtLoc(1, 'n00E', Player(11), GetRectCenter(gg_rct_Region_088_Copy_2), bj_UNIT_FACING)
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Region_084) )
    TriggerSleepAction(24.00)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088), "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCasterOverhead.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    CreateNUnitsAtLoc(1, 'n00E', Player(11), GetRectCenter(gg_rct_Region_088), bj_UNIT_FACING)
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Region_084) )
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy), "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCasterOverhead.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    CreateNUnitsAtLoc(1, 'n00E', Player(11), GetRectCenter(gg_rct_Region_088_Copy), bj_UNIT_FACING)
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Region_084) )
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy_2), "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCasterOverhead.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    CreateNUnitsAtLoc(1, 'n00E', Player(11), GetRectCenter(gg_rct_Region_088_Copy_2_Copy), bj_UNIT_FACING)
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Region_084) )
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_088_Copy_2_Copy), "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCasterOverhead.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    CreateNUnitsAtLoc(1, 'n00E', Player(11), GetRectCenter(gg_rct_Region_088_Copy_2), bj_UNIT_FACING)
    IssuePointOrderLoc( bj_lastCreatedUnit, "attack", GetRectCenter(gg_rct_Region_084) )
    TriggerSleepAction(24.00)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_084), "war3mapImported\\AncientExplode.mdx")
    CreateItemLoc('I00L', GetRectCenter(gg_rct_Region_084))
    CreateItemLoc('I019', GetRectCenter(gg_rct_Region_084))
    ModifyGateBJ(bj_GATEOPERATION_OPEN, gg_dest_Dofw_11443)
    CreateNUnitsAtLoc(1, 'nfov', Player(11), GetRectCenter(gg_rct_Rect_124_Copy_2), 90.00)
    SetUnitColor(bj_lastCreatedUnit, GetPlayerColor(Player(PLAYER_NEUTRAL_AGGRESSIVE)))
    CreateNUnitsAtLoc(1, 'nfov', Player(11), GetRectCenter(gg_rct_Rect_124), 90.00)
    SetUnitColor(bj_lastCreatedUnit, GetPlayerColor(Player(PLAYER_NEUTRAL_AGGRESSIVE)))
    CreateNUnitsAtLoc(1, 'nfov', Player(11), GetRectCenter(gg_rct_Rect_124_Copy), 90.00)
    SetUnitColor(bj_lastCreatedUnit, GetPlayerColor(Player(PLAYER_NEUTRAL_AGGRESSIVE)))
    CreateNUnitsAtLoc(1, 'u000', Player(11), GetRectCenter(gg_rct_Rect_124_Copy_3), 90.00)
    CreateNUnitsAtLoc(1, 'u000', Player(11), GetRectCenter(gg_rct_Rect_128_Copy_5), 90.00)
    CreateNUnitsAtLoc(1, 'u000', Player(11), GetRectCenter(gg_rct_Rect_128), 90.00)
    CreateNUnitsAtLoc(1, 'n000', Player(11), GetRectCenter(gg_rct_Rect_128_Copy_3), 90.00)
    CreateNUnitsAtLoc(1, 'n000', Player(11), GetRectCenter(gg_rct_Rect_128_Copy), 90.00)
    CreateNUnitsAtLoc(1, 'n000', Player(11), GetRectCenter(gg_rct_Rect_128_Copy_2), 90.00)
    CreateNUnitsAtLoc(1, 'n000', Player(11), GetRectCenter(gg_rct_Rect_128_Copy_4), 90.00)
    CreateNUnitsAtLoc(1, 'n00A', Player(11), GetRectCenter(gg_rct_Rect_128_Copy_7), 90.00)
    CreateNUnitsAtLoc(1, 'n005', Player(11), GetRectCenter(gg_rct_Rect_128_Copy_6), 90.00)
    CreateNUnitsAtLoc(4, 'u007', Player(11), GetRectCenter(gg_rct_Rect_006), 90.00)
    CreateNUnitsAtLoc(3, 'n00N', Player(11), GetRectCenter(gg_rct_Rect_160), 90.00)
    TriggerSleepAction(6.00)
    DisableTrigger(gg_trg_Door_Message)
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_1396")
    ModifyGateBJ(bj_GATEOPERATION_OPEN, gg_dest_ATg1_5126)
    bj_forLoopAIndex = 0
    bj_forLoopAIndexEnd = 26
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        DestroyEffect(udg_SK_Death_Anim[bj_forLoopAIndex])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

//===========================================================================
trigger gg_trg_Chest_Trap = CreateTrigger()

function InitTrig_Chest_Trap
    TriggerRegisterUnitEvent(gg_trg_Chest_Trap, gg_unit_n006_0093, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_Chest_Trap, function Trig_Chest_Trap_Actions)
endfunction
