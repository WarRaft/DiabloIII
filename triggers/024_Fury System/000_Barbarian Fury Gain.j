//===========================================================================
// Trigger: Barbarian Fury Gain
//===========================================================================
function Trig_Barbarian_Fury_Gain_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'AUim' or GetSpellAbilityId() == 'AOws' or GetSpellAbilityId() == 'A002' or GetSpellAbilityId() == 'A01B' ) )
endfunction

function Trig_Barbarian_Fury_Gain_Actions
    if GetPlayerState(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_GOLD) == 4 then
        SetPlayerStateBJ(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_GOLD) + 1)
        udg_Fury_Integer = GetRandomInt(1, 4)
        if udg_Fury_Integer == 1 then
            UnitAddAbility(GetTriggerUnit(), 'A01J')
        else
            if udg_Fury_Integer == 2 then
                UnitAddAbility(GetTriggerUnit(), 'A01L')
            else
                if udg_Fury_Integer == 3 then
                    UnitAddAbility(GetTriggerUnit(), 'A041')
                else
                    DoNothing()
                    if udg_Fury_Integer == 4 then
                        UnitAddAbility(GetTriggerUnit(), 'A04N')
                    else
                        DoNothing()
                    endif
                endif
            endif
        endif
    else
        if GetPlayerState(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_GOLD) >= 5 then
            SetPlayerStateBJ(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_GOLD, 5)
        else
            SetPlayerStateBJ(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_GOLD) + 1)
        endif
    endif
endfunction

//===========================================================================
trigger gg_trg_Barbarian_Fury_Gain = CreateTrigger()

function InitTrig_Barbarian_Fury_Gain
    TriggerRegisterAnyUnitEventBJ(gg_trg_Barbarian_Fury_Gain, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Barbarian_Fury_Gain, Condition(function Trig_Barbarian_Fury_Gain_Conditions))
    TriggerAddAction(gg_trg_Barbarian_Fury_Gain, function Trig_Barbarian_Fury_Gain_Actions)
endfunction
