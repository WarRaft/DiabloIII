//===========================================================================
// Trigger: Greater Ghoul
//===========================================================================
function Trig_Greater_Ghoul_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n00J' ) )
endfunction

function Trig_Greater_Ghoul_Actions
    udg_Random_Item_Drop = GetRandomInt(1, 10)
    if udg_Random_Item_Drop == 1 then
        CreateItemLoc('I00N', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Greater_Ghoul = CreateTrigger()

function InitTrig_Greater_Ghoul
    TriggerRegisterAnyUnitEventBJ(gg_trg_Greater_Ghoul, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Greater_Ghoul, Condition(function Trig_Greater_Ghoul_Conditions))
    TriggerAddAction(gg_trg_Greater_Ghoul, function Trig_Greater_Ghoul_Actions)
endfunction
