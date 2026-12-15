//===========================================================================
// Trigger: Beserkers
//===========================================================================
function Trig_Beserkers_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'nfov' ) )
endfunction

function Trig_Beserkers_Actions
    udg_Item_Drops = GetRandomInt(1, 13)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I01F', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I01G', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 3 then
        CreateItemLoc('I01E', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Beserkers = CreateTrigger()

function InitTrig_Beserkers
    TriggerRegisterAnyUnitEventBJ(gg_trg_Beserkers, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Beserkers, Condition(function Trig_Beserkers_Conditions))
    TriggerAddAction(gg_trg_Beserkers, function Trig_Beserkers_Actions)
endfunction
