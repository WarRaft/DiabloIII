//===========================================================================
// Trigger: Zombie Jeremiah
//===========================================================================
function Trig_Zombie_Jeremiah_Actions
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\BigBloodEX-NoSplat-NoGutz-2.mdx")
    DestroyEffect(bj_lastCreatedEffect)
    ModifyGateBJ(bj_GATEOPERATION_OPEN, gg_dest_YTce_5112)
endfunction

//===========================================================================
trigger gg_trg_Zombie_Jeremiah = CreateTrigger()

function InitTrig_Zombie_Jeremiah
    TriggerRegisterUnitEvent(gg_trg_Zombie_Jeremiah, gg_unit_n003_0099, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_Zombie_Jeremiah, function Trig_Zombie_Jeremiah_Actions)
endfunction
