

//===========================================================================
// Trigger: Fire Bomb
//===========================================================================
function Trig_Fire_Bomb_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'ANab' ) )
endfunction

function Trig_Fire_Bomb_Actions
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
    group l__g20
    unit l__u20
    group l__g21
    unit l__u21
    group l__g22
    unit l__u22
    group l__g23
    unit l__u23
    group l__g24
    unit l__u24
    group l__g25
    unit l__u25
    group l__g26
    unit l__u26
    group l__g27
    unit l__u27
    group l__g28
    unit l__u28
    group l__g29
    unit l__u29
    group l__g30
    unit l__u30
    group l__g31
    unit l__u31
    group l__g32
    unit l__u32
    group l__g33
    unit l__u33
    group l__g34
    unit l__u34
    group l__g35
    unit l__u35
    group l__g36
    unit l__u36
    group l__g37
    unit l__u37
    group l__g38
    unit l__u38
    group l__g39
    unit l__u39
    group l__g40
    unit l__u40
    group l__g41
    unit l__u41
    group l__g42
    unit l__u42
    group l__g43
    unit l__u43
    group l__g44
    unit l__u44
    group l__g45
    unit l__u45
    group l__g46
    unit l__u46
    group l__g47
    unit l__u47
    group l__g48
    unit l__u48
    if GetOwningPlayer(GetTriggerUnit()) == Player(0) then
        AddSpecialEffectLocBJ(GetSpellTargetLoc(), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
        udg_FireBomb[0] = bj_lastCreatedEffect
        CreateNUnitsAtLoc(1, 'h000', Player(PLAYER_NEUTRAL_PASSIVE), GetSpellTargetLoc(), bj_UNIT_FACING)
        udg_FireBomb_Unit[0] = bj_lastCreatedUnit
        ShowUnit(udg_FireBomb_Unit[0], false)
        TriggerSleepAction(1.00)
        udg_FireBomb_Level = GetUnitAbilityLevel(GetTriggerUnit(), 'ANab')
        if udg_FireBomb_Level == 1 then
            l__g1 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u1 = FirstOfGroup(l__g1)
                exitwhen l__u1 == null
                GroupRemoveUnit(l__g1, l__u1)
                SetUnitLifeBJ(l__u1, GetUnitStateSwap(UNIT_STATE_LIFE, l__u1) - 75.00)
            endloop
            DestroyGroup(l__g1)
            l__g2 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u2 = FirstOfGroup(l__g2)
                exitwhen l__u2 == null
                GroupRemoveUnit(l__g2, l__u2)
                SetUnitLifeBJ(l__u2, GetUnitStateSwap(UNIT_STATE_LIFE, l__u2) - 75.00)
            endloop
            DestroyGroup(l__g2)
        endif
        if udg_FireBomb_Level == 2 then
            l__g3 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u3 = FirstOfGroup(l__g3)
                exitwhen l__u3 == null
                GroupRemoveUnit(l__g3, l__u3)
                SetUnitLifeBJ(l__u3, GetUnitStateSwap(UNIT_STATE_LIFE, l__u3) - 125.00)
            endloop
            DestroyGroup(l__g3)
            l__g4 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u4 = FirstOfGroup(l__g4)
                exitwhen l__u4 == null
                GroupRemoveUnit(l__g4, l__u4)
                SetUnitLifeBJ(l__u4, GetUnitStateSwap(UNIT_STATE_LIFE, l__u4) - 125.00)
            endloop
            DestroyGroup(l__g4)
        endif
        if udg_FireBomb_Level == 3 then
            l__g5 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u5 = FirstOfGroup(l__g5)
                exitwhen l__u5 == null
                GroupRemoveUnit(l__g5, l__u5)
                SetUnitLifeBJ(l__u5, GetUnitStateSwap(UNIT_STATE_LIFE, l__u5) - 175.00)
            endloop
            DestroyGroup(l__g5)
            l__g6 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u6 = FirstOfGroup(l__g6)
                exitwhen l__u6 == null
                GroupRemoveUnit(l__g6, l__u6)
                SetUnitLifeBJ(l__u6, GetUnitStateSwap(UNIT_STATE_LIFE, l__u6) - 175.00)
            endloop
            DestroyGroup(l__g6)
        endif
        if udg_FireBomb_Level == 1 then
            l__g7 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u7 = FirstOfGroup(l__g7)
                exitwhen l__u7 == null
                GroupRemoveUnit(l__g7, l__u7)
                SetUnitLifeBJ(l__u7, GetUnitStateSwap(UNIT_STATE_LIFE, l__u7) - 225.00)
            endloop
            DestroyGroup(l__g7)
            l__g8 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u8 = FirstOfGroup(l__g8)
                exitwhen l__u8 == null
                GroupRemoveUnit(l__g8, l__u8)
                SetUnitLifeBJ(l__u8, GetUnitStateSwap(UNIT_STATE_LIFE, l__u8) - 225.00)
            endloop
            DestroyGroup(l__g8)
        endif
        ShowUnitShow(udg_FireBomb_Unit[0])
        KillUnit(udg_FireBomb_Unit[0])
        PolledWait(5.00)
        DestroyEffect(udg_FireBomb[0])
    else
        DoNothing()
    endif
    if GetOwningPlayer(GetTriggerUnit()) == Player(1) then
        AddSpecialEffectLocBJ(GetSpellTargetLoc(), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
        udg_FireBomb[1] = bj_lastCreatedEffect
        CreateNUnitsAtLoc(1, 'h000', Player(PLAYER_NEUTRAL_PASSIVE), GetSpellTargetLoc(), bj_UNIT_FACING)
        udg_FireBomb_Unit[1] = bj_lastCreatedUnit
        ShowUnit(udg_FireBomb_Unit[1], false)
        TriggerSleepAction(1.00)
        udg_FireBomb_Level = GetUnitAbilityLevel(GetTriggerUnit(), 'ANab')
        if udg_FireBomb_Level == 1 then
            l__g9 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u9 = FirstOfGroup(l__g9)
                exitwhen l__u9 == null
                GroupRemoveUnit(l__g9, l__u9)
                SetUnitLifeBJ(l__u9, GetUnitStateSwap(UNIT_STATE_LIFE, l__u9) - 75.00)
            endloop
            DestroyGroup(l__g9)
            l__g10 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u10 = FirstOfGroup(l__g10)
                exitwhen l__u10 == null
                GroupRemoveUnit(l__g10, l__u10)
                SetUnitLifeBJ(l__u10, GetUnitStateSwap(UNIT_STATE_LIFE, l__u10) - 75.00)
            endloop
            DestroyGroup(l__g10)
        endif
        if udg_FireBomb_Level == 2 then
            l__g11 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u11 = FirstOfGroup(l__g11)
                exitwhen l__u11 == null
                GroupRemoveUnit(l__g11, l__u11)
                SetUnitLifeBJ(l__u11, GetUnitStateSwap(UNIT_STATE_LIFE, l__u11) - 125.00)
            endloop
            DestroyGroup(l__g11)
            l__g12 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u12 = FirstOfGroup(l__g12)
                exitwhen l__u12 == null
                GroupRemoveUnit(l__g12, l__u12)
                SetUnitLifeBJ(l__u12, GetUnitStateSwap(UNIT_STATE_LIFE, l__u12) - 125.00)
            endloop
            DestroyGroup(l__g12)
        endif
        if udg_FireBomb_Level == 3 then
            l__g13 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u13 = FirstOfGroup(l__g13)
                exitwhen l__u13 == null
                GroupRemoveUnit(l__g13, l__u13)
                SetUnitLifeBJ(l__u13, GetUnitStateSwap(UNIT_STATE_LIFE, l__u13) - 175.00)
            endloop
            DestroyGroup(l__g13)
            l__g14 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u14 = FirstOfGroup(l__g14)
                exitwhen l__u14 == null
                GroupRemoveUnit(l__g14, l__u14)
                SetUnitLifeBJ(l__u14, GetUnitStateSwap(UNIT_STATE_LIFE, l__u14) - 175.00)
            endloop
            DestroyGroup(l__g14)
        endif
        if udg_FireBomb_Level == 1 then
            l__g15 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u15 = FirstOfGroup(l__g15)
                exitwhen l__u15 == null
                GroupRemoveUnit(l__g15, l__u15)
                SetUnitLifeBJ(l__u15, GetUnitStateSwap(UNIT_STATE_LIFE, l__u15) - 225.00)
            endloop
            DestroyGroup(l__g15)
            l__g16 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u16 = FirstOfGroup(l__g16)
                exitwhen l__u16 == null
                GroupRemoveUnit(l__g16, l__u16)
                SetUnitLifeBJ(l__u16, GetUnitStateSwap(UNIT_STATE_LIFE, l__u16) - 225.00)
            endloop
            DestroyGroup(l__g16)
        endif
        ShowUnitShow(udg_FireBomb_Unit[1])
        KillUnit(udg_FireBomb_Unit[1])
        PolledWait(5.00)
        DestroyEffect(udg_FireBomb[1])
    else
        DoNothing()
    endif
    if GetOwningPlayer(GetTriggerUnit()) == Player(2) then
        AddSpecialEffectLocBJ(GetSpellTargetLoc(), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
        udg_FireBomb[2] = bj_lastCreatedEffect
        CreateNUnitsAtLoc(1, 'h000', Player(PLAYER_NEUTRAL_PASSIVE), GetSpellTargetLoc(), bj_UNIT_FACING)
        udg_FireBomb_Unit[2] = bj_lastCreatedUnit
        ShowUnit(udg_FireBomb_Unit[2], false)
        TriggerSleepAction(1.00)
        udg_FireBomb_Level = GetUnitAbilityLevel(GetTriggerUnit(), 'ANab')
        if udg_FireBomb_Level == 1 then
            l__g17 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u17 = FirstOfGroup(l__g17)
                exitwhen l__u17 == null
                GroupRemoveUnit(l__g17, l__u17)
                SetUnitLifeBJ(l__u17, GetUnitStateSwap(UNIT_STATE_LIFE, l__u17) - 75.00)
            endloop
            DestroyGroup(l__g17)
            l__g18 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u18 = FirstOfGroup(l__g18)
                exitwhen l__u18 == null
                GroupRemoveUnit(l__g18, l__u18)
                SetUnitLifeBJ(l__u18, GetUnitStateSwap(UNIT_STATE_LIFE, l__u18) - 75.00)
            endloop
            DestroyGroup(l__g18)
        endif
        if udg_FireBomb_Level == 2 then
            l__g19 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u19 = FirstOfGroup(l__g19)
                exitwhen l__u19 == null
                GroupRemoveUnit(l__g19, l__u19)
                SetUnitLifeBJ(l__u19, GetUnitStateSwap(UNIT_STATE_LIFE, l__u19) - 125.00)
            endloop
            DestroyGroup(l__g19)
            l__g20 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u20 = FirstOfGroup(l__g20)
                exitwhen l__u20 == null
                GroupRemoveUnit(l__g20, l__u20)
                SetUnitLifeBJ(l__u20, GetUnitStateSwap(UNIT_STATE_LIFE, l__u20) - 125.00)
            endloop
            DestroyGroup(l__g20)
        endif
        if udg_FireBomb_Level == 3 then
            l__g21 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u21 = FirstOfGroup(l__g21)
                exitwhen l__u21 == null
                GroupRemoveUnit(l__g21, l__u21)
                SetUnitLifeBJ(l__u21, GetUnitStateSwap(UNIT_STATE_LIFE, l__u21) - 175.00)
            endloop
            DestroyGroup(l__g21)
            l__g22 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u22 = FirstOfGroup(l__g22)
                exitwhen l__u22 == null
                GroupRemoveUnit(l__g22, l__u22)
                SetUnitLifeBJ(l__u22, GetUnitStateSwap(UNIT_STATE_LIFE, l__u22) - 175.00)
            endloop
            DestroyGroup(l__g22)
        endif
        if udg_FireBomb_Level == 1 then
            l__g23 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u23 = FirstOfGroup(l__g23)
                exitwhen l__u23 == null
                GroupRemoveUnit(l__g23, l__u23)
                SetUnitLifeBJ(l__u23, GetUnitStateSwap(UNIT_STATE_LIFE, l__u23) - 225.00)
            endloop
            DestroyGroup(l__g23)
            l__g24 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u24 = FirstOfGroup(l__g24)
                exitwhen l__u24 == null
                GroupRemoveUnit(l__g24, l__u24)
                SetUnitLifeBJ(l__u24, GetUnitStateSwap(UNIT_STATE_LIFE, l__u24) - 225.00)
            endloop
            DestroyGroup(l__g24)
        endif
        ShowUnitShow(udg_FireBomb_Unit[2])
        KillUnit(udg_FireBomb_Unit[2])
        PolledWait(5.00)
        DestroyEffect(udg_FireBomb[2])
    else
        DoNothing()
    endif
    if GetOwningPlayer(GetTriggerUnit()) == Player(3) then
        AddSpecialEffectLocBJ(GetSpellTargetLoc(), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
        udg_FireBomb[3] = bj_lastCreatedEffect
        CreateNUnitsAtLoc(1, 'h000', Player(PLAYER_NEUTRAL_PASSIVE), GetSpellTargetLoc(), bj_UNIT_FACING)
        udg_FireBomb_Unit[3] = bj_lastCreatedUnit
        ShowUnit(udg_FireBomb_Unit[3], false)
        TriggerSleepAction(1.00)
        udg_FireBomb_Level = GetUnitAbilityLevel(GetTriggerUnit(), 'ANab')
        if udg_FireBomb_Level == 1 then
            l__g25 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u25 = FirstOfGroup(l__g25)
                exitwhen l__u25 == null
                GroupRemoveUnit(l__g25, l__u25)
                SetUnitLifeBJ(l__u25, GetUnitStateSwap(UNIT_STATE_LIFE, l__u25) - 75.00)
            endloop
            DestroyGroup(l__g25)
            l__g26 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u26 = FirstOfGroup(l__g26)
                exitwhen l__u26 == null
                GroupRemoveUnit(l__g26, l__u26)
                SetUnitLifeBJ(l__u26, GetUnitStateSwap(UNIT_STATE_LIFE, l__u26) - 75.00)
            endloop
            DestroyGroup(l__g26)
        endif
        if udg_FireBomb_Level == 2 then
            l__g27 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u27 = FirstOfGroup(l__g27)
                exitwhen l__u27 == null
                GroupRemoveUnit(l__g27, l__u27)
                SetUnitLifeBJ(l__u27, GetUnitStateSwap(UNIT_STATE_LIFE, l__u27) - 125.00)
            endloop
            DestroyGroup(l__g27)
            l__g28 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u28 = FirstOfGroup(l__g28)
                exitwhen l__u28 == null
                GroupRemoveUnit(l__g28, l__u28)
                SetUnitLifeBJ(l__u28, GetUnitStateSwap(UNIT_STATE_LIFE, l__u28) - 125.00)
            endloop
            DestroyGroup(l__g28)
        endif
        if udg_FireBomb_Level == 3 then
            l__g29 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u29 = FirstOfGroup(l__g29)
                exitwhen l__u29 == null
                GroupRemoveUnit(l__g29, l__u29)
                SetUnitLifeBJ(l__u29, GetUnitStateSwap(UNIT_STATE_LIFE, l__u29) - 175.00)
            endloop
            DestroyGroup(l__g29)
            l__g30 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u30 = FirstOfGroup(l__g30)
                exitwhen l__u30 == null
                GroupRemoveUnit(l__g30, l__u30)
                SetUnitLifeBJ(l__u30, GetUnitStateSwap(UNIT_STATE_LIFE, l__u30) - 175.00)
            endloop
            DestroyGroup(l__g30)
        endif
        if udg_FireBomb_Level == 1 then
            l__g31 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u31 = FirstOfGroup(l__g31)
                exitwhen l__u31 == null
                GroupRemoveUnit(l__g31, l__u31)
                SetUnitLifeBJ(l__u31, GetUnitStateSwap(UNIT_STATE_LIFE, l__u31) - 225.00)
            endloop
            DestroyGroup(l__g31)
            l__g32 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u32 = FirstOfGroup(l__g32)
                exitwhen l__u32 == null
                GroupRemoveUnit(l__g32, l__u32)
                SetUnitLifeBJ(l__u32, GetUnitStateSwap(UNIT_STATE_LIFE, l__u32) - 225.00)
            endloop
            DestroyGroup(l__g32)
        endif
        ShowUnitShow(udg_FireBomb_Unit[3])
        KillUnit(udg_FireBomb_Unit[3])
        PolledWait(5.00)
        DestroyEffect(udg_FireBomb[3])
    else
        DoNothing()
    endif
    if GetOwningPlayer(GetTriggerUnit()) == Player(4) then
        AddSpecialEffectLocBJ(GetSpellTargetLoc(), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
        udg_FireBomb[4] = bj_lastCreatedEffect
        CreateNUnitsAtLoc(1, 'h000', Player(PLAYER_NEUTRAL_PASSIVE), GetSpellTargetLoc(), bj_UNIT_FACING)
        udg_FireBomb_Unit[4] = bj_lastCreatedUnit
        ShowUnit(udg_FireBomb_Unit[4], false)
        TriggerSleepAction(1.00)
        udg_FireBomb_Level = GetUnitAbilityLevel(GetTriggerUnit(), 'ANab')
        if udg_FireBomb_Level == 1 then
            l__g33 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u33 = FirstOfGroup(l__g33)
                exitwhen l__u33 == null
                GroupRemoveUnit(l__g33, l__u33)
                SetUnitLifeBJ(l__u33, GetUnitStateSwap(UNIT_STATE_LIFE, l__u33) - 75.00)
            endloop
            DestroyGroup(l__g33)
            l__g34 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u34 = FirstOfGroup(l__g34)
                exitwhen l__u34 == null
                GroupRemoveUnit(l__g34, l__u34)
                SetUnitLifeBJ(l__u34, GetUnitStateSwap(UNIT_STATE_LIFE, l__u34) - 75.00)
            endloop
            DestroyGroup(l__g34)
        endif
        if udg_FireBomb_Level == 2 then
            l__g35 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u35 = FirstOfGroup(l__g35)
                exitwhen l__u35 == null
                GroupRemoveUnit(l__g35, l__u35)
                SetUnitLifeBJ(l__u35, GetUnitStateSwap(UNIT_STATE_LIFE, l__u35) - 125.00)
            endloop
            DestroyGroup(l__g35)
            l__g36 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u36 = FirstOfGroup(l__g36)
                exitwhen l__u36 == null
                GroupRemoveUnit(l__g36, l__u36)
                SetUnitLifeBJ(l__u36, GetUnitStateSwap(UNIT_STATE_LIFE, l__u36) - 125.00)
            endloop
            DestroyGroup(l__g36)
        endif
        if udg_FireBomb_Level == 3 then
            l__g37 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u37 = FirstOfGroup(l__g37)
                exitwhen l__u37 == null
                GroupRemoveUnit(l__g37, l__u37)
                SetUnitLifeBJ(l__u37, GetUnitStateSwap(UNIT_STATE_LIFE, l__u37) - 175.00)
            endloop
            DestroyGroup(l__g37)
            l__g38 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u38 = FirstOfGroup(l__g38)
                exitwhen l__u38 == null
                GroupRemoveUnit(l__g38, l__u38)
                SetUnitLifeBJ(l__u38, GetUnitStateSwap(UNIT_STATE_LIFE, l__u38) - 175.00)
            endloop
            DestroyGroup(l__g38)
        endif
        if udg_FireBomb_Level == 1 then
            l__g39 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u39 = FirstOfGroup(l__g39)
                exitwhen l__u39 == null
                GroupRemoveUnit(l__g39, l__u39)
                SetUnitLifeBJ(l__u39, GetUnitStateSwap(UNIT_STATE_LIFE, l__u39) - 225.00)
            endloop
            DestroyGroup(l__g39)
            l__g40 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u40 = FirstOfGroup(l__g40)
                exitwhen l__u40 == null
                GroupRemoveUnit(l__g40, l__u40)
                SetUnitLifeBJ(l__u40, GetUnitStateSwap(UNIT_STATE_LIFE, l__u40) - 225.00)
            endloop
            DestroyGroup(l__g40)
        endif
        ShowUnitShow(udg_FireBomb_Unit[4])
        KillUnit(udg_FireBomb_Unit[4])
        PolledWait(5.00)
        DestroyEffect(udg_FireBomb[4])
    else
        DoNothing()
    endif
    if GetOwningPlayer(GetTriggerUnit()) == Player(5) then
        AddSpecialEffectLocBJ(GetSpellTargetLoc(), "Abilities\\Spells\\Human\\FlameStrike\\FlameStrike1.mdl")
        udg_FireBomb[5] = bj_lastCreatedEffect
        CreateNUnitsAtLoc(1, 'h000', Player(PLAYER_NEUTRAL_PASSIVE), GetSpellTargetLoc(), bj_UNIT_FACING)
        udg_FireBomb_Unit[5] = bj_lastCreatedUnit
        ShowUnit(udg_FireBomb_Unit[5], false)
        TriggerSleepAction(1.00)
        udg_FireBomb_Level = GetUnitAbilityLevel(GetTriggerUnit(), 'ANab')
        if udg_FireBomb_Level == 1 then
            l__g41 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u41 = FirstOfGroup(l__g41)
                exitwhen l__u41 == null
                GroupRemoveUnit(l__g41, l__u41)
                SetUnitLifeBJ(l__u41, GetUnitStateSwap(UNIT_STATE_LIFE, l__u41) - 75.00)
            endloop
            DestroyGroup(l__g41)
            l__g42 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u42 = FirstOfGroup(l__g42)
                exitwhen l__u42 == null
                GroupRemoveUnit(l__g42, l__u42)
                SetUnitLifeBJ(l__u42, GetUnitStateSwap(UNIT_STATE_LIFE, l__u42) - 75.00)
            endloop
            DestroyGroup(l__g42)
        endif
        if udg_FireBomb_Level == 2 then
            l__g43 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u43 = FirstOfGroup(l__g43)
                exitwhen l__u43 == null
                GroupRemoveUnit(l__g43, l__u43)
                SetUnitLifeBJ(l__u43, GetUnitStateSwap(UNIT_STATE_LIFE, l__u43) - 125.00)
            endloop
            DestroyGroup(l__g43)
            l__g44 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u44 = FirstOfGroup(l__g44)
                exitwhen l__u44 == null
                GroupRemoveUnit(l__g44, l__u44)
                SetUnitLifeBJ(l__u44, GetUnitStateSwap(UNIT_STATE_LIFE, l__u44) - 125.00)
            endloop
            DestroyGroup(l__g44)
        endif
        if udg_FireBomb_Level == 3 then
            l__g45 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u45 = FirstOfGroup(l__g45)
                exitwhen l__u45 == null
                GroupRemoveUnit(l__g45, l__u45)
                SetUnitLifeBJ(l__u45, GetUnitStateSwap(UNIT_STATE_LIFE, l__u45) - 175.00)
            endloop
            DestroyGroup(l__g45)
            l__g46 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u46 = FirstOfGroup(l__g46)
                exitwhen l__u46 == null
                GroupRemoveUnit(l__g46, l__u46)
                SetUnitLifeBJ(l__u46, GetUnitStateSwap(UNIT_STATE_LIFE, l__u46) - 175.00)
            endloop
            DestroyGroup(l__g46)
        endif
        if udg_FireBomb_Level == 1 then
            l__g47 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter2))
            loop
                l__u47 = FirstOfGroup(l__g47)
                exitwhen l__u47 == null
                GroupRemoveUnit(l__g47, l__u47)
                SetUnitLifeBJ(l__u47, GetUnitStateSwap(UNIT_STATE_LIFE, l__u47) - 225.00)
            endloop
            DestroyGroup(l__g47)
            l__g48 = GetUnitsInRangeOfLocMatching(200.00, GetSpellTargetLoc(), Condition(function Trig_Seven_Sided_Strike_Filter1))
            loop
                l__u48 = FirstOfGroup(l__g48)
                exitwhen l__u48 == null
                GroupRemoveUnit(l__g48, l__u48)
                SetUnitLifeBJ(l__u48, GetUnitStateSwap(UNIT_STATE_LIFE, l__u48) - 225.00)
            endloop
            DestroyGroup(l__g48)
        endif
        ShowUnitShow(udg_FireBomb_Unit[5])
        KillUnit(udg_FireBomb_Unit[5])
        PolledWait(5.00)
        DestroyEffect(udg_FireBomb[5])
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Fire_Bomb = CreateTrigger()

function InitTrig_Fire_Bomb
    TriggerRegisterAnyUnitEventBJ(gg_trg_Fire_Bomb, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Fire_Bomb, Condition(function Trig_Fire_Bomb_Conditions))
    TriggerAddAction(gg_trg_Fire_Bomb, function Trig_Fire_Bomb_Actions)
endfunction
