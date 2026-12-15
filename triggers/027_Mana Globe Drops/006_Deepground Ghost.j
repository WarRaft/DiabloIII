//===========================================================================
// Trigger: Deepground Ghost
//===========================================================================
function Trig_Deepground_Ghost_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n00E' ) )
endfunction


//===========================================================================
trigger gg_trg_Deepground_Ghost = CreateTrigger()

function InitTrig_Deepground_Ghost
    TriggerRegisterAnyUnitEventBJ(gg_trg_Deepground_Ghost, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Deepground_Ghost, Condition(function Trig_Deepground_Ghost_Conditions))
    TriggerAddAction(gg_trg_Deepground_Ghost, function Trig_Basic_Skeleton_Archer_Actions)
endfunction
