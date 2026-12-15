//===========================================================================
// Trigger: Skeleton Guards Archers
//===========================================================================
function Trig_Skeleton_Guards_Archers_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n00N' ) )
endfunction

function Trig_Skeleton_Guards_Archers_Actions
    udg_Random_Item_Drop = GetRandomInt(1, 3)
    if udg_Random_Item_Drop == 1 then
        CreateItemLoc('I02A', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Skeleton_Guards_Archers = CreateTrigger()

function InitTrig_Skeleton_Guards_Archers
    TriggerRegisterAnyUnitEventBJ(gg_trg_Skeleton_Guards_Archers, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Skeleton_Guards_Archers, Condition(function Trig_Skeleton_Guards_Archers_Conditions))
    TriggerAddAction(gg_trg_Skeleton_Guards_Archers, function Trig_Skeleton_Guards_Archers_Actions)
endfunction
