//===========================================================================
// Trigger: Witch Doctor Mana Recovery
// // Witch Doctor Mana recovery
// // May 21 2009
// // Ray Maloney
// 
// // These Mana Systems are custom, and replace the default WC3 Mana recovery based on INT Score.
// // they will likely need adjustment in numbers, and may end up being tied into character stats instead of being
// // set numbers based on class.
// 
// 1. The Witch doctor Recovers Mana at a rate of 5 per 3 seconds.
//===========================================================================
function Trig_Witch_Doctor_Mana_Recovery_Actions
    group l__g1
    unit l__u1
    l__g1 = GetUnitsOfTypeIdAll('Ulic')
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        SetUnitManaBJ(l__u1, GetUnitStateSwap(UNIT_STATE_MANA, l__u1) + 1.50)
    endloop
    DestroyGroup(l__g1)
endfunction

//===========================================================================
trigger gg_trg_Witch_Doctor_Mana_Recovery = CreateTrigger()

function InitTrig_Witch_Doctor_Mana_Recovery
    TriggerRegisterTimerEvent(gg_trg_Witch_Doctor_Mana_Recovery, 0.60, true)
    TriggerAddAction(gg_trg_Witch_Doctor_Mana_Recovery, function Trig_Witch_Doctor_Mana_Recovery_Actions)
endfunction
