//===========================================================================
// Trigger: Decard Cain Rescued
//===========================================================================
function Trig_Decard_Cain_Rescued_Conditions returns boolean
    return not ( not ( GetTriggerUnit() == gg_unit_n00H_0095 ) )
endfunction

function Trig_Decard_Cain_Rescued_Actions
    DisableTrigger(GetTriggeringTrigger())
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_1222")
    TriggerSleepAction(2.00)
    CreateItemLoc('I02R', GetUnitLoc(gg_unit_n00H_0095))
endfunction

//===========================================================================
trigger gg_trg_Decard_Cain_Rescued = CreateTrigger()

function InitTrig_Decard_Cain_Rescued
    TriggerRegisterEnterRectSimple(gg_trg_Decard_Cain_Rescued, gg_rct_Rect_093)
    TriggerAddCondition(gg_trg_Decard_Cain_Rescued, Condition(function Trig_Decard_Cain_Rescued_Conditions))
    TriggerAddAction(gg_trg_Decard_Cain_Rescued, function Trig_Decard_Cain_Rescued_Actions)
endfunction
