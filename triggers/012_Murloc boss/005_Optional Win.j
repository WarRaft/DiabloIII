// The trigger is off: its code is left out of the map's script.
// //===========================================================================
// // Trigger: Optional Win
// //===========================================================================
// function Trig_Optional_Win_Conditions returns boolean
//     if ( not ( ( GetUnitTypeId(GetTriggerUnit()) == 'nmsc' ) ) ) then
//         return false
//     endif
//     return true
// endfunction
//
// function Trig_Optional_Win_Actions
//     SetUnitOwner(gg_unit_nmsc_0034, Player(PLAYER_NEUTRAL_PASSIVE), false)
//     SetUnitPathing(gg_unit_nmsc_0034, false)
//     UnitRemoveBuffsBJ(bj_REMOVEBUFFS_ALL, GetTriggerUnit())
//     SetUnitTurnSpeedBJ(GetTriggerUnit(), 0.00)
//     IssuePointOrderLocBJ(gg_unit_nmsc_0034, "move", GetRectCenter(gg_rct_Rect_213))
//     TriggerSleepAction(2.00)
//     KillUnit(gg_unit_nmsc_0034)
// endfunction
//
// //===========================================================================
// trigger gg_trg_Optional_Win = CreateTrigger()
//
// function main
//     TriggerRegisterEnterRectSimple(gg_trg_Optional_Win, gg_rct_Rect_212)
//     TriggerAddCondition(gg_trg_Optional_Win, Condition(function Trig_Optional_Win_Conditions))
//     TriggerAddAction(gg_trg_Optional_Win, function Trig_Optional_Win_Actions)
// endfunction
