

//===========================================================================
// Trigger: Hundred Fists
//===========================================================================
function Trig_Hundred_Fists_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A051' ) )
endfunction

function Trig_Hundred_Fists_Actions
    group l__g1
    unit l__u1
    group l__g2
    unit l__u2
    if GetUnitAbilityLevel(GetTriggerUnit(), 'A051') == 1 then
        udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = 30.00
    else
        if GetUnitAbilityLevel(GetTriggerUnit(), 'A051') == 2 then
            udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = 50.00
        else
            if GetUnitAbilityLevel(GetTriggerUnit(), 'A051') == 3 then
                udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = 70.00
            else
                if GetUnitAbilityLevel(GetTriggerUnit(), 'A051') == 4 then
                    udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = 90.00
                else
                    if GetUnitAbilityLevel(GetTriggerUnit(), 'A051') == 5 then
                        udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = 110.00
                    endif
                endif
            endif
        endif
    endif
    SetUnitAnimation(GetTriggerUnit(), "ATTACK ALTERNATE")
    AddSpecialEffectTargetUnitBJ("chest", GetTriggerUnit(), "Abilities\\Spells\\Human\\Slow\\SlowCaster.mdl")
    udg_FistSFX[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = bj_lastCreatedEffect
    UnitAddAbility(GetTriggerUnit(), 'A04X')
    TriggerSleepAction(0.50)
    SetUnitPositionLoc(GetTriggerUnit(), GetUnitLoc(GetSpellTargetUnit()))
    DestroyEffect(udg_FistSFX[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
    AddSpecialEffectTargetUnitBJ("chest", GetTriggerUnit(), "Abilities\\Spells\\Undead\\ReplenishHealth\\ReplenishHealthCasterOverhead.mdl")
    udg_FistSFX[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = bj_lastCreatedEffect
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "Abilities\\Spells\\Other\\HowlOfTerror\\HowlCaster.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    CameraSetEQNoiseForPlayer(GetOwningPlayer(GetTriggerUnit()), 5.00)
    l__g1 = GetUnitsInRangeOfLocMatching(200.00, GetUnitLoc(GetTriggerUnit()), Condition(function Trig_Seven_Sided_Strike_Filter1))
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        UnitDamageTarget(GetTriggerUnit(), l__u1, udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g1)
    l__g2 = GetUnitsInRangeOfLocMatching(200.00, GetUnitLoc(GetTriggerUnit()), Condition(function Trig_Seven_Sided_Strike_Filter2))
    loop
        l__u2 = FirstOfGroup(l__g2)
        exitwhen l__u2 == null
        GroupRemoveUnit(l__g2, l__u2)
        UnitDamageTarget(GetTriggerUnit(), l__u2, udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g2)
    TriggerSleepAction(1.00)
    UnitRemoveAbility(GetTriggerUnit(), 'A04X')
    DestroyEffect(udg_FistSFX[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
    CameraClearNoiseForPlayer(GetOwningPlayer(GetTriggerUnit()))
endfunction

//===========================================================================
trigger gg_trg_Hundred_Fists = CreateTrigger()

function InitTrig_Hundred_Fists
    TriggerRegisterAnyUnitEventBJ(gg_trg_Hundred_Fists, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Hundred_Fists, Condition(function Trig_Hundred_Fists_Conditions))
    TriggerAddAction(gg_trg_Hundred_Fists, function Trig_Hundred_Fists_Actions)
endfunction
