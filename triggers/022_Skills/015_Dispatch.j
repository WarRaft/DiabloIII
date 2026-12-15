

//===========================================================================
// Trigger: Dispatch
//===========================================================================
function Trig_Dispatch_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A01C' ) )
endfunction

function Trig_Dispatch_Actions
    group l__g1
    unit l__u1
    group l__g2
    unit l__u2
    if GetUnitTypeId(GetSpellTargetUnit()) == 'osw1' or GetUnitTypeId(GetSpellTargetUnit()) == 'osw2' or GetUnitTypeId(GetSpellTargetUnit()) == 'osw3' or GetUnitTypeId(GetSpellTargetUnit()) == 'o000' or GetUnitTypeId(GetSpellTargetUnit()) == 'o001' then
        AddSpecialEffectLocBJ(GetUnitLoc(GetSpellTargetUnit()), "war3mapImported\\ExplosionBIG.mdx")
        udg_Dispatch[0] = bj_lastCreatedEffect
        udg_Dispatch_Level = GetUnitState(GetSpellTargetUnit(), UNIT_STATE_MAX_MANA)
        l__g1 = GetUnitsInRangeOfLocMatching(200.00, GetUnitLoc(GetSpellTargetUnit()), Condition(function Trig_Seven_Sided_Strike_Filter1))
        loop
            l__u1 = FirstOfGroup(l__g1)
            exitwhen l__u1 == null
            GroupRemoveUnit(l__g1, l__u1)
            SetUnitLifeBJ(l__u1, GetUnitStateSwap(UNIT_STATE_LIFE, l__u1) - udg_Dispatch_Level * 75.00)
        endloop
        DestroyGroup(l__g1)
        l__g2 = GetUnitsInRangeOfLocMatching(200.00, GetUnitLoc(GetSpellTargetUnit()), Condition(function Trig_Seven_Sided_Strike_Filter2))
        loop
            l__u2 = FirstOfGroup(l__g2)
            exitwhen l__u2 == null
            GroupRemoveUnit(l__g2, l__u2)
            SetUnitLifeBJ(l__u2, GetUnitStateSwap(UNIT_STATE_LIFE, l__u2) - udg_Dispatch_Level * 75.00)
        endloop
        DestroyGroup(l__g2)
        ExplodeUnitBJ(GetSpellTargetUnit())
        CameraSetEQNoiseForPlayer(GetOwningPlayer(GetTriggerUnit()), 5.00)
        PolledWait(0.50)
        CameraClearNoiseForPlayer(GetOwningPlayer(GetTriggerUnit()))
        PolledWait(1.00)
        DestroyEffect(udg_Dispatch[0])
    endif
endfunction

//===========================================================================
trigger gg_trg_Dispatch = CreateTrigger()

function InitTrig_Dispatch
    TriggerRegisterAnyUnitEventBJ(gg_trg_Dispatch, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Dispatch, Condition(function Trig_Dispatch_Conditions))
    TriggerAddAction(gg_trg_Dispatch, function Trig_Dispatch_Actions)
endfunction
