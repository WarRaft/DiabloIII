//===========================================================================
// Trigger: The unburied lower
//===========================================================================
function Trig_The_unburied_lower_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n00A' ) )
endfunction

function Trig_The_unburied_lower_Actions
    udg_Item_Drops = GetRandomInt(1, 4)
    if udg_Item_Drops == 2 then
        CreateItemLoc('I01W', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_The_unburied_lower = CreateTrigger()

function InitTrig_The_unburied_lower
    TriggerRegisterAnyUnitEventBJ(gg_trg_The_unburied_lower, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_The_unburied_lower, Condition(function Trig_The_unburied_lower_Conditions))
    TriggerAddAction(gg_trg_The_unburied_lower, function Trig_The_unburied_lower_Actions)
endfunction
