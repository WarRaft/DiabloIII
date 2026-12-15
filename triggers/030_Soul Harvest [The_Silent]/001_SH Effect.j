// @vjass.enable=1
//TESH.scrollpos=2
//TESH.alwaysfold=0
function Trig_SH_Effect_Actions
unit enum = GetEnumUnit()
unit cast = GetSpellAbilityUnit()
location loc1 = GetUnitLoc(enum)
location loc2 = GetUnitLoc(cast)
    CreateNUnitsAtLocFacingLocBJ( 1, 'h000', GetOwningPlayer(cast), loc1, loc2 ) //set  'h001' to the first 4 letters in the raw name of the dummy unit.
    UnitAddAbility(bj_lastCreatedUnit, 'A01H') //set 'A003' to the first 4 letters of the Soul Harvest (Dummy effect) raw name
    IssueTargetOrder( bj_lastCreatedUnit, "acidbomb", cast )
    UnitApplyTimedLife(bj_lastCreatedUnit, 'BTLF', 3.00)
endfunction

//===========================================================================
function InitTrig_SH_Effect
    gg_trg_SH_Effect = CreateTrigger(  )
    TriggerAddAction( gg_trg_SH_Effect, function Trig_SH_Effect_Actions )
endfunction


