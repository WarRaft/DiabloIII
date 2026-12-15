//===========================================================================
// Trigger: Zombies 03
//===========================================================================
function Trig_Zombies_03_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n009' or GetUnitTypeId(GetTriggerUnit()) == 'n008' ) )
endfunction

function Trig_Zombies_03_Actions
    udg_Item_Drops = GetRandomInt(1, 62)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I00F', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 5 then
        CreateItemLoc('I00V', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Zombies_03 = CreateTrigger()

function InitTrig_Zombies_03
    TriggerRegisterAnyUnitEventBJ(gg_trg_Zombies_03, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Zombies_03, Condition(function Trig_Zombies_03_Conditions))
    TriggerAddAction(gg_trg_Zombies_03, function Trig_Zombies_03_Actions)
endfunction
