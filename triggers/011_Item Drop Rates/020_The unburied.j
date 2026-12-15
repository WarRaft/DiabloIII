//===========================================================================
// Trigger: The unburied
//===========================================================================
function Trig_The_unburied_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'nfra' ) )
endfunction

function Trig_The_unburied_Actions
    udg_Item_Drops = GetRandomInt(1, 4)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I00T', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_The_unburied = CreateTrigger()

function InitTrig_The_unburied
    TriggerRegisterAnyUnitEventBJ(gg_trg_The_unburied, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_The_unburied, Condition(function Trig_The_unburied_Conditions))
    TriggerAddAction(gg_trg_The_unburied, function Trig_The_unburied_Actions)
endfunction
