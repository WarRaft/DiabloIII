function Trig_Seven_Sided_Strike_Filter1 returns boolean
    return GetOwningPlayer(GetFilterUnit()) == Player(11)
endfunction

function Trig_Seven_Sided_Strike_Filter2 returns boolean
    return GetOwningPlayer(GetFilterUnit()) == Player(10)
endfunction

//===========================================================================
// Trigger: Seven Sided Strike
//===========================================================================
function Trig_Seven_Sided_Strike_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'AHtb' ) )
endfunction

function Trig_Seven_Sided_Strike_Actions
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
    UnitAddAbility(GetTriggerUnit(), 'A04X')
    if GetUnitAbilityLevel(GetTriggerUnit(), 'AHtb') == 1 then
        udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = 2.00
    else
        if GetUnitAbilityLevel(GetTriggerUnit(), 'AHtb') == 2 then
            udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = 3.50
        else
            if GetUnitAbilityLevel(GetTriggerUnit(), 'AHtb') == 3 then
                udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = 5.00
            else
                if GetUnitAbilityLevel(GetTriggerUnit(), 'AHtb') == 4 then
                    udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = 6.50
                else
                    if GetUnitAbilityLevel(GetTriggerUnit(), 'AHtb') == 5 then
                        udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = 8.00
                    endif
                endif
            endif
        endif
    endif
    SetUnitInvulnerable(GetTriggerUnit(), true)
    SetUnitVertexColorBJ(GetTriggerUnit(), 100, 100, 100, 100.00)
    SetUnitAnimation(GetTriggerUnit(), "ATTACK - 2")
    CreateNUnitsAtLoc(1, 'n012', GetTriggerPlayer(), GetSpellTargetLoc(), bj_UNIT_FACING)
    udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = bj_lastCreatedUnit
    SetUnitPositionLoc(GetTriggerUnit(), OffsetLocation(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), 0, 0.00))
    PauseUnit(GetTriggerUnit(), true)
    SetUnitAnimation(GetTriggerUnit(), "ATTACK - 2")
    CreateNUnitsAtLocFacingLocBJ(1, 'n013', Player(PLAYER_NEUTRAL_PASSIVE), OffsetLocation(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), 0, 200.00), GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]))
    udg_SevenStrike_01[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = bj_lastCreatedUnit
    SetUnitVertexColorBJ(bj_lastCreatedUnit, 0.00, 0.00, 0.00, 20.00)
    TriggerSleepAction(0.20)
    UnitRemoveAbility(GetTriggerUnit(), 'A04X')
    SetUnitPositionLoc(udg_SevenStrike_01[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], OffsetLocation(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), 0, -200.00))
    SetUnitAnimation(udg_SevenStrike_01[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], "ATTACK - 2")
    l__g1 = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), Condition(function Trig_Seven_Sided_Strike_Filter1))
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        UnitDamageTarget(GetTriggerUnit(), l__u1, 10.00 * udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g1)
    l__g2 = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), Condition(function Trig_Seven_Sided_Strike_Filter2))
    loop
        l__u2 = FirstOfGroup(l__g2)
        exitwhen l__u2 == null
        GroupRemoveUnit(l__g2, l__u2)
        UnitDamageTarget(GetTriggerUnit(), l__u2, 10.00 * udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g2)
    CreateNUnitsAtLocFacingLocBJ(1, 'n013', Player(PLAYER_NEUTRAL_PASSIVE), OffsetLocation(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), -200.00, 0.00), GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]))
    udg_SevenStrike_02[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = bj_lastCreatedUnit
    SetUnitVertexColorBJ(bj_lastCreatedUnit, 0.00, 0.00, 0.00, 20.00)
    TriggerSleepAction(0.20)
    RemoveUnit(udg_SevenStrike_01[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
    SetUnitPositionLoc(udg_SevenStrike_02[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], OffsetLocation(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), 200.00, 0.00))
    SetUnitAnimation(udg_SevenStrike_02[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], "ATTACK - 2")
    l__g3 = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), Condition(function Trig_Seven_Sided_Strike_Filter1))
    loop
        l__u3 = FirstOfGroup(l__g3)
        exitwhen l__u3 == null
        GroupRemoveUnit(l__g3, l__u3)
        UnitDamageTarget(GetTriggerUnit(), l__u3, 10.00 * udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g3)
    l__g4 = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), Condition(function Trig_Seven_Sided_Strike_Filter2))
    loop
        l__u4 = FirstOfGroup(l__g4)
        exitwhen l__u4 == null
        GroupRemoveUnit(l__g4, l__u4)
        UnitDamageTarget(GetTriggerUnit(), l__u4, 10.00 * udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g4)
    CreateNUnitsAtLocFacingLocBJ(1, 'n013', Player(PLAYER_NEUTRAL_PASSIVE), OffsetLocation(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), 150.00, 150.00), GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]))
    udg_SevenStrike_03[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = bj_lastCreatedUnit
    SetUnitVertexColorBJ(bj_lastCreatedUnit, 0.00, 0.00, 0.00, 20.00)
    TriggerSleepAction(0.20)
    RemoveUnit(udg_SevenStrike_02[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
    SetUnitPositionLoc(udg_SevenStrike_03[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], OffsetLocation(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), -150.00, -150.00))
    SetUnitAnimation(udg_SevenStrike_03[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], "ATTACK - 2")
    l__g5 = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), Condition(function Trig_Seven_Sided_Strike_Filter1))
    loop
        l__u5 = FirstOfGroup(l__g5)
        exitwhen l__u5 == null
        GroupRemoveUnit(l__g5, l__u5)
        UnitDamageTarget(GetTriggerUnit(), l__u5, 10.00 * udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g5)
    l__g6 = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), Condition(function Trig_Seven_Sided_Strike_Filter2))
    loop
        l__u6 = FirstOfGroup(l__g6)
        exitwhen l__u6 == null
        GroupRemoveUnit(l__g6, l__u6)
        UnitDamageTarget(GetTriggerUnit(), l__u6, 10.00 * udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g6)
    CreateNUnitsAtLocFacingLocBJ(1, 'n013', Player(PLAYER_NEUTRAL_PASSIVE), OffsetLocation(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), -150.00, 150.00), GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]))
    udg_SevenStrike_04[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = bj_lastCreatedUnit
    SetUnitVertexColorBJ(bj_lastCreatedUnit, 0.00, 0.00, 0.00, 20.00)
    TriggerSleepAction(0.20)
    RemoveUnit(udg_SevenStrike_03[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
    SetUnitPositionLoc(udg_SevenStrike_04[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], OffsetLocation(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), 150.00, -150.00))
    SetUnitAnimation(udg_SevenStrike_04[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], "ATTACK - 2")
    l__g7 = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), Condition(function Trig_Seven_Sided_Strike_Filter1))
    loop
        l__u7 = FirstOfGroup(l__g7)
        exitwhen l__u7 == null
        GroupRemoveUnit(l__g7, l__u7)
        UnitDamageTarget(GetTriggerUnit(), l__u7, 10.00 * udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g7)
    l__g8 = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), Condition(function Trig_Seven_Sided_Strike_Filter2))
    loop
        l__u8 = FirstOfGroup(l__g8)
        exitwhen l__u8 == null
        GroupRemoveUnit(l__g8, l__u8)
        UnitDamageTarget(GetTriggerUnit(), l__u8, 10.00 * udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g8)
    CreateNUnitsAtLocFacingLocBJ(1, 'n013', Player(PLAYER_NEUTRAL_PASSIVE), OffsetLocation(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), 0, 200.00), GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]))
    udg_SevenStrike_05[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = bj_lastCreatedUnit
    SetUnitVertexColorBJ(bj_lastCreatedUnit, 0.00, 0.00, 0.00, 20.00)
    TriggerSleepAction(0.20)
    RemoveUnit(udg_SevenStrike_04[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
    SetUnitPositionLoc(udg_SevenStrike_05[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], OffsetLocation(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), -150.00, -150.00))
    SetUnitAnimation(udg_SevenStrike_05[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], "ATTACK - 2")
    l__g9 = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), Condition(function Trig_Seven_Sided_Strike_Filter1))
    loop
        l__u9 = FirstOfGroup(l__g9)
        exitwhen l__u9 == null
        GroupRemoveUnit(l__g9, l__u9)
        UnitDamageTarget(GetTriggerUnit(), l__u9, 10.00 * udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g9)
    l__g10 = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), Condition(function Trig_Seven_Sided_Strike_Filter2))
    loop
        l__u10 = FirstOfGroup(l__g10)
        exitwhen l__u10 == null
        GroupRemoveUnit(l__g10, l__u10)
        UnitDamageTarget(GetTriggerUnit(), l__u10, 10.00 * udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g10)
    CreateNUnitsAtLocFacingLocBJ(1, 'n013', Player(PLAYER_NEUTRAL_PASSIVE), OffsetLocation(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), -150.00, 200.00), GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]))
    udg_SevenStrike_06[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = bj_lastCreatedUnit
    SetUnitVertexColorBJ(bj_lastCreatedUnit, 0.00, 0.00, 0.00, 20.00)
    TriggerSleepAction(0.20)
    RemoveUnit(udg_SevenStrike_05[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
    SetUnitPositionLoc(udg_SevenStrike_06[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], OffsetLocation(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), 150.00, 150.00))
    SetUnitAnimation(udg_SevenStrike_06[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], "ATTACK - 2")
    l__g11 = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), Condition(function Trig_Seven_Sided_Strike_Filter1))
    loop
        l__u11 = FirstOfGroup(l__g11)
        exitwhen l__u11 == null
        GroupRemoveUnit(l__g11, l__u11)
        UnitDamageTarget(GetTriggerUnit(), l__u11, 10.00 * udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g11)
    l__g12 = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), Condition(function Trig_Seven_Sided_Strike_Filter2))
    loop
        l__u12 = FirstOfGroup(l__g12)
        exitwhen l__u12 == null
        GroupRemoveUnit(l__g12, l__u12)
        UnitDamageTarget(GetTriggerUnit(), l__u12, 10.00 * udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g12)
    CreateNUnitsAtLocFacingLocBJ(1, 'n013', Player(PLAYER_NEUTRAL_PASSIVE), OffsetLocation(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), 0, 0.00), GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]))
    udg_SevenStrike_07[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = bj_lastCreatedUnit
    SetUnitVertexColorBJ(bj_lastCreatedUnit, 0.00, 0.00, 0.00, 20.00)
    TriggerSleepAction(0.20)
    RemoveUnit(udg_SevenStrike_06[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
    SetUnitAnimation(udg_SevenStrike_07[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], "ATTACK ALTERNATIVE")
    CameraSetEQNoiseForPlayer(GetOwningPlayer(GetTriggerUnit()), 5.00)
    AddSpecialEffectLocBJ(GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), "Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    l__g13 = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), Condition(function Trig_Seven_Sided_Strike_Filter1))
    loop
        l__u13 = FirstOfGroup(l__g13)
        exitwhen l__u13 == null
        GroupRemoveUnit(l__g13, l__u13)
        UnitDamageTarget(GetTriggerUnit(), l__u13, 10.00 * udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g13)
    l__g14 = GetUnitsInRangeOfLocMatching(300.00, GetUnitLoc(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))]), Condition(function Trig_Seven_Sided_Strike_Filter2))
    loop
        l__u14 = FirstOfGroup(l__g14)
        exitwhen l__u14 == null
        GroupRemoveUnit(l__g14, l__u14)
        UnitDamageTarget(GetTriggerUnit(), l__u14, 10.00 * udg_Damage[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))], true, false, ATTACK_TYPE_HERO, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endloop
    DestroyGroup(l__g14)
    TriggerSleepAction(0.20)
    PauseUnit(GetTriggerUnit(), false)
    CameraClearNoiseForPlayer(GetOwningPlayer(GetTriggerUnit()))
    SetUnitVertexColorBJ(GetTriggerUnit(), 100.00, 100.00, 100.00, 0.00)
    RemoveUnit(udg_SevenStrike_07[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
    RemoveUnit(udg_Seven_Strike[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
    SetUnitInvulnerable(GetTriggerUnit(), false)
endfunction

//===========================================================================
trigger gg_trg_Seven_Sided_Strike = CreateTrigger()

function InitTrig_Seven_Sided_Strike
    TriggerRegisterAnyUnitEventBJ(gg_trg_Seven_Sided_Strike, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Seven_Sided_Strike, Condition(function Trig_Seven_Sided_Strike_Conditions))
    TriggerAddAction(gg_trg_Seven_Sided_Strike, function Trig_Seven_Sided_Strike_Actions)
endfunction
