//===========================================================================
// Trigger: Barbarian Mana Leak
// // Barbarian Mana Leak
// // May 21 2009
// // Ray Maloney
// 
// // These Mana Systems are custom, and replace the default WC3 Mana recovery based on INT Score.
// // they will likely need adjustment in numbers, and may end up being tied into character stats instead of being
// // set numbers based on class.
// 
// 1. Barbarian loses mana at a rate of 6 mana per second.
// 2. If there is a cooldown on the mana drain due to attacking or leveling up, drain the cooldown before touching the actual mana.
//===========================================================================
function Trig_Barbarian_Mana_Leak_Actions
    group l__g1
    unit l__u1
    l__g1 = GetUnitsOfTypeIdAll('Otch')
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        if udg_BarbarianRageDrainTimr[GetConvertedPlayerId(GetOwningPlayer(l__u1))] == 0 then
            SetUnitManaBJ(l__u1, GetUnitStateSwap(UNIT_STATE_MANA, l__u1) - 1.00)
        else
            udg_BarbarianRageDrainTimr[GetConvertedPlayerId(GetOwningPlayer(l__u1))] = udg_BarbarianRageDrainTimr[GetConvertedPlayerId(GetOwningPlayer(l__u1))] - 1
        endif
    endloop
    DestroyGroup(l__g1)
endfunction

//===========================================================================
trigger gg_trg_Barbarian_Mana_Leak = CreateTrigger()

function InitTrig_Barbarian_Mana_Leak
    TriggerRegisterTimerEvent(gg_trg_Barbarian_Mana_Leak, 0.17, true)
    TriggerAddAction(gg_trg_Barbarian_Mana_Leak, function Trig_Barbarian_Mana_Leak_Actions)
endfunction
