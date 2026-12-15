function Trig_SK_Inferno_1_Filter1 returns boolean
    return GetOwningPlayer(GetFilterUnit()) != Player(10) and GetOwningPlayer(GetFilterUnit()) != Player(11)
endfunction

//===========================================================================
// Trigger: SK Inferno 1
//===========================================================================
function Trig_SK_Inferno_1_Conditions returns boolean
    return not ( not ( GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) <= 16000.00 * udg_Boss_HP * 0.70 ) )
endfunction

function Trig_SK_Inferno_1_Actions
    group l__g1
    unit l__u1
    group l__g2
    unit l__u2
    group l__g3
    unit l__u3
    group l__g4
    unit l__u4
    group l__g5
    unit l__u5
    group l__g6
    unit l__u6
    group l__g7
    unit l__u7
    group l__g8
    unit l__u8
    group l__g9
    unit l__u9
    group l__g10
    unit l__u10
    group l__g11
    unit l__u11
    group l__g12
    unit l__u12
    group l__g13
    unit l__u13
    group l__g14
    unit l__u14
    group l__g15
    unit l__u15
    group l__g16
    unit l__u16
    group l__g17
    unit l__u17
    group l__g18
    unit l__u18
    group l__g19
    unit l__u19
    DisableTrigger(GetTriggeringTrigger())
    DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "TRIGSTR_235")
    PauseUnit(gg_unit_n002_0047, true)
    SetUnitAnimation(gg_unit_n002_0047, "stand channel")
    TriggerSleepAction(1.00)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_13), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[0] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_13), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g1 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g1)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        UnitDamageTarget(GetTriggerUnit(), l__u1, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g1)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[1] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g2 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g2)
    loop
        l__u2 = FirstOfGroup(l__g2)
        exitwhen l__u2 == null
        GroupRemoveUnit(l__g2, l__u2)
        UnitDamageTarget(GetTriggerUnit(), l__u2, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g2)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_023), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[2] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Rect_023), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g3 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g3)
    loop
        l__u3 = FirstOfGroup(l__g3)
        exitwhen l__u3 == null
        GroupRemoveUnit(l__g3, l__u3)
        UnitDamageTarget(GetTriggerUnit(), l__u3, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g3)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[3] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g4 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g4)
    loop
        l__u4 = FirstOfGroup(l__g4)
        exitwhen l__u4 == null
        GroupRemoveUnit(l__g4, l__u4)
        UnitDamageTarget(GetTriggerUnit(), l__u4, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g4)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_2), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[4] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_2), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g5 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g5)
    loop
        l__u5 = FirstOfGroup(l__g5)
        exitwhen l__u5 == null
        GroupRemoveUnit(l__g5, l__u5)
        UnitDamageTarget(GetTriggerUnit(), l__u5, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g5)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_14), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[5] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_14), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g6 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g6)
    loop
        l__u6 = FirstOfGroup(l__g6)
        exitwhen l__u6 == null
        GroupRemoveUnit(l__g6, l__u6)
        UnitDamageTarget(GetTriggerUnit(), l__u6, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g6)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_3), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[6] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_3), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g7 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g7)
    loop
        l__u7 = FirstOfGroup(l__g7)
        exitwhen l__u7 == null
        GroupRemoveUnit(l__g7, l__u7)
        UnitDamageTarget(GetTriggerUnit(), l__u7, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g7)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_5), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[7] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_5), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g8 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g8)
    loop
        l__u8 = FirstOfGroup(l__g8)
        exitwhen l__u8 == null
        GroupRemoveUnit(l__g8, l__u8)
        UnitDamageTarget(GetTriggerUnit(), l__u8, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g8)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_15), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[8] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_15), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g9 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g9)
    loop
        l__u9 = FirstOfGroup(l__g9)
        exitwhen l__u9 == null
        GroupRemoveUnit(l__g9, l__u9)
        UnitDamageTarget(GetTriggerUnit(), l__u9, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g9)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_4), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[9] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_4), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g10 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g10)
    loop
        l__u10 = FirstOfGroup(l__g10)
        exitwhen l__u10 == null
        GroupRemoveUnit(l__g10, l__u10)
        UnitDamageTarget(GetTriggerUnit(), l__u10, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g10)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_12), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[10] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_12), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g11 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g11)
    loop
        l__u11 = FirstOfGroup(l__g11)
        exitwhen l__u11 == null
        GroupRemoveUnit(l__g11, l__u11)
        UnitDamageTarget(GetTriggerUnit(), l__u11, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g11)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_6), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[11] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_6), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g12 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g12)
    loop
        l__u12 = FirstOfGroup(l__g12)
        exitwhen l__u12 == null
        GroupRemoveUnit(l__g12, l__u12)
        UnitDamageTarget(GetTriggerUnit(), l__u12, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g12)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_7), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[12] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_7), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g13 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g13)
    loop
        l__u13 = FirstOfGroup(l__g13)
        exitwhen l__u13 == null
        GroupRemoveUnit(l__g13, l__u13)
        UnitDamageTarget(GetTriggerUnit(), l__u13, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g13)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_8), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[13] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_8), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g14 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g14)
    loop
        l__u14 = FirstOfGroup(l__g14)
        exitwhen l__u14 == null
        GroupRemoveUnit(l__g14, l__u14)
        UnitDamageTarget(GetTriggerUnit(), l__u14, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g14)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_9), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[14] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_9), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g15 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g15)
    loop
        l__u15 = FirstOfGroup(l__g15)
        exitwhen l__u15 == null
        GroupRemoveUnit(l__g15, l__u15)
        UnitDamageTarget(GetTriggerUnit(), l__u15, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g15)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_11), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[15] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_11), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g16 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g16)
    loop
        l__u16 = FirstOfGroup(l__g16)
        exitwhen l__u16 == null
        GroupRemoveUnit(l__g16, l__u16)
        UnitDamageTarget(GetTriggerUnit(), l__u16, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g16)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_022), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[16] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Rect_022), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g17 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g17)
    loop
        l__u17 = FirstOfGroup(l__g17)
        exitwhen l__u17 == null
        GroupRemoveUnit(l__g17, l__u17)
        UnitDamageTarget(GetTriggerUnit(), l__u17, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g17)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_10), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[17] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_10), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g18 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g18)
    loop
        l__u18 = FirstOfGroup(l__g18)
        exitwhen l__u18 == null
        GroupRemoveUnit(l__g18, l__u18)
        UnitDamageTarget(GetTriggerUnit(), l__u18, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g18)
    DestroyGroup (udg_BossDamageGroup[0])
    TriggerSleepAction(0.10)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Region_032_Copy_16), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
    udg_SK_Inferno[18] = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(300.00, GetRectCenter(gg_rct_Region_032_Copy_16), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g19 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g19)
    loop
        l__u19 = FirstOfGroup(l__g19)
        exitwhen l__u19 == null
        GroupRemoveUnit(l__g19, l__u19)
        UnitDamageTarget(GetTriggerUnit(), l__u19, 150.00, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g19)
    DestroyGroup (udg_BossDamageGroup[0])
    PauseUnit(gg_unit_n002_0047, false)
    TriggerSleepAction(4.00)
    bj_forLoopAIndex = 0
    bj_forLoopAIndexEnd = 18
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        DestroyEffect(udg_SK_Inferno[bj_forLoopAIndex])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

//===========================================================================
trigger gg_trg_SK_Inferno_1 = CreateTrigger()

function InitTrig_SK_Inferno_1
    TriggerRegisterUnitEvent(gg_trg_SK_Inferno_1, gg_unit_n002_0047, EVENT_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_SK_Inferno_1, Condition(function Trig_SK_Inferno_1_Conditions))
    TriggerAddAction(gg_trg_SK_Inferno_1, function Trig_SK_Inferno_1_Actions)
endfunction
