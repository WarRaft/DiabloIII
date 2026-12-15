//===========================================================================
// Trigger: Trap 03
//===========================================================================

function Trig_Trap_03_Actions
    group l__g1
    unit l__u1
    DisableTrigger(GetTriggeringTrigger())
    udg_FireRegion = gg_rct_Region_216
    AddSpecialEffectLocBJ(GetRectCenter(udg_FireRegion), "Doodads\\Cinematic\\CavernDust\\CavernDust.mdl")
    udg_RainOfFire = bj_lastCreatedEffect
    TriggerSleepAction(1.00)
    AddSpecialEffectLocBJ(GetRectCenter(udg_FireRegion), "Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl")
    udg_rock_slide = bj_lastCreatedEffect
    l__g1 = GetUnitsInRangeOfLocMatching(250.00, OffsetLocation(GetRectCenter(udg_FireRegion), 0, 0), null)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        SetUnitLifeBJ(l__u1, GetUnitStateSwap(UNIT_STATE_LIFE, l__u1) - 200.00)
    endloop
    DestroyGroup(l__g1)
    TriggerSleepAction(1.00)
    DestroyEffect(udg_RainOfFire)
    DestroyEffect(udg_rock_slide)
endfunction

//===========================================================================
trigger gg_trg_Trap_03 = CreateTrigger()

function InitTrig_Trap_03
    TriggerRegisterEnterRectSimple(gg_trg_Trap_03, gg_rct_Region_216)
    TriggerAddCondition(gg_trg_Trap_03, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_Trap_03, function Trig_Trap_03_Actions)
endfunction
