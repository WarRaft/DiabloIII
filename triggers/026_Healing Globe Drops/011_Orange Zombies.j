//===========================================================================
// Trigger: Orange Zombies
//===========================================================================
function Trig_Orange_Zombies_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n009' ) )
endfunction


//===========================================================================
trigger gg_trg_Orange_Zombies = CreateTrigger()

function InitTrig_Orange_Zombies
    TriggerRegisterAnyUnitEventBJ(gg_trg_Orange_Zombies, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Orange_Zombies, Condition(function Trig_Orange_Zombies_Conditions))
    TriggerAddAction(gg_trg_Orange_Zombies, function Trig_Ghoul_Higher_Level_Actions)
endfunction
