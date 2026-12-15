function Trig_SH_Cast_Filter1 returns boolean
    return IsPlayerEnemy(GetOwningPlayer(GetFilterUnit()), GetOwningPlayer(GetSpellAbilityUnit())) and IsUnitAliveBJ(GetFilterUnit()) and IsUnitType(GetFilterUnit(), UNIT_TYPE_UNDEAD)
endfunction

//===========================================================================
// Trigger: SH Cast
// SH_Area = base area of the spell effect
// SH_Area_Increasement = area increasement of the spell per level, including level 1
// -----------------------------------------------------------------
// SH_Damage = base damage dealt to targets
// SH_Damage_Increasement = damage dealt increasement per level, including level 1
// -----------------------------------------------------------------
// SH_ManaBoost = base procent of the targets full health restored in mana to the witch docter with each kill 
// SH_ManaBoost_Increasement = procent additional mana restored per level, including level 1
// -----------------------------------------------------------------
// SH_HealthBoost = base procent of the targets full health restored in health to the witch docter with each kill 
// SH_HealthBoost_Increasement = procent additional health restored per level, including level 1
//===========================================================================
function Trig_SH_Cast_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A01O' ) )
endfunction

function Trig_SH_Cast_Actions
    group l__g1
    unit l__u1
    udg_SH_Area = 150.00
    udg_SH_Area_Increasement = 50.00
    udg_SH_Damage = 0.00
    udg_SH_Damage_Increasement = 80.00
    udg_SH_ManaBoost = 0.15
    udg_SH_ManaBoost_Increasement = 0.10
    udg_SH_HealthBoost = 0.15
    udg_SH_HealthBoost_Increasement = 0.10
    udg_SH_loc[2] = GetUnitLoc(GetSpellAbilityUnit())
    udg_SH_Group = GetUnitsInRangeOfLocMatching(udg_SH_Area + udg_SH_Area_Increasement * I2R(GetUnitAbilityLevel(GetSpellAbilityUnit(), 'A01G')), udg_SH_loc[2], Condition(function Trig_SH_Cast_Filter1))
    l__g1 = CreateGroup()
    GroupAddGroup(udg_SH_Group, l__g1)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        udg_SH_loc[1] = GetUnitLoc(l__u1)
        AddSpecialEffectLocBJ(udg_SH_loc[1], "SoulHarvest2.mdx")
        RemoveLocation(udg_SH_loc[1])
        if GetUnitStateSwap(UNIT_STATE_LIFE, l__u1) <= udg_SH_Damage + udg_SH_Damage_Increasement * I2R(GetUnitAbilityLevel(GetSpellAbilityUnit(), 'A01G')) then
            ConditionalTriggerExecute(gg_trg_SH_Effect)
            SetUnitLifeBJ(GetSpellAbilityUnit(), GetUnitState(GetSpellAbilityUnit(), UNIT_STATE_LIFE) + ( udg_SH_HealthBoost + udg_SH_HealthBoost_Increasement * I2R(GetUnitAbilityLevel(GetSpellAbilityUnit(), 'A000')) ) * GetUnitStateSwap(UNIT_STATE_MAX_LIFE, l__u1))
            SetUnitManaBJ(GetSpellAbilityUnit(), GetUnitState(GetSpellAbilityUnit(), UNIT_STATE_MANA) + ( udg_SH_ManaBoost + udg_SH_ManaBoost_Increasement * I2R(GetUnitAbilityLevel(GetSpellAbilityUnit(), 'A000')) ))
            KillUnit(l__u1)
        endif
        UnitDamageTarget(GetSpellAbilityUnit(), l__u1, udg_SH_Damage + udg_SH_Damage_Increasement * I2R(GetUnitAbilityLevel(GetSpellAbilityUnit(), 'A000')), true, false, ATTACK_TYPE_MAGIC, DAMAGE_TYPE_DEATH, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g1)
    RemoveLocation(udg_SH_loc[2])
    DestroyGroup(udg_SH_Group)
endfunction

//===========================================================================
trigger gg_trg_SH_Cast = CreateTrigger()

function InitTrig_SH_Cast
    TriggerRegisterAnyUnitEventBJ(gg_trg_SH_Cast, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_SH_Cast, Condition(function Trig_SH_Cast_Conditions))
    TriggerAddAction(gg_trg_SH_Cast, function Trig_SH_Cast_Actions)
endfunction
