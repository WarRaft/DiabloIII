//===========================================================================
// Trigger: Mammoth
//===========================================================================
function Trig_Mammoth_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'nmit' ) )
endfunction

function Trig_Mammoth_Actions
    udg_Item_Drops = GetRandomInt(1, 6)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I011', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 4 then
        CreateItemLoc('I011', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I027', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Mammoth = CreateTrigger()

function InitTrig_Mammoth
    TriggerRegisterAnyUnitEventBJ(gg_trg_Mammoth, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Mammoth, Condition(function Trig_Mammoth_Conditions))
    TriggerAddAction(gg_trg_Mammoth, function Trig_Mammoth_Actions)
endfunction
