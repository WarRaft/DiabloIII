//===========================================================================
// Trigger: Quake01
//===========================================================================
function Trig_Quake01_Conditions returns boolean
    return not ( not ( GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) <= 20000.00 * udg_Boss_HP * 0.80 ) )
endfunction

function Trig_Quake01_Actions
    force l__f1
    integer l__i1
    player l__p1
    force l__f2
    integer l__i2
    player l__p2
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_2465")
    DisableTrigger(GetTriggeringTrigger())
    EnableTrigger(gg_trg_Decaying_Room)
    l__f1 = bj_FORCE_ALL_PLAYERS
    l__i1 = 0
    loop
        exitwhen l__i1 >= bj_MAX_PLAYER_SLOTS
        l__p1 = Player(l__i1)
        if IsPlayerInForce(l__p1, l__f1) then
            CameraSetEQNoiseForPlayer(l__p1, 5.00)
        endif
        l__i1 = l__i1 + 1
    endloop
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n004_0142, "Abilities\\Spells\\NightElf\\BattleRoar\\RoarCaster.mdl")
    SetUnitAnimation(gg_unit_n004_0142, "Stand - 3")
    TriggerSleepAction(20.00)
    DisableTrigger(gg_trg_Decaying_Room)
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
endfunction

//===========================================================================
trigger gg_trg_Quake01 = CreateTrigger()

function InitTrig_Quake01
    TriggerRegisterUnitEvent(gg_trg_Quake01, gg_unit_n004_0142, EVENT_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Quake01, Condition(function Trig_Quake01_Conditions))
    TriggerAddAction(gg_trg_Quake01, function Trig_Quake01_Actions)
endfunction
