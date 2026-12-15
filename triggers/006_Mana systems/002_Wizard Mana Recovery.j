//===========================================================================
// Trigger: Wizard Mana Recovery
// // Wizard Mana recovery
// // May 21 2009
// // Ray Maloney
// 
// // These Mana Systems are custom, and replace the default WC3 Mana recovery based on INT Score.
// // they will likely need adjustment in numbers, and may end up being tied into character stats instead of being
// // set numbers based on class.
// 
// 1. The Wizard Recovers Mana at a rate of 5 per 2 seconds.
//===========================================================================
function Trig_Wizard_Mana_Recovery_Actions
    group l__g1
    unit l__u1
    l__g1 = GetUnitsOfTypeIdAll('Hamg')
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        if GetUnitAbilityLevel(l__u1, 'AHab') == 0 then
            SetUnitManaBJ(l__u1, GetUnitStateSwap(UNIT_STATE_MANA, l__u1) + 1.00)
        else
            if GetUnitAbilityLevel(l__u1, 'AHab') == 1 then
                SetUnitManaBJ(l__u1, GetUnitStateSwap(UNIT_STATE_MANA, l__u1) + 2.00)
            else
                if GetUnitAbilityLevel(l__u1, 'AHab') == 2 then
                    SetUnitManaBJ(l__u1, GetUnitStateSwap(UNIT_STATE_MANA, l__u1) + 3.00)
                else
                    if GetUnitAbilityLevel(l__u1, 'AHab') == 3 then
                        SetUnitManaBJ(l__u1, GetUnitStateSwap(UNIT_STATE_MANA, l__u1) + 4.00)
                    else
                        if GetUnitAbilityLevel(l__u1, 'AHab') == 4 then
                            SetUnitManaBJ(l__u1, GetUnitStateSwap(UNIT_STATE_MANA, l__u1) + 5.00)
                        else
                            if GetUnitAbilityLevel(l__u1, 'AHab') == 5 then
                                SetUnitManaBJ(l__u1, GetUnitStateSwap(UNIT_STATE_MANA, l__u1) + 6.00)
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endloop
    DestroyGroup(l__g1)
endfunction

//===========================================================================
trigger gg_trg_Wizard_Mana_Recovery = CreateTrigger()

function InitTrig_Wizard_Mana_Recovery
    TriggerRegisterTimerEvent(gg_trg_Wizard_Mana_Recovery, 0.60, true)
    TriggerAddAction(gg_trg_Wizard_Mana_Recovery, function Trig_Wizard_Mana_Recovery_Actions)
endfunction
