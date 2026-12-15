//===========================================================================
// Trigger: Summon Minions 2
//===========================================================================
function Trig_Summon_Minions_2_Conditions returns boolean
    return not ( not ( GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) <= 26000.00 * udg_Boss_HP * 0.30 ) )
endfunction

function Trig_Summon_Minions_2_Actions
    DisableTrigger(GetTriggeringTrigger())
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n007_0225, "Abilities\\Spells\\NightElf\\BattleRoar\\RoarCaster.mdl")
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_070), "war3mapImported\\AncientExplode.mdx")
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_071), "war3mapImported\\AncientExplode.mdx")
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_072), "war3mapImported\\AncientExplode.mdx")
    AddSpecialEffectLocBJ(GetRectCenter(gg_rct_Rect_069), "war3mapImported\\AncientExplode.mdx")
    CreateNUnitsAtLoc(2, 'n008', Player(10), GetRectCenter(gg_rct_Rect_070), bj_UNIT_FACING)
    CreateNUnitsAtLoc(2, 'n008', Player(10), GetRectCenter(gg_rct_Rect_071), bj_UNIT_FACING)
    CreateNUnitsAtLoc(2, 'n008', Player(10), GetRectCenter(gg_rct_Rect_072), bj_UNIT_FACING)
    CreateNUnitsAtLoc(2, 'n008', Player(10), GetRectCenter(gg_rct_Rect_069), bj_UNIT_FACING)
endfunction

//===========================================================================
trigger gg_trg_Summon_Minions_2 = CreateTrigger()

function InitTrig_Summon_Minions_2
    TriggerRegisterUnitEvent(gg_trg_Summon_Minions_2, gg_unit_n007_0225, EVENT_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Summon_Minions_2, Condition(function Trig_Summon_Minions_2_Conditions))
    TriggerAddAction(gg_trg_Summon_Minions_2, function Trig_Summon_Minions_2_Actions)
endfunction
