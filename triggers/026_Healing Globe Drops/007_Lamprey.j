//===========================================================================
// Trigger: Lamprey
//===========================================================================
function Trig_Lamprey_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'n00C' ) )
endfunction

function Trig_Lamprey_Actions
    udg_Random_Item_Drop = GetRandomInt(1, 5)
    if udg_Random_Item_Drop == 1 then
        CreateItemLoc('I00N', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Lamprey = CreateTrigger()

function InitTrig_Lamprey
    TriggerRegisterAnyUnitEventBJ(gg_trg_Lamprey, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Lamprey, Condition(function Trig_Lamprey_Conditions))
    TriggerAddAction(gg_trg_Lamprey, function Trig_Lamprey_Actions)
endfunction
