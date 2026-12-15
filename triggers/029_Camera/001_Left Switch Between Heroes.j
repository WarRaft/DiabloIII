// @vjass.enable=1
//TESH.scrollpos=0
//TESH.alwaysfold=0
function Trig_Left_Switch_Between_Heroes_Actions
integer r=0
if not udg_HeroIsRevivable[GetConvertedPlayerId(GetTriggerPlayer())] then
    loop
        r=r+1
if r==7 then
            r=1
            udg_PlayerViewing[GetConvertedPlayerId(GetTriggerPlayer())]=r
        endif
        udg_PlayerViewing[GetConvertedPlayerId(GetTriggerPlayer())]=r
        exitwhen udg_PlayerViewing[GetConvertedPlayerId(GetTriggerPlayer())]==r and not udg_HeroIsRevivable[r]
    endloop
endif
endfunction

//===========================================================================
function InitTrig_Left_Switch_Between_Heroes
    gg_trg_Left_Switch_Between_Heroes = CreateTrigger( )
    TriggerRegisterPlayerKeyEventBJ( gg_trg_Left_Switch_Between_Heroes, Player(0), bj_KEYEVENTTYPE_RELEASE, bj_KEYEVENTKEY_LEFT )
    TriggerRegisterPlayerKeyEventBJ( gg_trg_Left_Switch_Between_Heroes, Player(1), bj_KEYEVENTTYPE_RELEASE, bj_KEYEVENTKEY_LEFT )
    TriggerRegisterPlayerKeyEventBJ( gg_trg_Left_Switch_Between_Heroes, Player(2), bj_KEYEVENTTYPE_RELEASE, bj_KEYEVENTKEY_LEFT )
    TriggerRegisterPlayerKeyEventBJ( gg_trg_Left_Switch_Between_Heroes, Player(3), bj_KEYEVENTTYPE_RELEASE, bj_KEYEVENTKEY_LEFT )
    TriggerRegisterPlayerKeyEventBJ( gg_trg_Left_Switch_Between_Heroes, Player(4), bj_KEYEVENTTYPE_RELEASE, bj_KEYEVENTKEY_LEFT )
    TriggerRegisterPlayerKeyEventBJ( gg_trg_Left_Switch_Between_Heroes, Player(5), bj_KEYEVENTTYPE_RELEASE, bj_KEYEVENTKEY_LEFT )
    TriggerAddAction( gg_trg_Left_Switch_Between_Heroes, function Trig_Left_Switch_Between_Heroes_Actions )
endfunction
