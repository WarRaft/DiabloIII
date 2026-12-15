//===========================================================================
// Trigger: Shockwave2
//===========================================================================
function Trig_Shockwave2_Actions
    if udg_JD_Integers[1] == 0 then
        EnableTrigger(gg_trg_Shockwave3)
    endif
    udg_JD_Integers[1] = udg_JD_Integers[1] + 1
    udg_JD_Integers[2] = udg_JD_Integers[2] + 1
    // The Integers above are counting the current active shockwave missiles.
    // This trigger always starts as soon as Shockwave1 ended. Shockwave1 starts with casting the ability, so this trigger is able to count the number of the current shockwaves.
    // The If-Then-Else Action activates the Shockwave3 trigger if the newest Shockwave casted is the only current active shockwave.
    // Below, i´m storing the variables of Shockwave1 into variables with arrays to make the spell MUI.
    udg_JD_TempPoint[1] = GetUnitLoc(udg_JDA_Unit)
    udg_JD_Distances[udg_JD_Integers[2]] = DistanceBetweenPoints(udg_JD_TempPoint[1], udg_JDA_TargetPoint)
    udg_JD_ReachedDistance[udg_JD_Integers[2]] = 0.00
    udg_JD_LevelOfAbility[udg_JD_Integers[2]] = udg_JDA_LevelOfAbility
    udg_JD_SpeedUnits[udg_JD_Integers[2]] = udg_JDA_Speed
    udg_JD_Unit[udg_JD_Integers[2]] = udg_JDA_Unit
    udg_JD_Angle[udg_JD_Integers[2]] = AngleBetweenPoints(udg_JD_TempPoint[1], udg_JDA_TargetPoint)
    udg_JD_Effect[udg_JD_Integers[2]] = udg_JDA_SpecialEffect
    udg_JD_TreesDestroy[udg_JD_Integers[2]] = udg_JDA_DestroyTrees_Dash
    // I´m turning the collusion of the dummy unit off to prevent some bugs.
    SetUnitPathing(udg_JDA_Unit, false)
    // I´m adding the dummy to a group. This group consists of all current shockwave-dummies in the map.
    GroupAddUnitSimple(udg_JDA_Unit, udg_JD_Group)
    // This removes leaks to increase the effectivity of the spell.
    RemoveLocation (udg_JD_TempPoint[1])
    RemoveLocation (udg_JDA_TargetPoint)
    //  
    // What have we done?
    //  
    // We counted the current active shockwave spells and actiavted the Shockwave3 trigger.
    // We converted every variable of the Shockwave1 trigger to variables using arrays to allow us to make the spell (in the Shockwave3 trigger) MUI.
    // Additionally, we prevented some bugs by turning the dummy´s collusion off.
    // We added the dummy to the group of all dummy units.
    // Continue with Shockwave3
endfunction

//===========================================================================
trigger gg_trg_Shockwave2 = CreateTrigger()

