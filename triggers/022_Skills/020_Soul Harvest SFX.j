//===========================================================================
// Trigger: Soul Harvest SFX
//===========================================================================
function Trig_Soul_Harvest_SFX_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'AHdr' ) )
endfunction

function Trig_Soul_Harvest_SFX_Actions
    UnitAddAbility(GetTriggerUnit(), 'A011')
    PolledWait(8.00)
    UnitRemoveAbility(GetTriggerUnit(), 'A011')
endfunction

//===========================================================================
trigger gg_trg_Soul_Harvest_SFX = CreateTrigger()

function InitTrig_Soul_Harvest_SFX
    TriggerRegisterAnyUnitEventBJ(gg_trg_Soul_Harvest_SFX, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Soul_Harvest_SFX, Condition(function Trig_Soul_Harvest_SFX_Conditions))
    TriggerAddAction(gg_trg_Soul_Harvest_SFX, function Trig_Soul_Harvest_SFX_Actions)
endfunction
