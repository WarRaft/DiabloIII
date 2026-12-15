//===========================================================================
// Trigger: Zombies Jeremiah Death
//===========================================================================
function Trig_Zombies_Jeremiah_Death_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n003' ) )
endfunction

function Trig_Zombies_Jeremiah_Death_Actions
    CreateItemLoc('I00R', GetUnitLoc(gg_unit_n003_0099))
endfunction

//===========================================================================
trigger gg_trg_Zombies_Jeremiah_Death = CreateTrigger()

function InitTrig_Zombies_Jeremiah_Death
    TriggerRegisterAnyUnitEventBJ(gg_trg_Zombies_Jeremiah_Death, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Zombies_Jeremiah_Death, Condition(function Trig_Zombies_Jeremiah_Death_Conditions))
    TriggerAddAction(gg_trg_Zombies_Jeremiah_Death, function Trig_Zombies_Jeremiah_Death_Actions)
endfunction
