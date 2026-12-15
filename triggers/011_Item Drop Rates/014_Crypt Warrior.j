//===========================================================================
// Trigger: Crypt Warrior
//===========================================================================
function Trig_Crypt_Warrior_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'u005' ) )
endfunction

function Trig_Crypt_Warrior_Actions
    udg_Item_Drops = GetRandomInt(1, 5)
    if udg_Item_Drops == 2 then
        CreateItemLoc('I011', GetUnitLoc(GetTriggerUnit()))
    else
        DoNothing()
    endif
endfunction

//===========================================================================
trigger gg_trg_Crypt_Warrior = CreateTrigger()

function InitTrig_Crypt_Warrior
    TriggerRegisterAnyUnitEventBJ(gg_trg_Crypt_Warrior, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Crypt_Warrior, Condition(function Trig_Crypt_Warrior_Conditions))
    TriggerAddAction(gg_trg_Crypt_Warrior, function Trig_Crypt_Warrior_Actions)
endfunction
