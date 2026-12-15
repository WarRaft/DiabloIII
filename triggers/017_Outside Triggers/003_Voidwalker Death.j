//===========================================================================
// Trigger: Voidwalker Death
//===========================================================================
function Trig_Voidwalker_Death_Actions
    DisableTrigger(GetTriggeringTrigger())
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\BlizzardEruption.mdx")
    PolledWait(1.00)
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_095_Copy_2), "Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl")
    CreateNUnitsAtLocFacingLocBJ(1, 'nvdg', Player(10), GetRectCenter(gg_rct_Rect_095_Copy_2), GetUnitLoc(gg_unit_nvde_0161))
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_095), "Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl")
    CreateNUnitsAtLocFacingLocBJ(1, 'nvdg', Player(10), GetRectCenter(gg_rct_Rect_095), GetUnitLoc(gg_unit_nvde_0161))
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_095_Copy), "Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl")
    CreateNUnitsAtLocFacingLocBJ(1, 'nvdg', Player(10), GetRectCenter(gg_rct_Rect_095_Copy), GetUnitLoc(gg_unit_nvde_0161))
endfunction

//===========================================================================
trigger gg_trg_Voidwalker_Death = CreateTrigger()

function InitTrig_Voidwalker_Death
    TriggerRegisterUnitEvent(gg_trg_Voidwalker_Death, gg_unit_nvde_0161, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_Voidwalker_Death, function Trig_Voidwalker_Death_Actions)
endfunction
