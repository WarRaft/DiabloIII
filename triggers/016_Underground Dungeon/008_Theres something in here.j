//===========================================================================
// Trigger: Theres something in here
//===========================================================================
function Trig_Theres_something_in_here_Actions
    force l__f1
    integer l__i1
    player l__p1
    force l__f2
    integer l__i2
    player l__p2
    force l__f3
    integer l__i3
    player l__p3
    force l__f4
    integer l__i4
    player l__p4
    force l__f5
    integer l__i5
    player l__p5
    force l__f6
    integer l__i6
    player l__p6
    DisableTrigger(GetTriggeringTrigger())
    l__f1 = bj_FORCE_ALL_PLAYERS
    l__i1 = 0
    loop
        exitwhen l__i1 >= bj_MAX_PLAYER_SLOTS
        l__p1 = Player(l__i1)
        if IsPlayerInForce(l__p1, l__f1) then
            CameraSetEQNoiseForPlayer(l__p1, 8.00)
        endif
        l__i1 = l__i1 + 1
    endloop
    PolledWait(0.50)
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
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_564")
    PolledWait(1.00)
    l__f3 = bj_FORCE_ALL_PLAYERS
    l__i3 = 0
    loop
        exitwhen l__i3 >= bj_MAX_PLAYER_SLOTS
        l__p3 = Player(l__i3)
        if IsPlayerInForce(l__p3, l__f3) then
            CameraSetEQNoiseForPlayer(l__p3, 8.00)
        endif
        l__i3 = l__i3 + 1
    endloop
    PolledWait(0.50)
    l__f4 = bj_FORCE_ALL_PLAYERS
    l__i4 = 0
    loop
        exitwhen l__i4 >= bj_MAX_PLAYER_SLOTS
        l__p4 = Player(l__i4)
        if IsPlayerInForce(l__p4, l__f4) then
            CameraClearNoiseForPlayer(l__p4)
        endif
        l__i4 = l__i4 + 1
    endloop
    PolledWait(1.00)
    l__f5 = bj_FORCE_ALL_PLAYERS
    l__i5 = 0
    loop
        exitwhen l__i5 >= bj_MAX_PLAYER_SLOTS
        l__p5 = Player(l__i5)
        if IsPlayerInForce(l__p5, l__f5) then
            CameraSetEQNoiseForPlayer(l__p5, 8.00)
        endif
        l__i5 = l__i5 + 1
    endloop
    PolledWait(0.50)
    l__f6 = bj_FORCE_ALL_PLAYERS
    l__i6 = 0
    loop
        exitwhen l__i6 >= bj_MAX_PLAYER_SLOTS
        l__p6 = Player(l__i6)
        if IsPlayerInForce(l__p6, l__f6) then
            CameraClearNoiseForPlayer(l__p6)
        endif
        l__i6 = l__i6 + 1
    endloop
endfunction

//===========================================================================
trigger gg_trg_Theres_something_in_here = CreateTrigger()

function InitTrig_Theres_something_in_here
    TriggerRegisterEnterRectSimple(gg_trg_Theres_something_in_here, gg_rct_Rect_105)
    TriggerAddAction(gg_trg_Theres_something_in_here, function Trig_Theres_something_in_here_Actions)
endfunction
