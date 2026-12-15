//===========================================================================
// Trigger: Normal Revival
// // Revival System Modification (Barbarian Mana Leak Tie In)
// // May 21 2009
// // Ray Maloney
// 
// 1. A Barbarian comes back from the dead with 0 mana.
//===========================================================================
function Trig_Normal_Revival_Conditions returns boolean
    return not ( not ( GetTriggerUnit() == udg_Heroes[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] ) )
endfunction

function Trig_Normal_Revival_Actions
    if GetPlayerState(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_LUMBER) == 0 then
        DisplayTextToForce(GetForceOfPlayer(GetOwningPlayer(GetTriggerUnit())), "TRIGSTR_6087")
        udg_HeroIsRevivable[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = false
        udg_TempInt = GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))
        udg_DeathCam_CurrentHero[GetConvertedPlayerId(GetTriggerPlayer())] = GetConvertedPlayerId(GetTriggerPlayer())
        ConditionalTriggerExecute(gg_trg_DropItems)
        ConditionalTriggerExecute(gg_trg_PlayerAutoAdjust)
    else
        if udg_HeroIsRevivable[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] then
            SetPlayerStateBJ(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_LUMBER, GetPlayerState(GetOwningPlayer(GetTriggerUnit()), PLAYER_STATE_RESOURCE_LUMBER) - 1)
            TriggerSleepAction(6.00)
            udg_rect = GetUnitLoc(udg_Heroes[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))])
            ReviveHeroLoc(GetTriggerUnit(), udg_rect, true)
            RemoveLocation(udg_rect)
            SetUnitLifePercentBJ(GetTriggerUnit(), 100)
            if IsUnitInGroup(GetTriggerUnit(), GetUnitsOfTypeIdAll('Otch')) then
                SetUnitManaPercentBJ(GetTriggerUnit(), 0.00)
            else
                SetUnitManaPercentBJ(GetTriggerUnit(), 100)
            endif
            SetUnitInvulnerable(GetTriggerUnit(), true)
            TriggerSleepAction(3.00)
            SetUnitInvulnerable(GetTriggerUnit(), false)
            SelectUnitAddForPlayer(GetTriggerUnit(), GetOwningPlayer(GetTriggerUnit()))
        endif
    endif
endfunction

//===========================================================================
trigger gg_trg_Normal_Revival = CreateTrigger()

function InitTrig_Normal_Revival
    TriggerRegisterAnyUnitEventBJ(gg_trg_Normal_Revival, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Normal_Revival, Condition(function Trig_Normal_Revival_Conditions))
    TriggerAddAction(gg_trg_Normal_Revival, function Trig_Normal_Revival_Actions)
endfunction
