//===========================================================================
// Trigger: Crypt Warrior Boss
//===========================================================================
function Trig_Crypt_Warrior_Boss_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'u003' ) )
endfunction

function Trig_Crypt_Warrior_Boss_Actions
    udg_Item_Drops = GetRandomInt(1, 2)
    if udg_Item_Drops == 1 then
        CreateItemLoc('I00C', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
    if udg_Item_Drops == 2 then
        CreateItemLoc('I00P', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Crypt_Warrior_Boss = CreateTrigger()

function InitTrig_Crypt_Warrior_Boss
    TriggerRegisterAnyUnitEventBJ(gg_trg_Crypt_Warrior_Boss, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Crypt_Warrior_Boss, Condition(function Trig_Crypt_Warrior_Boss_Conditions))
    TriggerAddAction(gg_trg_Crypt_Warrior_Boss, function Trig_Crypt_Warrior_Boss_Actions)
endfunction
