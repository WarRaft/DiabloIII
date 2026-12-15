//===========================================================================
// Trigger: Dark Cultist
//===========================================================================
function Trig_Dark_Cultist_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'u008' ) )
endfunction


//===========================================================================
trigger gg_trg_Dark_Cultist = CreateTrigger()

function InitTrig_Dark_Cultist
    TriggerRegisterAnyUnitEventBJ(gg_trg_Dark_Cultist, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Dark_Cultist, Condition(function Trig_Dark_Cultist_Conditions))
    TriggerAddAction(gg_trg_Dark_Cultist, function Trig_Greater_Skeleton_Guards_Actions)
endfunction
