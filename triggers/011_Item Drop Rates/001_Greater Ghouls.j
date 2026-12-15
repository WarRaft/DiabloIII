// The trigger is off: its code is left out of the map's script.
// //===========================================================================
// // Trigger: Greater Ghouls
// //===========================================================================
// function Trig_Greater_Ghouls_Conditions returns boolean
//     if ( not ( ( GetUnitTypeId(GetTriggerUnit()) == 'nmcf' ) ) ) then
//         return false
//     endif
//     return true
// endfunction
//
// function Trig_Greater_Ghouls_Actions
//     udg_Item_Drops = GetRandomInt(1, 14)
//     if ( ( udg_Item_Drops == 1 ) ) then
//         CreateItemLoc('I003', GetUnitLoc(GetTriggerUnit()))
//     else
//         DoNothing()
//     endif
// endfunction
//
// //===========================================================================
// trigger gg_trg_Greater_Ghouls = CreateTrigger()
//
// function main
//     TriggerRegisterAnyUnitEventBJ(gg_trg_Greater_Ghouls, EVENT_PLAYER_UNIT_DEATH)
//     TriggerAddCondition(gg_trg_Greater_Ghouls, Condition(function Trig_Greater_Ghouls_Conditions))
//     TriggerAddAction(gg_trg_Greater_Ghouls, function Trig_Greater_Ghouls_Actions)
// endfunction
