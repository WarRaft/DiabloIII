//===========================================================================
// Trigger: Khazra
//===========================================================================
function Trig_Khazra_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'nsty' ) )
endfunction

function Trig_Khazra_Actions
    udg_Item_Drops = GetRandomInt(1, 35)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I013', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I016', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Khazra = CreateTrigger()

function InitTrig_Khazra
    TriggerRegisterAnyUnitEventBJ(gg_trg_Khazra, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Khazra, Condition(function Trig_Khazra_Conditions))
    TriggerAddAction(gg_trg_Khazra, function Trig_Khazra_Actions)
endfunction
