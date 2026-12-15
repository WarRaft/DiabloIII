//===========================================================================
// Trigger: Chest Gate
//===========================================================================
function Trig_Chest_Gate_Actions
    ModifyGateBJ(bj_GATEOPERATION_OPEN, gg_dest_DTg1_3773)
endfunction

//===========================================================================
trigger gg_trg_Chest_Gate = CreateTrigger()

function InitTrig_Chest_Gate
    TriggerRegisterUnitEvent(gg_trg_Chest_Gate, gg_unit_n006_0272, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_Chest_Gate, function Trig_Chest_Gate_Actions)
endfunction
