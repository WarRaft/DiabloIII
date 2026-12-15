//===========================================================================
// Trigger: Blue Poison Zombies
//===========================================================================
function Trig_Blue_Poison_Zombies_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n008' ) )
endfunction


//===========================================================================
trigger gg_trg_Blue_Poison_Zombies = CreateTrigger()

function InitTrig_Blue_Poison_Zombies
    TriggerRegisterAnyUnitEventBJ(gg_trg_Blue_Poison_Zombies, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Blue_Poison_Zombies, Condition(function Trig_Blue_Poison_Zombies_Conditions))
    TriggerAddAction(gg_trg_Blue_Poison_Zombies, function Trig_Ghoul_Higher_Level_Actions)
endfunction
