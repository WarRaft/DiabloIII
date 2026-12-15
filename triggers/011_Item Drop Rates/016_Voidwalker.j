//===========================================================================
// Trigger: Voidwalker
//===========================================================================
function Trig_Voidwalker_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'nvde' ) )
endfunction

function Trig_Voidwalker_Actions
    udg_Item_Drops = GetRandomInt(1, 1)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I024', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 3 then
        CreateItemLoc('I00I', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 4 then
        CreateItemLoc('I00I', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I01N', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Voidwalker = CreateTrigger()

function InitTrig_Voidwalker
    TriggerRegisterAnyUnitEventBJ(gg_trg_Voidwalker, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Voidwalker, Condition(function Trig_Voidwalker_Conditions))
    TriggerAddAction(gg_trg_Voidwalker, function Trig_Voidwalker_Actions)
endfunction
