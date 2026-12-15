//===========================================================================
// Trigger: Thousand Pounder
//===========================================================================
function Trig_Thousand_Pounder_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n004' ) )
endfunction

function Trig_Thousand_Pounder_Actions
    udg_Item_Drops = GetRandomInt(1, 3)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I007', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I01L', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 3 then
        CreateItemLoc('I02S', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Thousand_Pounder = CreateTrigger()

function InitTrig_Thousand_Pounder
    TriggerRegisterAnyUnitEventBJ(gg_trg_Thousand_Pounder, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Thousand_Pounder, Condition(function Trig_Thousand_Pounder_Conditions))
    TriggerAddAction(gg_trg_Thousand_Pounder, function Trig_Thousand_Pounder_Actions)
endfunction
