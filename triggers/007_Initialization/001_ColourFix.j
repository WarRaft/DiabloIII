//===========================================================================
// Trigger: ColourFix
//===========================================================================
function Trig_ColourFix_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        SetUnitColor(udg_Heroes[bj_forLoopAIndex], GetPlayerColor(GetOwningPlayer(udg_Heroes[bj_forLoopAIndex])))
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

//===========================================================================
trigger gg_trg_ColourFix = CreateTrigger()

function InitTrig_ColourFix
    TriggerRegisterTimerEvent(gg_trg_ColourFix, 1.00, true)
    TriggerAddAction(gg_trg_ColourFix, function Trig_ColourFix_Actions)
endfunction
