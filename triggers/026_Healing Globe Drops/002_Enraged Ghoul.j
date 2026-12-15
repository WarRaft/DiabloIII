//===========================================================================
// Trigger: Enraged Ghoul
//===========================================================================
function Trig_Enraged_Ghoul_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n00D' ) )
endfunction

function Trig_Enraged_Ghoul_Actions
    udg_Random_Item_Drop = GetRandomInt(1, 14)
    if udg_Random_Item_Drop == 1 then
        CreateItemLoc('I00N', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Enraged_Ghoul = CreateTrigger()

function InitTrig_Enraged_Ghoul
    TriggerRegisterAnyUnitEventBJ(gg_trg_Enraged_Ghoul, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Enraged_Ghoul, Condition(function Trig_Enraged_Ghoul_Conditions))
    TriggerAddAction(gg_trg_Enraged_Ghoul, function Trig_Enraged_Ghoul_Actions)
endfunction
