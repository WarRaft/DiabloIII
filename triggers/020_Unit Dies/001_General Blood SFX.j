//===========================================================================
// Trigger: General Blood SFX
//===========================================================================
function Trig_General_Blood_SFX_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'nfov' or GetUnitTypeId(GetTriggerUnit()) == 'nmcf' or GetUnitTypeId(GetTriggerUnit()) == 'n000' or GetUnitTypeId(GetTriggerUnit()) == 'n005' or GetUnitTypeId(GetTriggerUnit()) == 'n00J' or GetUnitTypeId(GetTriggerUnit()) == 'n00D' or GetUnitTypeId(GetTriggerUnit()) == 'n00S' or GetUnitTypeId(GetTriggerUnit()) == 'n009' or GetUnitTypeId(GetTriggerUnit()) == 'n008' or GetUnitTypeId(GetTriggerUnit()) == 'nmsc' or GetUnitTypeId(GetTriggerUnit()) == 'u008' or GetUnitTypeId(GetTriggerUnit()) == 'u00A' or GetUnitTypeId(GetTriggerUnit()) == 'u001' or GetUnitTypeId(GetTriggerUnit()) == 'u000' or GetUnitTypeId(GetTriggerUnit()) == 'u000' or GetUnitTypeId(GetTriggerUnit()) == 'uaco' or GetUnitTypeId(GetTriggerUnit()) == 'n00Q' or GetUnitTypeId(GetTriggerUnit()) == 'nsty' or GetUnitTypeId(GetTriggerUnit()) == 'nsth' or GetUnitTypeId(GetTriggerUnit()) == 'nmit' or GetUnitTypeId(GetTriggerUnit()) == 'nfra' or GetUnitTypeId(GetTriggerUnit()) == 'Hamg' or GetUnitTypeId(GetTriggerUnit()) == 'Otch' or GetUnitTypeId(GetTriggerUnit()) == 'Ulic' ) )
endfunction

function Trig_General_Blood_SFX_Actions
    udg_blood_sfx_counter = GetRandomInt(0, 4)
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), udg_blood_sfx[udg_blood_sfx_counter])
    DestroyEffect(bj_lastCreatedEffect)
    if udg_blood_sfx_counter == 0 or udg_blood_sfx_counter == 2 then
        ExplodeUnitBJ(GetTriggerUnit())
    endif
endfunction

//===========================================================================
trigger gg_trg_General_Blood_SFX = CreateTrigger()

function InitTrig_General_Blood_SFX
    TriggerRegisterAnyUnitEventBJ(gg_trg_General_Blood_SFX, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_General_Blood_SFX, Condition(function Trig_General_Blood_SFX_Conditions))
    TriggerAddAction(gg_trg_General_Blood_SFX, function Trig_General_Blood_SFX_Actions)
endfunction
