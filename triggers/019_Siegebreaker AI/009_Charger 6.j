
//===========================================================================
// Trigger: Charger 6
//===========================================================================
function Trig_Charger_6_Conditions returns boolean
    return not ( not ( GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) <= 26000.00 * udg_Boss_HP * 0.20 ) )
endfunction


//===========================================================================
trigger gg_trg_Charger_6 = CreateTrigger()

function InitTrig_Charger_6
    TriggerRegisterUnitEvent(gg_trg_Charger_6, gg_unit_n007_0225, EVENT_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Charger_6, Condition(function Trig_Charger_6_Conditions))
    TriggerAddAction(gg_trg_Charger_6, function Trig_Charger_2_Actions)
endfunction
