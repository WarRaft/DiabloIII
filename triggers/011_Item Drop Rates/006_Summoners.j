//===========================================================================
// Trigger: Summoners
//===========================================================================
function Trig_Summoners_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'u000' ) )
endfunction

function Trig_Summoners_Actions
    udg_Item_Drops = GetRandomInt(1, 6)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I003', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 3 then
        CreateItemLoc('I00S', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Summoners = CreateTrigger()

function InitTrig_Summoners
    TriggerRegisterAnyUnitEventBJ(gg_trg_Summoners, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Summoners, Condition(function Trig_Summoners_Conditions))
    TriggerAddAction(gg_trg_Summoners, function Trig_Summoners_Actions)
endfunction
