//===========================================================================
// Trigger: Grotesque2
//===========================================================================

function Trig_Grotesque2_Actions
    udg_Random_Item_Drop = GetRandomInt(1, 2)
    if udg_Random_Item_Drop == 1 then
        CreateItemLoc('I02A', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Grotesque2 = CreateTrigger()

function InitTrig_Grotesque2
    TriggerRegisterAnyUnitEventBJ(gg_trg_Grotesque2, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Grotesque2, Condition(function Trig_Grotesque_Conditions))
    TriggerAddAction(gg_trg_Grotesque2, function Trig_Grotesque2_Actions)
endfunction
