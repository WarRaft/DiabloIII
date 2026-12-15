destructable array trg__Get_Knockback_e1
integer trg__Get_Knockback_n1 = 0

function Trig_Get_Knockback_Gather1
    trg__Get_Knockback_e1[trg__Get_Knockback_n1] = GetEnumDestructable()
    trg__Get_Knockback_n1 = trg__Get_Knockback_n1 + 1
endfunction

//===========================================================================
// Trigger: Get Knockback
//===========================================================================
function Trig_Get_Knockback_Actions
    integer l__i1
    destructable l__e1
    udg_KB_GeneralIntegers[1] = 1
    loop
        exitwhen udg_KB_GeneralIntegers[1] > udg_KB_TotalKnockUnits
        if IsUnitInGroup(udg_KB_Units[udg_KB_GeneralIntegers[1]], udg_KB_KnockbackedUnits) then
            if udg_KB_ReachedDistance[udg_KB_GeneralIntegers[1]] >= udg_KB_MaxDistance[udg_KB_GeneralIntegers[1]] then
                GroupRemoveUnitSimple(udg_KB_Units[udg_KB_GeneralIntegers[1]], udg_KB_KnockbackedUnits)
                udg_KB_CountBuffs = udg_KB_CountBuffs - 1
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
                    DisableTrigger(GetTriggeringTrigger())
                endif
            else
                udg_KB_ReducedReal = udg_KB_SpecificSpeed[udg_KB_GeneralIntegers[1]] / udg_KB_MaxDistance[udg_KB_GeneralIntegers[1]] * udg_KB_ReachedDistance[udg_KB_GeneralIntegers[1]]
                udg_KB_ReduceSpeedReal[udg_KB_GeneralIntegers[1]] = udg_KB_ReducedReal - udg_KB_ReduceSpeedReal[udg_KB_GeneralIntegers[1]] * 0.10
                udg_KB_TempReal = ( udg_KB_SpecificSpeed[udg_KB_GeneralIntegers[1]] - udg_KB_ReduceSpeedReal[udg_KB_GeneralIntegers[1]] ) * 2.00
                udg_KB_TempPoint[1] = GetUnitLoc(udg_KB_Units[udg_KB_GeneralIntegers[1]])
                udg_KB_TempPoint[2] = PolarProjectionBJ(udg_KB_TempPoint[1], udg_KB_TempReal, udg_KB_Angle[udg_KB_GeneralIntegers[1]])
                udg_KB_EffectCounter[udg_KB_GeneralIntegers[1]] = udg_KB_EffectCounter[udg_KB_GeneralIntegers[1]] + 1
                udg_KB_EffectCounter2[udg_KB_GeneralIntegers[1]] = udg_KB_EffectCounter2[udg_KB_GeneralIntegers[1]] + 1
                if udg_KB_DestroyTrees[udg_KB_GeneralIntegers[1]] then
                    trg__Get_Knockback_n1 = 0
                    EnumDestructablesInCircleBJ(200.00, udg_KB_TempPoint[2], function Trig_Get_Knockback_Gather1)
                    l__i1 = 0
                    loop
                        exitwhen l__i1 >= trg__Get_Knockback_n1
                        l__e1 = trg__Get_Knockback_e1[l__i1]
                        KillDestructable(l__e1)
                        l__i1 = l__i1 + 1
                    endloop
                endif
                if udg_KB_EffectCounter[udg_KB_GeneralIntegers[1]] == 6 then
                    udg_KB_EffectCounter[udg_KB_GeneralIntegers[1]] = 0
                    AddSpecialEffectLocBJ(udg_KB_TempPoint[1], udg_KB_Effects_1[udg_KB_GeneralIntegers[1]])
                    DestroyEffect(bj_lastCreatedEffect)
                endif
                if udg_KB_EffectCounter2[udg_KB_GeneralIntegers[1]] == 8 then
                    udg_KB_EffectCounter2[udg_KB_GeneralIntegers[1]] = 0
                    AddSpecialEffectLocBJ(udg_KB_TempPoint[1], udg_KB_Effects_2[udg_KB_GeneralIntegers[1]])
                    DestroyEffect(bj_lastCreatedEffect)
                endif
                SetUnitPositionLoc(udg_KB_Units[udg_KB_GeneralIntegers[1]], udg_KB_TempPoint[2])
                RemoveLocation (udg_KB_TempPoint[1])
                RemoveLocation (udg_KB_TempPoint[2])
                udg_KB_ReachedDistance[udg_KB_GeneralIntegers[1]] = udg_KB_ReachedDistance[udg_KB_GeneralIntegers[1]] + udg_KB_TempReal
            endif
        endif
        udg_KB_GeneralIntegers[1] = udg_KB_GeneralIntegers[1] + 1
    endloop
endfunction

//===========================================================================
trigger gg_trg_Get_Knockback = CreateTrigger()

function InitTrig_Get_Knockback
    DisableTrigger(gg_trg_Get_Knockback)
    TriggerRegisterTimerEvent(gg_trg_Get_Knockback, 0.02, true)
    TriggerAddAction(gg_trg_Get_Knockback, function Trig_Get_Knockback_Actions)
endfunction
