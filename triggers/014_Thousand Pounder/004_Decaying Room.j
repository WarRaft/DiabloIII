
//===========================================================================
// Trigger: Decaying Room
//===========================================================================
function Trig_Decaying_Room_Actions
    group l__g1
    unit l__u1
    udg_RainOfFire_No = GetRandomInt(1, 12)
    if udg_RainOfFire_No == 1 then
        udg_FireRegion = gg_rct_Rect_186
    endif
    if udg_RainOfFire_No == 2 then
        udg_FireRegion = gg_rct_Rect_183
    endif
    if udg_RainOfFire_No == 3 then
        udg_FireRegion = gg_rct_Rect_185
    endif
    if udg_RainOfFire_No == 4 then
        udg_FireRegion = gg_rct_Rect_083
    endif
    if udg_RainOfFire_No == 5 then
        udg_FireRegion = gg_rct_Rect_184
    endif
    if udg_RainOfFire_No == 6 then
        udg_FireRegion = gg_rct_Rect_082
    endif
    if udg_RainOfFire_No == 7 then
        udg_FireRegion = gg_rct_Rect_081
    endif
    if udg_RainOfFire_No == 8 then
        udg_FireRegion = gg_rct_Rect_187
    endif
    if udg_RainOfFire_No == 9 then
        udg_FireRegion = gg_rct_Rect_191
    endif
    if udg_RainOfFire_No == 10 then
        udg_FireRegion = gg_rct_Rect_190
    endif
    if udg_RainOfFire_No == 11 then
        udg_FireRegion = gg_rct_Rect_189
    endif
    if udg_RainOfFire_No == 12 then
        udg_FireRegion = gg_rct_Rect_188
    endif
    AddSpecialEffectLocBJ(GetRectCenter(udg_FireRegion), "Doodads\\Cinematic\\CavernDust\\CavernDust.mdl")
    udg_RainOfFire = bj_lastCreatedEffect
    TriggerSleepAction(1.00)
    AddSpecialEffectLocBJ(GetRectCenter(udg_FireRegion), "Objects\\Spawnmodels\\Other\\NeutralBuildingExplosion\\NeutralBuildingExplosion.mdl")
    udg_rock_slide = bj_lastCreatedEffect
    udg_BossDamageGroup[0] = GetUnitsInRangeOfLocMatching(200.00, GetRectCenter(udg_FireRegion), Condition(function Trig_SK_Inferno_1_Filter1))
    l__g1 = CreateGroup()
    GroupAddGroup(udg_BossDamageGroup[0], l__g1)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        SetUnitLifeBJ(l__u1, GetUnitStateSwap(UNIT_STATE_LIFE, l__u1) - 280.00)
    endloop
    DestroyGroup(l__g1)
    TriggerSleepAction(1.00)
    DestroyEffect(udg_RainOfFire)
    DestroyEffect(udg_rock_slide)
endfunction

//===========================================================================
trigger gg_trg_Decaying_Room = CreateTrigger()

function InitTrig_Decaying_Room
    DisableTrigger(gg_trg_Decaying_Room)
    TriggerRegisterTimerEvent(gg_trg_Decaying_Room, 2.20, true)
    TriggerAddAction(gg_trg_Decaying_Room, function Trig_Decaying_Room_Actions)
endfunction
