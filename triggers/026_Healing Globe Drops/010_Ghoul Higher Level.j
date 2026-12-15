//===========================================================================
// Trigger: Ghoul Higher Level
//===========================================================================
function Trig_Ghoul_Higher_Level_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n00S' ) )
endfunction

function Trig_Ghoul_Higher_Level_Actions
    udg_Random_Item_Drop = GetRandomInt(1, 15)
    if udg_Random_Item_Drop == 1 then
        CreateItemLoc('I00N', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Ghoul_Higher_Level = CreateTrigger()

function InitTrig_Ghoul_Higher_Level
    TriggerRegisterAnyUnitEventBJ(gg_trg_Ghoul_Higher_Level, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Ghoul_Higher_Level, Condition(function Trig_Ghoul_Higher_Level_Conditions))
    TriggerAddAction(gg_trg_Ghoul_Higher_Level, function Trig_Ghoul_Higher_Level_Actions)
endfunction
