//===========================================================================
// Trigger: Ghouls
//===========================================================================
function Trig_Ghouls_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'nmcf' ) )
endfunction

function Trig_Ghouls_Actions
    udg_Item_Drops = GetRandomInt(1, 60)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I004', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I001', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 3 then
        CreateItemLoc('I01R', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Ghouls = CreateTrigger()

function InitTrig_Ghouls
    TriggerRegisterAnyUnitEventBJ(gg_trg_Ghouls, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Ghouls, Condition(function Trig_Ghouls_Conditions))
    TriggerAddAction(gg_trg_Ghouls, function Trig_Ghouls_Actions)
endfunction
