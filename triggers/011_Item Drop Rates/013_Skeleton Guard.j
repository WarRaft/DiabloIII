//===========================================================================
// Trigger: Skeleton Guard
//===========================================================================
function Trig_Skeleton_Guard_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'u004' ) )
endfunction

function Trig_Skeleton_Guard_Actions
    udg_Item_Drops = GetRandomInt(1, 15)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I026', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I02Q', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Skeleton_Guard = CreateTrigger()

function InitTrig_Skeleton_Guard
    TriggerRegisterAnyUnitEventBJ(gg_trg_Skeleton_Guard, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Skeleton_Guard, Condition(function Trig_Skeleton_Guard_Conditions))
    TriggerAddAction(gg_trg_Skeleton_Guard, function Trig_Skeleton_Guard_Actions)
endfunction
