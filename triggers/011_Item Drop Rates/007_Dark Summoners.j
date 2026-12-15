//===========================================================================
// Trigger: Dark Summoners
//===========================================================================
function Trig_Dark_Summoners_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'u00A' ) )
endfunction

function Trig_Dark_Summoners_Actions
    udg_Item_Drops = GetRandomInt(1, 6)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I02P', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 3 then
        CreateItemLoc('I010', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Dark_Summoners = CreateTrigger()

function InitTrig_Dark_Summoners
    TriggerRegisterAnyUnitEventBJ(gg_trg_Dark_Summoners, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Dark_Summoners, Condition(function Trig_Dark_Summoners_Conditions))
    TriggerAddAction(gg_trg_Dark_Summoners, function Trig_Dark_Summoners_Actions)
endfunction
