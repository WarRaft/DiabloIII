//===========================================================================
// Trigger: Enters Boss Arena
//===========================================================================

function Trig_Enters_Boss_Arena_Actions
    DisableTrigger(GetTriggeringTrigger())
    EnableTrigger(gg_trg_Intro_Triggers)
    TriggerSleepAction(2)
    PauseUnit(gg_unit_n00G_0079, false)
    PauseUnit(gg_unit_n00G_0002, false)
    PauseUnit(gg_unit_n00G_0077, false)
    PauseUnit(gg_unit_n00G_0078, false)
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n00G_0002, "Objects\\Spawnmodels\\NightElf\\EntBirthTarget\\EntBirthTarget.mdl")
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n00G_0079, "Objects\\Spawnmodels\\NightElf\\EntBirthTarget\\EntBirthTarget.mdl")
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n00G_0077, "Objects\\Spawnmodels\\NightElf\\EntBirthTarget\\EntBirthTarget.mdl")
    AddSpecialEffectTargetUnitBJ("origin", gg_unit_n00G_0078, "Objects\\Spawnmodels\\NightElf\\EntBirthTarget\\EntBirthTarget.mdl")
    SetUnitAnimation(gg_unit_n00G_0079, "stand 4")
    SetUnitAnimation(gg_unit_n00G_0002, "stand 4")
    SetUnitAnimation(gg_unit_n00G_0078, "stand 4")
    SetUnitAnimation(gg_unit_n00G_0077, "stand 4")
    UnitAddAbility(gg_unit_n00G_0079, 'ACah')
    UnitAddAbility(gg_unit_n00G_0002, 'ACah')
    UnitAddAbility(gg_unit_n00G_0078, 'ACah')
    UnitAddAbility(gg_unit_n00G_0077, 'ACah')
    TriggerSleepAction(2)
    SetUnitOwner(gg_unit_n00G_0079, Player(10), false)
    SetUnitOwner(gg_unit_n00G_0002, Player(10), false)
    SetUnitOwner(gg_unit_n00G_0078, Player(10), false)
    SetUnitOwner(gg_unit_n00G_0077, Player(10), false)
    IssuePointOrderLoc( gg_unit_n00G_0079, "attack", GetRectCenter(gg_rct_Rect_142) )
    IssuePointOrderLoc( gg_unit_n00G_0002, "attack", GetRectCenter(gg_rct_Rect_142) )
    IssuePointOrderLoc( gg_unit_n00G_0078, "attack", GetRectCenter(gg_rct_Rect_142) )
    IssuePointOrderLoc( gg_unit_n00G_0077, "attack", GetRectCenter(gg_rct_Rect_142) )
    SetUnitInvulnerable(gg_unit_n00G_0079, false)
    SetUnitInvulnerable(gg_unit_n00G_0077, false)
    SetUnitInvulnerable(gg_unit_n00G_0078, false)
    SetUnitInvulnerable(gg_unit_n00G_0002, false)
endfunction

//===========================================================================
trigger gg_trg_Enters_Boss_Arena = CreateTrigger()

function InitTrig_Enters_Boss_Arena
    TriggerRegisterEnterRectSimple(gg_trg_Enters_Boss_Arena, gg_rct_Rect_142)
    TriggerAddCondition(gg_trg_Enters_Boss_Arena, Condition(function Trig_Boss_Intro_Conditions))
    TriggerAddAction(gg_trg_Enters_Boss_Arena, function Trig_Enters_Boss_Arena_Actions)
endfunction
