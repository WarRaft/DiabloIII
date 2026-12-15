//===========================================================================
// Trigger: Team Death
//===========================================================================
function Trig_Team_Death_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'Hamg' or GetUnitTypeId(GetTriggerUnit()) == 'Otch' or GetUnitTypeId(GetTriggerUnit()) == 'Ulic' or GetUnitTypeId(GetTriggerUnit()) == 'O002' and udg_Revive[0] and udg_Revive[1] and udg_Revive[2] and udg_Revive[3] and udg_Revive[4] and udg_Revive[5] ) )
endfunction

function Trig_Team_Death_Actions
    force l__f1
    integer l__i1
    player l__p1
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 100000000.00, "TRIGSTR_6088")
    TriggerSleepAction(60.00)
    l__f1 = bj_FORCE_ALL_PLAYERS
    l__i1 = 0
    loop
        exitwhen l__i1 >= bj_MAX_PLAYER_SLOTS
        l__p1 = Player(l__i1)
        if IsPlayerInForce(l__p1, l__f1) then
            CustomVictoryBJ(l__p1, true, true)
        endif
        l__i1 = l__i1 + 1
    endloop
endfunction

//===========================================================================
trigger gg_trg_Team_Death = CreateTrigger()

function InitTrig_Team_Death
    TriggerRegisterAnyUnitEventBJ(gg_trg_Team_Death, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Team_Death, Condition(function Trig_Team_Death_Conditions))
    TriggerAddAction(gg_trg_Team_Death, function Trig_Team_Death_Actions)
endfunction
