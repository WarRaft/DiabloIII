function Trig_Warstomp_Filter1 returns boolean
    return not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE) and IsUnitAliveBJ(GetFilterUnit()) and IsUnitEnemy(GetFilterUnit(), GetOwningPlayer(GetTriggerUnit()))
endfunction

//===========================================================================
// Trigger: Warstomp
//===========================================================================

function Trig_Warstomp_Actions
    group l__g1
    unit l__u1
    // This are spell effects. They don´t affect the knockback.
    PolledWait(0.20)
    udg_Sample_Point = GetUnitLoc(GetTriggerUnit())
    udg_Sample_Group = GetUnitsInRangeOfLocMatching(250.00, udg_Sample_Point, Condition(function Trig_Warstomp_Filter1))
    AddSpecialEffectLocBJ(udg_Sample_Point, "Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    //  
    // This are the applied actions of the 'Actions to apply' trigger. They are in a loop to affect more than one unit.
    l__g1 = CreateGroup()
    GroupAddGroup(udg_Sample_Group, l__g1)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        udg_KBA_Caster = GetTriggerUnit()
        udg_KBA_TargetUnit = l__u1
        udg_KBA_Level = GetUnitAbilityLevel(GetTriggerUnit(), GetSpellAbilityId())
        udg_KBA_StartingPosition = GetUnitLoc(GetTriggerUnit())
        udg_KBA_Speed = 5.00
        udg_KBA_DistancePerLevel = 60.00
        udg_KBA_SpecialEffects[1] = "Abilities\\Spells\\Human\\FlakCannons\\FlakTarget.mdl"
        udg_KBA_SpecialEffects[2] = "Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl"
        udg_KBA_DestroyTrees = false
        ConditionalTriggerExecute(gg_trg_Cast_A_Knockback)
    endloop
    DestroyGroup(l__g1)
    //  
    RemoveLocation (udg_Sample_Point)
    DestroyGroup (udg_Sample_Group)
endfunction

//===========================================================================
trigger gg_trg_Warstomp = CreateTrigger()

function InitTrig_Warstomp
    TriggerRegisterAnyUnitEventBJ(gg_trg_Warstomp, EVENT_PLAYER_UNIT_SPELL_CAST)
    TriggerAddCondition(gg_trg_Warstomp, Condition(function Trig_Ground_Stomp_Conditions))
    TriggerAddAction(gg_trg_Warstomp, function Trig_Warstomp_Actions)
endfunction
