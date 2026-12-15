//===========================================================================
// Trigger: Grotesque Death
//===========================================================================

function Trig_Grotesque_Death_Actions
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\BigBloodEX-NoSplat-NoGutz-2.mdx")
    DestroyEffect(bj_lastCreatedEffect)
    udg_SFX_Variables[0] = bj_lastCreatedEffect
    PolledWait(2)
    DestroyEffect(udg_SFX_Variables[0])
endfunction

//===========================================================================
trigger gg_trg_Grotesque_Death = CreateTrigger()

function InitTrig_Grotesque_Death
    TriggerRegisterAnyUnitEventBJ(gg_trg_Grotesque_Death, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Grotesque_Death, Condition(function Trig_Grotesque_Conditions))
    TriggerAddAction(gg_trg_Grotesque_Death, function Trig_Grotesque_Death_Actions)
endfunction
