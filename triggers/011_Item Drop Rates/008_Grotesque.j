//===========================================================================
// Trigger: Grotesque
//===========================================================================
function Trig_Grotesque_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n001' ) )
endfunction

function Trig_Grotesque_Actions
    udg_Item_Drops = GetRandomInt(1, 6)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I02G', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I02E', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Grotesque = CreateTrigger()

function InitTrig_Grotesque
    TriggerRegisterAnyUnitEventBJ(gg_trg_Grotesque, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Grotesque, Condition(function Trig_Grotesque_Conditions))
    TriggerAddAction(gg_trg_Grotesque, function Trig_Grotesque_Actions)
endfunction
