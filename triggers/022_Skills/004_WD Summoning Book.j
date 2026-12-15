//===========================================================================
// Trigger: WD Summoning Book
//===========================================================================
function Trig_WD_Summoning_Book_Conditions returns boolean
    return not ( not ( GetLearnedSkill() == 'A03V' ) )
endfunction

function Trig_WD_Summoning_Book_Actions
    TriggerSleepAction(0.10)
    if GetUnitAbilityLevel(GetTriggerUnit(), 'A03V') == 1 then
        SetUnitAbilityLevel(GetTriggerUnit(), 'A03W', 1)
    endif
    if GetUnitAbilityLevel(GetTriggerUnit(), 'A03V') == 2 then
        SetUnitAbilityLevel(GetTriggerUnit(), 'A03W', 2)
    endif
    if GetUnitAbilityLevel(GetTriggerUnit(), 'A03V') == 3 then
        SetUnitAbilityLevel(GetTriggerUnit(), 'A03W', 3)
    endif
    if GetUnitAbilityLevel(GetTriggerUnit(), 'A03V') == 4 then
        SetUnitAbilityLevel(GetTriggerUnit(), 'A03W', 4)
    endif
    if GetUnitAbilityLevel(GetTriggerUnit(), 'A03V') == 5 then
        SetUnitAbilityLevel(GetTriggerUnit(), 'A03W', 5)
    endif
endfunction

//===========================================================================
trigger gg_trg_WD_Summoning_Book = CreateTrigger()

function InitTrig_WD_Summoning_Book
    TriggerRegisterAnyUnitEventBJ(gg_trg_WD_Summoning_Book, EVENT_PLAYER_HERO_SKILL)
    TriggerAddCondition(gg_trg_WD_Summoning_Book, Condition(function Trig_WD_Summoning_Book_Conditions))
    TriggerAddAction(gg_trg_WD_Summoning_Book, function Trig_WD_Summoning_Book_Actions)
endfunction
