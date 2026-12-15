//===========================================================================
// Trigger: Full refill
// // Levelup Health Refill
// // May 21 2009
// // Ray Maloney
// 
// // This system makes gaining a level give full health, like in diablo 1 & 2
// 
// 1. Gives Full Health and Mana to a character when they level up.
// 2. Gives Barbarian Mana Drain a cooldown of 10 seconds.
//===========================================================================
function Trig_Full_refill_Actions
    SetUnitLifePercentBJ(GetTriggerUnit(), 100)
    SetUnitManaPercentBJ(GetTriggerUnit(), 100)
    if IsUnitInGroup(GetTriggerUnit(), GetUnitsOfTypeIdAll('Otch')) then
        udg_BarbarianRageDrainTimr[GetConvertedPlayerId(GetOwningPlayer(GetTriggerUnit()))] = 59
    endif
    PlaySoundOnUnitBJ(gg_snd_Levelupcaster, 100, GetTriggerUnit())
endfunction

//===========================================================================
trigger gg_trg_Full_refill = CreateTrigger()

function InitTrig_Full_refill
    TriggerRegisterAnyUnitEventBJ(gg_trg_Full_refill, EVENT_PLAYER_HERO_LEVEL)
    TriggerAddAction(gg_trg_Full_refill, function Trig_Full_refill_Actions)
endfunction
