//===========================================================================
// Trigger: Unburied Death
//===========================================================================

function Trig_Unburied_Death_Actions
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\BigBloodEX-NoSplat-NoGutz-2.mdx")
    DestroyEffect(bj_lastCreatedEffect)
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\BloodEX-Special-2.mdx")
    DestroyEffect(bj_lastCreatedEffect)
endfunction

//===========================================================================
trigger gg_trg_Unburied_Death = CreateTrigger()

function InitTrig_Unburied_Death
    TriggerRegisterAnyUnitEventBJ(gg_trg_Unburied_Death, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Unburied_Death, Condition(function Trig_The_unburied_lower_Conditions))
    TriggerAddAction(gg_trg_Unburied_Death, function Trig_Unburied_Death_Actions)
endfunction
