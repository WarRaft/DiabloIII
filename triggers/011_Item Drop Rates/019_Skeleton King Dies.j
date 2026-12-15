//===========================================================================
// Trigger: Skeleton King Dies
//===========================================================================
function Trig_Skeleton_King_Dies_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n002' ) )
endfunction

function Trig_Skeleton_King_Dies_Actions
    udg_Item_Drops = GetRandomInt(1, 10)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I017', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I017', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 3 then
        CreateItemLoc('I017', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 4 then
        CreateItemLoc('I017', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 5 then
        CreateItemLoc('I017', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 6 then
        CreateItemLoc('I00Y', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 7 then
        CreateItemLoc('I00Y', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 8 then
        CreateItemLoc('I00Y', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 9 then
        CreateItemLoc('I00Y', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 10 then
        CreateItemLoc('I00Y', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 11 then
        CreateItemLoc('I01N', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Skeleton_King_Dies = CreateTrigger()

function InitTrig_Skeleton_King_Dies
    TriggerRegisterAnyUnitEventBJ(gg_trg_Skeleton_King_Dies, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Skeleton_King_Dies, Condition(function Trig_Skeleton_King_Dies_Conditions))
    TriggerAddAction(gg_trg_Skeleton_King_Dies, function Trig_Skeleton_King_Dies_Actions)
endfunction
