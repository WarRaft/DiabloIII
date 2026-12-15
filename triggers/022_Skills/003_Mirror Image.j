//===========================================================================
// Trigger: Mirror Image
//===========================================================================
function Trig_Mirror_Image_Conditions returns boolean
    return not ( not ( GetSpellAbilityId() == 'A043' ) )
endfunction

function Trig_Mirror_Image_Actions
    group l__g1
    unit l__u1
    l__g1 = GetUnitsOfPlayerMatching(GetOwningPlayer(GetTriggerUnit()), null)
    loop
        l__u1 = FirstOfGroup(l__g1)
        exitwhen l__u1 == null
        GroupRemoveUnit(l__g1, l__u1)
        SelectUnitAddForPlayer(l__u1, GetOwningPlayer(GetTriggerUnit()))
    endloop
    DestroyGroup(l__g1)
endfunction

//===========================================================================
trigger gg_trg_Mirror_Image = CreateTrigger()

function InitTrig_Mirror_Image
    TriggerRegisterAnyUnitEventBJ(gg_trg_Mirror_Image, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Mirror_Image, Condition(function Trig_Mirror_Image_Conditions))
    TriggerAddAction(gg_trg_Mirror_Image, function Trig_Mirror_Image_Actions)
endfunction
