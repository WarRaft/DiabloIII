//===========================================================================
// Trigger: Activated Vessel
//===========================================================================
function Trig_Activated_Vessel_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n00P' ) )
endfunction

function Trig_Activated_Vessel_Actions
    udg_Random_Item_Drop = GetRandomInt(1, 3)
    if udg_Random_Item_Drop == 1 then
        CreateItemLoc('I00N', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Activated_Vessel = CreateTrigger()

function InitTrig_Activated_Vessel
    TriggerRegisterAnyUnitEventBJ(gg_trg_Activated_Vessel, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Activated_Vessel, Condition(function Trig_Activated_Vessel_Conditions))
    TriggerAddAction(gg_trg_Activated_Vessel, function Trig_Activated_Vessel_Actions)
endfunction
