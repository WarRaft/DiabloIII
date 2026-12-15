//===========================================================================
// Trigger: Boss Dies
//===========================================================================
function Trig_Boss_Dies_Actions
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
        SetUnitColor(udg_Heroes[bj_forLoopAIndex], GetPlayerColor(GetOwningPlayer(udg_Heroes[bj_forLoopAIndex])))
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    DisableTrigger(gg_trg_Rain_of_Fire)
    l__f1 = bj_FORCE_ALL_PLAYERS
    l__i1 = 0
    loop
        exitwhen l__i1 >= bj_MAX_PLAYER_SLOTS
        l__p1 = Player(l__i1)
        if IsPlayerInForce(l__p1, l__f1) then
            CameraSetEQNoiseForPlayer(l__p1, 10.00)
        endif
        l__i1 = l__i1 + 1
    endloop
    PolledWait(3.00)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_070), "Abilities\\Spells\\Other\\Doom\\DoomDeath.mdl")
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_071), "Abilities\\Spells\\Other\\Doom\\DoomDeath.mdl")
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_072), "Abilities\\Spells\\Other\\Doom\\DoomDeath.mdl")
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_069), "Abilities\\Spells\\Other\\Doom\\DoomDeath.mdl")
    TriggerSleepAction(0.50)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_070), "Abilities\\Spells\\Orc\\Voodoo\\VoodooAura.mdl")
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_071), "Abilities\\Spells\\Orc\\Voodoo\\VoodooAura.mdl")
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_072), "Abilities\\Spells\\Orc\\Voodoo\\VoodooAura.mdl")
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_069), "Abilities\\Spells\\Orc\\Voodoo\\VoodooAura.mdl")
    TriggerSleepAction(2.00)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_070), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_071), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_072), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_069), bj_UNIT_FACING)
    TriggerSleepAction(2.00)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_070), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_071), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_072), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_069), bj_UNIT_FACING)
    TriggerSleepAction(2.00)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_070), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_071), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_072), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_069), bj_UNIT_FACING)
    TriggerSleepAction(2.00)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_070), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_071), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_072), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_069), bj_UNIT_FACING)
    TriggerSleepAction(2.00)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_070), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_071), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_072), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_069), bj_UNIT_FACING)
    TriggerSleepAction(2.00)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_070), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_071), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_072), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_069), bj_UNIT_FACING)
    TriggerSleepAction(2.00)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_070), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_071), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_072), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_069), bj_UNIT_FACING)
    l__f2 = bj_FORCE_ALL_PLAYERS
    l__i2 = 0
    loop
        exitwhen l__i2 >= bj_MAX_PLAYER_SLOTS
        l__p2 = Player(l__i2)
        if IsPlayerInForce(l__p2, l__f2) then
            CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 4.00, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0, 0, 0, 0)
        endif
        l__i2 = l__i2 + 1
    endloop
    TriggerSleepAction(2.00)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_070), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_071), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_072), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_069), bj_UNIT_FACING)
    TriggerSleepAction(2.00)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_070), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_071), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_072), bj_UNIT_FACING)
    CreateNUnitsAtLoc(3, 'u007', Player(10), GetRectCenter(gg_rct_Rect_069), bj_UNIT_FACING)
    PauseAllUnitsBJ(true)
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 99999.00, "TRIGSTR_281")
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        ReviveHeroLoc(udg_Heroes[bj_forLoopAIndex], GetRectCenter(bj_mapInitialPlayableArea), false)
        SetUnitLifePercentBJ(udg_Heroes[bj_forLoopAIndex], 100)
        SetUnitManaPercentBJ(udg_Heroes[bj_forLoopAIndex], 100)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    TriggerSleepAction(10.00)
    StopMusic(true)
    TriggerSleepAction(120.00)
    CustomVictoryBJ(Player(0), true, true)
    CustomVictoryBJ(Player(1), true, true)
    CustomVictoryBJ(Player(2), true, true)
    CustomVictoryBJ(Player(3), true, true)
    CustomVictoryBJ(Player(4), true, true)
    CustomVictoryBJ(Player(5), true, true)
endfunction

//===========================================================================
trigger gg_trg_Boss_Dies = CreateTrigger()

function InitTrig_Boss_Dies
    TriggerRegisterUnitEvent(gg_trg_Boss_Dies, gg_unit_n007_0225, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_Boss_Dies, function Trig_Boss_Dies_Actions)
endfunction
