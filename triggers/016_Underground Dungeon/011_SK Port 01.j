//===========================================================================
// Trigger: SK Port 01
//===========================================================================

function Trig_SK_Port_01_Actions
    force l__f1
    integer l__i1
    player l__p1
    SetUnitPositionLoc(GetTriggerUnit(), GetRectCenter(gg_rct_Rect_025))
    l__f1 = bj_FORCE_ALL_PLAYERS
    l__i1 = 0
    loop
        exitwhen l__i1 >= bj_MAX_PLAYER_SLOTS
        l__p1 = Player(l__i1)
        if IsPlayerInForce(l__p1, l__f1) then
            PanCameraToTimedLocForPlayer(GetOwningPlayer(GetTriggerUnit()), GetRectCenter(gg_rct_Rect_025), 0)
        endif
        l__i1 = l__i1 + 1
    endloop
endfunction

//===========================================================================
trigger gg_trg_SK_Port_01 = CreateTrigger()

function InitTrig_SK_Port_01
    DisableTrigger(gg_trg_SK_Port_01)
    TriggerRegisterEnterRectSimple(gg_trg_SK_Port_01, gg_rct_Rect_143)
    TriggerAddCondition(gg_trg_SK_Port_01, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_SK_Port_01, function Trig_SK_Port_01_Actions)
endfunction
