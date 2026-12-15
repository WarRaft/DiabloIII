//===========================================================================
// Trigger: Boss Intro
//===========================================================================
function Trig_Boss_Intro_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'Hamg' or GetUnitTypeId(GetTriggerUnit()) == 'Otch' or GetUnitTypeId(GetTriggerUnit()) == 'Ulic' or GetUnitTypeId(GetTriggerUnit()) == 'O002' ) )
endfunction

function Trig_Boss_Intro_Actions
    DisableTrigger(GetTriggeringTrigger())
    IssuePointOrderLoc( gg_unit_nmsc_0034, "attack", GetRectCenter(gg_rct_Rect_211) )
endfunction

//===========================================================================
trigger gg_trg_Boss_Intro = CreateTrigger()

function InitTrig_Boss_Intro
    TriggerRegisterEnterRectSimple(gg_trg_Boss_Intro, gg_rct_Rect_211)
    TriggerAddCondition(gg_trg_Boss_Intro, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_Boss_Intro, function Trig_Boss_Intro_Actions)
endfunction
