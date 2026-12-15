//===========================================================================
// Trigger: Main Chamber Assault
//===========================================================================
function Trig_Main_Chamber_Assault_Actions
    group l__g1
    unit l__u1
    group l__g2
    unit l__u2
    DisableTrigger(GetTriggeringTrigger())
    PlaySoundBJ(gg_snd_Cain)
    CreateNUnitsAtLoc(16, 'n000', Player(11), GetRectCenter(gg_rct_Rect_011_Copy), bj_UNIT_FACING)
    l__g1 = GetUnitsInRectMatching(gg_rct_Rect_011_Copy, null)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        IssuePointOrderLoc( l__u1, "attack", GetRectCenter(gg_rct_Rect_008) )
    endloop
    DestroyGroup(l__g1)
    CreateNUnitsAtLoc(16, 'n000', Player(11), GetRectCenter(gg_rct_Rect_011), bj_UNIT_FACING)
    l__g2 = GetUnitsInRectMatching(gg_rct_Rect_011, null)
    loop
        l__u2 = FirstOfGroup(l__g2)
        exitwhen l__u2 == null
        GroupRemoveUnit(l__g2, l__u2)
        IssuePointOrderLoc( l__u2, "attack", GetRectCenter(gg_rct_Rect_008) )
    endloop
    DestroyGroup(l__g2)
    PolledWait(3.00)
    PauseUnit(gg_unit_n00I_0097, false)
    PauseUnit(gg_unit_n00I_0096, false)
    PauseUnit(gg_unit_n00H_0095, false)
    PolledWait(2.00)
    IssuePointOrderLoc( gg_unit_n00I_0096, "attack", GetRectCenter(gg_rct_Rect_093) )
    IssuePointOrderLoc( gg_unit_n00I_0097, "attack", GetRectCenter(gg_rct_Rect_093) )
    IssuePointOrderLoc( gg_unit_n00H_0095, "attack", GetRectCenter(gg_rct_Rect_093) )
    PolledWait(3.00)
    PolledWait(5.00)
    SetUnitAnimation(gg_unit_n002_0047, "death")
endfunction

//===========================================================================
trigger gg_trg_Main_Chamber_Assault = CreateTrigger()

function InitTrig_Main_Chamber_Assault
    TriggerRegisterEnterRectSimple(gg_trg_Main_Chamber_Assault, gg_rct_Rect_014)
    TriggerAddAction(gg_trg_Main_Chamber_Assault, function Trig_Main_Chamber_Assault_Actions)
endfunction
