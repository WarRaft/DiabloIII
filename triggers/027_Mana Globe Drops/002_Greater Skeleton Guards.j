//===========================================================================
// Trigger: Greater Skeleton Guards
//===========================================================================
function Trig_Greater_Skeleton_Guards_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n00T' ) )
endfunction

function Trig_Greater_Skeleton_Guards_Actions
    udg_Random_Item_Drop = GetRandomInt(1, 3)
    if udg_Random_Item_Drop == 1 then
        CreateItemLoc('I00O', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Greater_Skeleton_Guards = CreateTrigger()

function InitTrig_Greater_Skeleton_Guards
    TriggerRegisterAnyUnitEventBJ(gg_trg_Greater_Skeleton_Guards, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Greater_Skeleton_Guards, Condition(function Trig_Greater_Skeleton_Guards_Conditions))
    TriggerAddAction(gg_trg_Greater_Skeleton_Guards, function Trig_Greater_Skeleton_Guards_Actions)
endfunction
