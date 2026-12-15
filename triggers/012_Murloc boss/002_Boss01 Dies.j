//===========================================================================
// Trigger: Boss01 Dies
//===========================================================================
function Trig_Boss01_Dies_Actions
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_nmsc_0034, "Objects\\Spawnmodels\\Naga\\NagaDeath\\NagaDeath.mdl")
    EnableTrigger(gg_trg_Port02)
    TriggerSleepAction(2)
    DestroyEffect(bj_lastCreatedEffect)
endfunction

//===========================================================================
trigger gg_trg_Boss01_Dies = CreateTrigger()

function InitTrig_Boss01_Dies
    TriggerRegisterUnitEvent(gg_trg_Boss01_Dies, gg_unit_nmsc_0034, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_Boss01_Dies, function Trig_Boss01_Dies_Actions)
endfunction
