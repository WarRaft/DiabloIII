//===========================================================================
// Trigger: Cast A Knockback
//===========================================================================
function Trig_Cast_A_Knockback_Actions
    if IsUnitInGroup(udg_KBA_TargetUnit, udg_KB_KnockbackedUnits) then
        GroupRemoveUnitSimple(udg_KBA_TargetUnit, udg_KB_KnockbackedUnits)
        udg_KB_CountBuffs = udg_KB_CountBuffs - 1
        udg_KB_GeneralIntegers[2] = 1
        loop
            exitwhen udg_KB_GeneralIntegers[2] > udg_KB_TotalKnockUnits
            if udg_KB_Units[udg_KB_GeneralIntegers[1]] == udg_KBA_TargetUnit then
                udg_KB_GeneralIntegers[1] = udg_KB_GeneralIntegers[2]
                udg_KB_GeneralIntegers[2] = udg_KB_TotalKnockUnits
            endif
            udg_KB_GeneralIntegers[2] = udg_KB_GeneralIntegers[2] + 1
        endloop
        if udg_KB_TotalKnockUnits > udg_KB_GeneralIntegers[1] then
            udg_KB_Levels[udg_KB_GeneralIntegers[1]] = udg_KB_Levels[udg_KB_TotalKnockUnits]
            udg_KB_Units[udg_KB_GeneralIntegers[1]] = udg_KB_Units[udg_KB_TotalKnockUnits]
            udg_KB_Angle[udg_KB_GeneralIntegers[1]] = udg_KB_Angle[udg_KB_TotalKnockUnits]
            udg_KB_MaxDistance[udg_KB_GeneralIntegers[1]] = udg_KB_MaxDistance[udg_KB_TotalKnockUnits]
            udg_KB_ReachedDistance[udg_KB_GeneralIntegers[1]] = udg_KB_ReachedDistance[udg_KB_TotalKnockUnits]
            udg_KB_ReduceSpeedReal[udg_KB_GeneralIntegers[1]] = udg_KB_ReduceSpeedReal[udg_KB_TotalKnockUnits]
            udg_KB_SpecificSpeed[udg_KB_GeneralIntegers[1]] = udg_KB_SpecificSpeed[udg_KB_TotalKnockUnits]
            udg_KB_Effects_1[udg_KB_GeneralIntegers[1]] = udg_KB_Effects_1[udg_KB_TotalKnockUnits]
            udg_KB_Effects_2[udg_KB_GeneralIntegers[1]] = udg_KB_Effects_2[udg_KB_TotalKnockUnits]
            udg_KB_DestroyTrees[udg_KB_GeneralIntegers[1]] = udg_KB_DestroyTrees[udg_KB_TotalKnockUnits]
            udg_KB_EffectCounter[udg_KB_GeneralIntegers[1]] = udg_KB_EffectCounter[udg_KB_TotalKnockUnits]
            udg_KB_EffectCounter2[udg_KB_GeneralIntegers[1]] = udg_KB_EffectCounter2[udg_KB_TotalKnockUnits]
            udg_KB_GeneralIntegers[1] = udg_KB_GeneralIntegers[1] - 1
        endif
        udg_KB_Units[udg_KB_TotalKnockUnits] = null
        udg_KB_TotalKnockUnits = udg_KB_TotalKnockUnits - 1
        if udg_KB_CountBuffs == 0 then
            udg_KB_TotalKnockUnits = 0
            DisableTrigger(gg_trg_Get_Knockback)
        endif
    endif
    if udg_KB_CountBuffs == 0 then
        EnableTrigger(gg_trg_Get_Knockback)
    endif
    udg_KB_CountBuffs = udg_KB_CountBuffs + 1
    udg_KB_TotalKnockUnits = udg_KB_TotalKnockUnits + 1
    udg_KB_Casters[udg_KB_TotalKnockUnits] = udg_KBA_Caster
    udg_KB_Levels[udg_KB_TotalKnockUnits] = udg_KBA_Level
    udg_KB_Units[udg_KB_TotalKnockUnits] = udg_KBA_TargetUnit
    udg_KB_StartPositions[udg_KB_TotalKnockUnits] = udg_KBA_StartingPosition
    udg_KB_TempPoint[udg_KB_TotalKnockUnits] = GetUnitLoc(udg_KBA_TargetUnit)
    udg_KB_Angle[udg_KB_TotalKnockUnits] = AngleBetweenPoints(udg_KB_StartPositions[udg_KB_TotalKnockUnits], udg_KB_TempPoint[udg_KB_TotalKnockUnits])
    udg_KB_MaxDistance[udg_KB_TotalKnockUnits] = udg_KBA_DistancePerLevel * I2R(udg_KBA_Level)
    udg_KB_ReachedDistance[udg_KB_TotalKnockUnits] = 0.00
    udg_KB_ReduceSpeedReal[udg_KB_GeneralIntegers[1]] = 0.00
    udg_KB_SpecificSpeed[udg_KB_TotalKnockUnits] = udg_KBA_Speed
    udg_KB_Effects_1[udg_KB_TotalKnockUnits] = udg_KBA_SpecialEffects[1]
    udg_KB_Effects_2[udg_KB_TotalKnockUnits] = udg_KBA_SpecialEffects[2]
    udg_KB_DestroyTrees[udg_KB_TotalKnockUnits] = udg_KBA_DestroyTrees
    udg_KB_EffectCounter[udg_KB_GeneralIntegers[1]] = 0
    udg_KB_EffectCounter2[udg_KB_GeneralIntegers[1]] = 0
    GroupAddUnitSimple(udg_KBA_TargetUnit, udg_KB_KnockbackedUnits)
    RemoveLocation (udg_KBA_StartingPosition)
    RemoveLocation (udg_KB_TempPoint [udg_KB_TotalKnockUnits] )
    RemoveLocation (udg_KB_StartPositions [udg_KB_TotalKnockUnits] )
endfunction

//===========================================================================
trigger gg_trg_Cast_A_Knockback = CreateTrigger()

