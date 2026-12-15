function Trig_Shockwave3_Action1
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_Shockwave3_Filter2 returns boolean
    return GetBooleanAnd(not IsUnitInGroup(GetFilterUnit(), udg_Shockwave_Group[udg_JD_Integers[3]]) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE), GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE), GetBooleanAnd(IsUnitAliveBJ(GetFilterUnit()), IsUnitEnemy(GetFilterUnit(), GetOwningPlayer(udg_JD_Unit[udg_JD_Integers[3]])))))
endfunction

//===========================================================================
// Trigger: Shockwave3
//===========================================================================
function Trig_Shockwave3_Actions
    group l__g1
    unit l__u1
    group l__g2
    unit l__u2
    // I´ll try to explain this trigger as good as i´m able to.
    // I don´t expect you to understand this trigger immediately.
    // But trying to reproduce my steps may give you some ideas how to handle some aspects of GUI and Spells.
    // Now, we are kinda picking each current shockwave missile to refer to it´s own variable data and settings.
    udg_JD_Integers[3] = 1
    loop
        exitwhen udg_JD_Integers[3] > udg_JD_Integers[2]
        // This checks if the dummy of the picked shockwave is still in the dummy group.
        // I´m doing this to prevent a rare bug.
        if IsUnitInGroup(udg_JD_Unit[udg_JD_Integers[3]], udg_JD_Group) then
            // Now wer are checking whether the travelled distance of the dummy is below the required distance to travel.
            if udg_JD_ReachedDistance[udg_JD_Integers[3]] < udg_JD_Distances[udg_JD_Integers[3]] then
                // If the travelled distance of the dummy hasn´t reached the required distance yet, we are storing the current position of the dummy in a variable.
                udg_JD_TempPoint[1] = GetUnitLoc(udg_JD_Unit[udg_JD_Integers[3]])
                // Now we are storing the loaction, to which the dummy should jump, in a variable.
                udg_JD_TempPoint[2] = PolarProjectionBJ(udg_JD_TempPoint[1], udg_JD_SpeedUnits[udg_JD_Integers[3]], udg_JD_Angle[udg_JD_Integers[3]])
                // This checks whether this shockwave destroyes trees. If so, it destroys them.
                if udg_JD_TreesDestroy[udg_JD_Integers[3]] then
                    EnumDestructablesInCircleBJ(150.00, udg_JD_TempPoint[2], function Trig_Shockwave3_Action1)
                endif
                // This moves the dummy to the just stored location to jump to.
                SetUnitPositionLoc(udg_JD_Unit[udg_JD_Integers[3]], udg_JD_TempPoint[2])
                // This stores the covered distance of the dummy.
                // We are using this variable to check the required distance to move left.
                udg_JD_ReachedDistance[udg_JD_Integers[3]] = udg_JD_ReachedDistance[udg_JD_Integers[3]] + udg_JD_SpeedUnits[udg_JD_Integers[3]]
                // This is an individual counter. Every time running this trigger (every 0.02 seconds) the counter grows by 1.00.
                // As soon as he´s reaching 5.00, he is resetted to 0.00 and a special effect will spawn at the dummys position (the dust effect).
                udg_JD_Counter[udg_JD_Integers[3]] = udg_JD_Counter[udg_JD_Integers[3]] + 1.00
                if udg_JD_Counter[udg_JD_Integers[3]] >= 5.00 then
                    udg_JD_Counter[udg_JD_Integers[3]] = 0.00
                    AddSpecialEffectLocBJ(udg_JD_TempPoint[2], udg_JD_Effect[udg_JD_Integers[3]])
                    DestroyEffect(bj_lastCreatedEffect)
                endif
                // Now we are picking every enemied unit in 150 AoE of the shockwave´s location to knock the picked units back.
                // Units in a specific group (explained below) are not picked.
                udg_JD_PickGroup = GetUnitsInRangeOfLocMatching(150.00, udg_JD_TempPoint[2], Condition(function Trig_Shockwave3_Filter2))
                l__g1 = CreateGroup()
                GroupAddGroup(udg_JD_PickGroup, l__g1)
                loop
                    l__u1 = FirstOfGroup(l__g1)
                    exitwhen l__u1 == null
                    GroupRemoveUnit(l__g1, l__u1)
                    //  
                    // Knockback System by Paladon
                    // I won´t explain the usage of my Knockback System here, i recommend you to download the System including a documentation at the Hiveworkshop.
                    udg_KBA_Caster = udg_JD_Unit[udg_JD_Integers[3]]
                    udg_KBA_TargetUnit = l__u1
                    udg_KBA_StartingPosition = udg_JD_TempPoint[2]
                    udg_KBA_Level = udg_JD_LevelOfAbility[udg_JD_Integers[3]]
                    udg_KBA_Speed = 7.00
                    udg_KBA_DistancePerLevel = 100.00
                    udg_KBA_SpecialEffects[1] = "Abilities\\Spells\\Human\\FlakCannons\\FlakTarget.mdl"
                    udg_KBA_SpecialEffects[2] = "Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl"
                    udg_KBA_DestroyTrees = true
                    ConditionalTriggerExecute(gg_trg_Cast_A_Knockback)
                    // End of Knockback System by Paladon
                    //  
                    // To prevent picking the picked units again (by this specific shockwave missile) we are adding them to an individual group.
                    GroupAddUnitSimple(l__u1, udg_Shockwave_Group[udg_JD_Integers[3]])
                endloop
                DestroyGroup(l__g1)
                // This removes leaks to increase the effectivity of the spell.
                DestroyGroup (udg_JD_PickGroup)
                RemoveLocation (udg_JD_TempPoint[1])
                RemoveLocation (udg_JD_TempPoint[2])
            else
                // If the dummy and the shockwave missile are reaching their end, the following actions are running.
                // The counter for the special effect creation gets resetted.
                udg_JD_Counter[udg_JD_Integers[3]] = 0.00
                // The units, picked for the knockback, are removed from the unit group.
                l__g2 = CreateGroup()
                GroupAddGroup(udg_Shockwave_Group[udg_JD_Integers[3]], l__g2)
                loop
                    l__u2 = FirstOfGroup(l__g2)
                    exitwhen l__u2 == null
                    GroupRemoveUnit(l__g2, l__u2)
                    GroupRemoveUnitSimple(l__u2, udg_Shockwave_Group[udg_JD_Integers[3]])
                endloop
                DestroyGroup(l__g2)
                // The dummy is killed and removed from the dummy group.
                GroupRemoveUnitSimple(udg_JD_Unit[udg_JD_Integers[3]], udg_JD_Group)
                KillUnit(udg_JD_Unit[udg_JD_Integers[3]])
                // The counter of the current active shockwaves decreases by one.
                udg_JD_Integers[1] = udg_JD_Integers[1] - 1
                // The triggers are resetted if no active shockwaves left.
                if udg_JD_Integers[1] == 0 then
                    udg_JD_Integers[2] = 0
                    DisableTrigger(GetTriggeringTrigger())
                endif
            endif
        endif
        udg_JD_Integers[3] = udg_JD_Integers[3] + 1
    endloop
endfunction

//===========================================================================
trigger gg_trg_Shockwave3 = CreateTrigger()

function InitTrig_Shockwave3
    DisableTrigger(gg_trg_Shockwave3)
    TriggerRegisterTimerEvent(gg_trg_Shockwave3, 0.02, true)
    TriggerAddAction(gg_trg_Shockwave3, function Trig_Shockwave3_Actions)
endfunction
