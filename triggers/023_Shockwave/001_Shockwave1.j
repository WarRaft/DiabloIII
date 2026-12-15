//===========================================================================
// Trigger: Shockwave1
//===========================================================================
function Trig_Shockwave1_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A01K' ) )
endfunction

function Trig_Shockwave1_Actions
    // First of all, i´m storing the position of the casting unit, the targeted location and the target location of the shockwave missile in three variables.
    // This allows me to use these locations for the rest of my trigger.
    udg_Shockwave_Point[1] = GetUnitLoc(GetTriggerUnit())
    udg_Shockwave_Point[2] = GetSpellTargetLoc()
    // I´m checking whether the targeted location is (graphical) on the casting unit.
    // If so, the shockwave will be released in the direction of the casting unit´s facing angle.
    // It simply avoids a bug.
    if DistanceBetweenPoints(udg_Shockwave_Point[1], udg_Shockwave_Point[2]) < 100.00 then
        udg_Shockwave_Angle = GetUnitFacing(GetTriggerUnit())
    else
        udg_Shockwave_Angle = AngleBetweenPoints(udg_Shockwave_Point[1], udg_Shockwave_Point[2])
    endif
    // Q: Why isn´t the targeted point equal to the target of the shockwave missile?
    // A: The range of the shockwave missile does not depend on the targeted location.
    // A: The default range of each shockwave is 800. If you change this value in the Object Editor, remember replacing the "offset by 800" in the variable below aswell.
    udg_Shockwave_Point[3] = PolarProjectionBJ(udg_Shockwave_Point[1], 800.00, udg_Shockwave_Angle)
    // Now i´m creating an invisible dummy at the caster´s position. The dummy belongs to the casting unit´s player.
    // Q: Why are you creating the dummy?
    // A: Moving the dummy along with the shockwave missile allows me to refer to the position of the missile by referring to the dummy.
    CreateNUnitsAtLoc(1, 'n00K', GetOwningPlayer(GetTriggerUnit()), udg_Shockwave_Point[1], udg_Shockwave_Angle)
    // Now i´m starting the dummy´s movement.
    // I created a little system for it.
    // First of all, i´m storing all later necessary and available data in variables.
    udg_JDA_Unit = bj_lastCreatedUnit
    udg_JDA_TargetPoint = udg_Shockwave_Point[3]
    // The speed will return the movementspeed of the dummy.
    udg_JDA_Speed = 25.00
    // This special effect will appear if the dummy is moving.
    udg_JDA_SpecialEffect = "Objects\\Spawnmodels\\Undead\\ImpaleTargetDust\\ImpaleTargetDust.mdl"
    // This checks whether tress in the shockwaves path should be destroyed.
    // Set to False to disable the destruction of environment.
    udg_JDA_DestroyTrees_Dash = true
    // Returns the level of the ability casted.
    udg_JDA_LevelOfAbility = GetUnitAbilityLevel(GetTriggerUnit(), 'A001')
    // Now i´m starting the Shockwave2 trigger.
    ConditionalTriggerExecute(gg_trg_Shockwave2)
    // This removes leaks to increase the effectivity of the spell.
    RemoveLocation (udg_Shockwave_Point[1])
    RemoveLocation (udg_Shockwave_Point[2])
    RemoveLocation (udg_Shockwave_Point[3])
    //  
    // What have we done?
    //  
    // We created an invisible dummy at the casters location and stored multiple values and locations of the spell´s data to refer to them later.
    // Continue with Shockwave2
endfunction

//===========================================================================
trigger gg_trg_Shockwave1 = CreateTrigger()

function InitTrig_Shockwave1
    TriggerRegisterAnyUnitEventBJ(gg_trg_Shockwave1, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Shockwave1, Condition(function Trig_Shockwave1_Conditions))
    TriggerAddAction(gg_trg_Shockwave1, function Trig_Shockwave1_Actions)
endfunction
