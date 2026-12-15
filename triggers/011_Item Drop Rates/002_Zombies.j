//===========================================================================
// Trigger: Zombies
//===========================================================================
function Trig_Zombies_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n000' ) )
endfunction

function Trig_Zombies_Actions
    udg_Item_Drops = GetRandomInt(1, 30)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I01I', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I025', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 3 then
        CreateItemLoc('I00V', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Zombies = CreateTrigger()

function InitTrig_Zombies
    TriggerRegisterAnyUnitEventBJ(gg_trg_Zombies, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Zombies, Condition(function Trig_Zombies_Conditions))
    TriggerAddAction(gg_trg_Zombies, function Trig_Zombies_Actions)
endfunction
