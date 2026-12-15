//===========================================================================
// Trigger: Trees Die
//===========================================================================
function Trig_Trees_Die_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n00G' ) )
endfunction

function Trig_Trees_Die_Actions
    udg_Tree_Deaths = udg_Tree_Deaths + 1
endfunction

//===========================================================================
trigger gg_trg_Trees_Die = CreateTrigger()

function InitTrig_Trees_Die
    TriggerRegisterAnyUnitEventBJ(gg_trg_Trees_Die, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Trees_Die, Condition(function Trig_Trees_Die_Conditions))
    TriggerAddAction(gg_trg_Trees_Die, function Trig_Trees_Die_Actions)
endfunction
