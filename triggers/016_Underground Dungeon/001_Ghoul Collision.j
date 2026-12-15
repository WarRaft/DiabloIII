//===========================================================================
// Trigger: Ghoul Collision
//===========================================================================

function Trig_Ghoul_Collision_Actions
    SetUnitPathing(GetTriggerUnit(), true)
    IssueImmediateOrder( GetTriggerUnit(), "stop" )
    SetUnitMoveSpeed(GetTriggerUnit(), GetUnitDefaultMoveSpeed(GetTriggerUnit()))
endfunction

//===========================================================================
trigger gg_trg_Ghoul_Collision = CreateTrigger()

function InitTrig_Ghoul_Collision
    TriggerRegisterEnterRectSimple(gg_trg_Ghoul_Collision, gg_rct_Rect_180)
    TriggerAddCondition(gg_trg_Ghoul_Collision, Condition(function Trig_Ghouls_Conditions))
    TriggerAddAction(gg_trg_Ghoul_Collision, function Trig_Ghoul_Collision_Actions)
endfunction
