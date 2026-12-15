//===========================================================================
// Trigger: Zombies 02
//===========================================================================
function Trig_Zombies_02_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n005' ) )
endfunction

function Trig_Zombies_02_Actions
    udg_Item_Drops = GetRandomInt(1, 40)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I018', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I006', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Zombies_02 = CreateTrigger()

function InitTrig_Zombies_02
    TriggerRegisterAnyUnitEventBJ(gg_trg_Zombies_02, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Zombies_02, Condition(function Trig_Zombies_02_Conditions))
    TriggerAddAction(gg_trg_Zombies_02, function Trig_Zombies_02_Actions)
endfunction
