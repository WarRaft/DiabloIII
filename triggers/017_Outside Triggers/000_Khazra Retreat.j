//===========================================================================
// Trigger: Khazra Retreat
//===========================================================================
function Trig_Khazra_Retreat_Conditions returns boolean
    return not ( not ( GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) <= 4500.00 * udg_Boss_HP * 0.30 ) )
endfunction

function Trig_Khazra_Retreat_Actions
    DisableTrigger(GetTriggeringTrigger())
    SetUnitInvulnerable(gg_unit_nsth_0256, true)
    UnitRemoveBuffsBJ(bj_REMOVEBUFFS_ALL, gg_unit_nsth_0256)
    SetUnitPathing(gg_unit_nsth_0256, false)
    SetUnitMoveSpeed(gg_unit_nsth_0256, 500.00)
    IssuePointOrderLoc( gg_unit_nsth_0256, "move", GetRectCenter(gg_rct_Rect_108) )
    PolledWait(4.00)
    SetUnitMoveSpeed(gg_unit_nsth_0256, GetUnitDefaultMoveSpeed(GetTriggerUnit()))
    SetUnitInvulnerable(gg_unit_nsth_0256, false)
    SetUnitPathing(gg_unit_nsth_0256, false)
endfunction

//===========================================================================
trigger gg_trg_Khazra_Retreat = CreateTrigger()

function InitTrig_Khazra_Retreat
    TriggerRegisterUnitEvent(gg_trg_Khazra_Retreat, gg_unit_nsth_0256, EVENT_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Khazra_Retreat, Condition(function Trig_Khazra_Retreat_Conditions))
    TriggerAddAction(gg_trg_Khazra_Retreat, function Trig_Khazra_Retreat_Actions)
endfunction
