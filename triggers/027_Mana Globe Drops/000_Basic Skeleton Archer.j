//===========================================================================
// Trigger: Basic Skeleton Archer
//===========================================================================

function Trig_Basic_Skeleton_Archer_Actions
    udg_Random_Item_Drop = GetRandomInt(1, 4)
    if udg_Random_Item_Drop == 1 then
        CreateItemLoc('I00O', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Basic_Skeleton_Archer = CreateTrigger()

function InitTrig_Basic_Skeleton_Archer
    TriggerRegisterAnyUnitEventBJ(gg_trg_Basic_Skeleton_Archer, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Basic_Skeleton_Archer, Condition(function Trig_Skeleton_Archer_Conditions))
    TriggerAddAction(gg_trg_Basic_Skeleton_Archer, function Trig_Basic_Skeleton_Archer_Actions)
endfunction
