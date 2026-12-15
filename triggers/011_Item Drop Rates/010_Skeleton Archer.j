//===========================================================================
// Trigger: Skeleton Archer
//===========================================================================
function Trig_Skeleton_Archer_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'nska' ) )
endfunction

function Trig_Skeleton_Archer_Actions
    udg_Item_Drops = GetRandomInt(1, 20)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I02E', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Skeleton_Archer = CreateTrigger()

function InitTrig_Skeleton_Archer
    TriggerRegisterAnyUnitEventBJ(gg_trg_Skeleton_Archer, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Skeleton_Archer, Condition(function Trig_Skeleton_Archer_Conditions))
    TriggerAddAction(gg_trg_Skeleton_Archer, function Trig_Skeleton_Archer_Actions)
endfunction
