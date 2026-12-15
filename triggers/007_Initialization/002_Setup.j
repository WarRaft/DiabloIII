// @vjass.enable=1
//TESH.scrollpos=0
//TESH.alwaysfold=0
function Trig_Setup_Run
integer i = 0
    player p = GetEnumPlayer()
    loop
        exitwhen i > 5
        if GetPlayerSlotState(Player(i)) == PLAYER_SLOT_STATE_PLAYING then
            SetPlayerAlliance(Player(i), p, ALLIANCE_SHARED_ADVANCED_CONTROL, true)
            SetPlayerAlliance(p, Player(i), ALLIANCE_SHARED_ADVANCED_CONTROL, true)
        endif
        i = i + 1
    endloop
endfunction

function Trig_Setup_Actions
    force f = CreateForce()
    ForceEnumAllies(f, Player(0), null)
    ForForce(f, function Trig_Setup_Run)
    DestroyForce(f)
endfunction

function InitTrig_Setup
    gg_trg_Setup = CreateTrigger( )
    TriggerAddAction( gg_trg_Setup, function Trig_Setup_Actions )
endfunction
