//===========================================================================
// Trigger: Skeleton Guards
//===========================================================================
function Trig_Skeleton_Guards_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'u007' ) )
endfunction


//===========================================================================
trigger gg_trg_Skeleton_Guards = CreateTrigger()

function InitTrig_Skeleton_Guards
    TriggerRegisterAnyUnitEventBJ(gg_trg_Skeleton_Guards, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Skeleton_Guards, Condition(function Trig_Skeleton_Guards_Conditions))
    TriggerAddAction(gg_trg_Skeleton_Guards, function Trig_Activated_Vessel_Actions)
endfunction
