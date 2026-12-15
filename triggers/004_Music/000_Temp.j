//===========================================================================
// Trigger: Temp
//===========================================================================
function Trig_Temp_Actions
    AddSpecialEffectTargetUnitBJ("head", GetTriggerUnit(), "Abilities\\Spells\\Orc\\Voodoo\\VoodooAuraTarget.mdl")
    udg_FireBomb[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = bj_lastCreatedEffect
    udg_FlameStrike_Lvl[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = GetUnitAbilityLevel(GetTriggerUnit(), 'A000')
    UnitRemoveAbility(GetTriggerUnit(), 'A000')
    UnitAddAbility(GetTriggerUnit(), 'A044')
    PolledWait(5.00)
    DestroyEffect(udg_FireBomb[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
    UnitRemoveAbility(GetTriggerUnit(), 'A044')
    UnitAddAbility(GetTriggerUnit(), 'A000')
    SetUnitAbilityLevel(GetTriggerUnit(), 'A000', udg_FlameStrike_Lvl[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
endfunction

//===========================================================================
trigger gg_trg_Temp = CreateTrigger()

