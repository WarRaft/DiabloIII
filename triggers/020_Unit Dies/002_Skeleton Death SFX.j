//===========================================================================
// Trigger: Skeleton Death SFX
//===========================================================================
function Trig_Skeleton_Death_SFX_Conditions returns boolean
    return not ( not ( GetUnitTypeId(GetTriggerUnit()) == 'u002' or GetUnitTypeId(GetTriggerUnit()) == 'u006' or GetUnitTypeId(GetTriggerUnit()) == 'u007' or GetUnitTypeId(GetTriggerUnit()) == 'u009' or GetUnitTypeId(GetTriggerUnit()) == 'u004' or GetUnitTypeId(GetTriggerUnit()) == 'u005' ) )
endfunction

function Trig_Skeleton_Death_SFX_Actions
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "Abilities\\Spells\\Undead\\ReplenishMana\\SpiritTouchTarget.mdl")
    DestroyEffect(bj_lastCreatedEffect)
endfunction

//===========================================================================
trigger gg_trg_Skeleton_Death_SFX = CreateTrigger()

function InitTrig_Skeleton_Death_SFX
    TriggerRegisterAnyUnitEventBJ(gg_trg_Skeleton_Death_SFX, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Skeleton_Death_SFX, Condition(function Trig_Skeleton_Death_SFX_Conditions))
    TriggerAddAction(gg_trg_Skeleton_Death_SFX, function Trig_Skeleton_Death_SFX_Actions)
endfunction
