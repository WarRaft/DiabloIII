//===========================================================================
// Trigger: Quake02
//===========================================================================
function Trig_Quake02_Conditions returns boolean
    return not ( not ( GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) <= 20000.00 * udg_Boss_HP * 0.30 ) )
endfunction

function Trig_Quake02_Actions
    force l__f1
    integer l__i1
    player l__p1
    DisableTrigger(GetTriggeringTrigger())
    EnableTrigger(gg_trg_Decaying_Room)
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_2466")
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
endfunction

//===========================================================================
trigger gg_trg_Quake02 = CreateTrigger()

function InitTrig_Quake02
    TriggerRegisterUnitEvent(gg_trg_Quake02, gg_unit_n004_0142, EVENT_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Quake02, Condition(function Trig_Quake02_Conditions))
    TriggerAddAction(gg_trg_Quake02, function Trig_Quake02_Actions)
endfunction
