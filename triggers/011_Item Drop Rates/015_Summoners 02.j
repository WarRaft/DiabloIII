//===========================================================================
// Trigger: Summoners 02
//===========================================================================
function Trig_Summoners_02_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'u001' ) )
endfunction

function Trig_Summoners_02_Actions
    udg_Item_Drops = GetRandomInt(1, 10)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I014', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I01C', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 3 then
        CreateItemLoc('I02R', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Summoners_02 = CreateTrigger()

function InitTrig_Summoners_02
    TriggerRegisterAnyUnitEventBJ(gg_trg_Summoners_02, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Summoners_02, Condition(function Trig_Summoners_02_Conditions))
    TriggerAddAction(gg_trg_Summoners_02, function Trig_Summoners_02_Actions)
endfunction
