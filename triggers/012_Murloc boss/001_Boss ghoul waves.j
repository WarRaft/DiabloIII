//===========================================================================
// Trigger: Boss ghoul waves
//===========================================================================
function Trig_Boss_ghoul_waves_Conditions returns boolean
    return not ( not ( GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) <= 9000.00 * udg_Boss_HP * 0.60 ) )
endfunction

function Trig_Boss_ghoul_waves_Actions
    group l__g1
    unit l__u1
    group l__g2
    unit l__u2
    group l__g3
    unit l__u3
    DisableTrigger(GetTriggeringTrigger())
    CreateNUnitsAtLoc(30, 'n00D', Player(11), GetRectCenter(gg_rct_Rect_013), bj_UNIT_FACING)
    l__g1 = GetUnitsInRectMatching(gg_rct_Rect_013, null)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        IssuePointOrderLoc( l__u1, "attack", GetRectCenter(gg_rct_Rect_003) )
    endloop
    DestroyGroup(l__g1)
    PolledWait(12.00)
    CreateNUnitsAtLoc(30, 'n00D', Player(11), GetRectCenter(gg_rct_Rect_013), bj_UNIT_FACING)
    l__g2 = GetUnitsInRectMatching(gg_rct_Rect_013, null)
    loop
        l__u2 = FirstOfGroup(l__g2)
        exitwhen l__u2 == null
        GroupRemoveUnit(l__g2, l__u2)
        IssuePointOrderLoc( l__u2, "attack", GetRectCenter(gg_rct_Rect_003) )
    endloop
    DestroyGroup(l__g2)
    PolledWait(12.00)
    CreateNUnitsAtLoc(30, 'n00D', Player(11), GetRectCenter(gg_rct_Rect_013), bj_UNIT_FACING)
    l__g3 = GetUnitsInRectMatching(gg_rct_Rect_013, null)
    loop
        l__u3 = FirstOfGroup(l__g3)
        exitwhen l__u3 == null
        GroupRemoveUnit(l__g3, l__u3)
        IssuePointOrderLoc( l__u3, "attack", GetRectCenter(gg_rct_Rect_003) )
    endloop
    DestroyGroup(l__g3)
endfunction

//===========================================================================
trigger gg_trg_Boss_ghoul_waves = CreateTrigger()

function InitTrig_Boss_ghoul_waves
    TriggerRegisterUnitEvent(gg_trg_Boss_ghoul_waves, gg_unit_nmsc_0034, EVENT_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Boss_ghoul_waves, Condition(function Trig_Boss_ghoul_waves_Conditions))
    TriggerAddAction(gg_trg_Boss_ghoul_waves, function Trig_Boss_ghoul_waves_Actions)
endfunction
