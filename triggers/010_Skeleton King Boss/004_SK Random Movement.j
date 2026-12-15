//===========================================================================
// Trigger: SK Random Movement
//===========================================================================
function Trig_SK_Random_Movement_Actions
    group l__g1
    unit l__u1
    l__g1 = GetUnitsOfTypeIdAll('n00M')
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        IssuePointOrderLoc( l__u1, "move", GetRandomLocInRect(gg_rct_Rect_146) )
    endloop
    DestroyGroup(l__g1)
endfunction

//===========================================================================
trigger gg_trg_SK_Random_Movement = CreateTrigger()

function InitTrig_SK_Random_Movement
    DisableTrigger(gg_trg_SK_Random_Movement)
    TriggerRegisterTimerEvent(gg_trg_SK_Random_Movement, 3.00, true)
    TriggerAddAction(gg_trg_SK_Random_Movement, function Trig_SK_Random_Movement_Actions)
endfunction
