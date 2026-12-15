//===========================================================================
// Trigger: Khazra Trap
//===========================================================================
function Trig_Khazra_Trap_Conditions returns boolean
    return not ( not ( GetOwningPlayer(GetTriggerUnit()) == Player(0) or GetOwningPlayer(GetTriggerUnit()) == Player(1) or GetOwningPlayer(GetTriggerUnit()) == Player(2) or GetOwningPlayer(GetTriggerUnit()) == Player(3) or GetOwningPlayer(GetTriggerUnit()) == Player(4) or GetOwningPlayer(GetTriggerUnit()) == Player(5) ) )
endfunction

function Trig_Khazra_Trap_Actions
    group l__g1
    unit l__u1
    group l__g2
    unit l__u2
    DisableTrigger(GetTriggeringTrigger())
    CreateNUnitsAtLoc(6, 'nsty', Player(11), GetRectCenter(gg_rct_Rect_110), bj_UNIT_FACING)
    l__g1 = GetUnitsInRectMatching(gg_rct_Rect_109, null)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        IssuePointOrderLoc( l__u1, "attack", GetRectCenter(gg_rct_Rect_108) )
    endloop
    DestroyGroup(l__g1)
    l__g2 = GetUnitsInRectMatching(gg_rct_Rect_110, null)
    loop
        l__u2 = FirstOfGroup(l__g2)
        exitwhen l__u2 == null
        GroupRemoveUnit(l__g2, l__u2)
        IssuePointOrderLoc( l__u2, "attack", GetRectCenter(gg_rct_Rect_108) )
    endloop
    DestroyGroup(l__g2)
    TriggerSleepAction(2)
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_574")
endfunction

//===========================================================================
trigger gg_trg_Khazra_Trap = CreateTrigger()

function InitTrig_Khazra_Trap
    TriggerRegisterEnterRectSimple(gg_trg_Khazra_Trap, gg_rct_Rect_108)
    TriggerAddCondition(gg_trg_Khazra_Trap, Condition(function Trig_Khazra_Trap_Conditions))
    TriggerAddAction(gg_trg_Khazra_Trap, function Trig_Khazra_Trap_Actions)
endfunction
