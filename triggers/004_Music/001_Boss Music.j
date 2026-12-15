//===========================================================================
// Trigger: Boss Music
//===========================================================================
function Trig_Boss_Music_Actions
    PlayMusicBJ(gg_snd_D3W)
endfunction

//===========================================================================
trigger gg_trg_Boss_Music = CreateTrigger()

function InitTrig_Boss_Music
    DisableTrigger(gg_trg_Boss_Music)
    TriggerRegisterTimerEvent(gg_trg_Boss_Music, 34.00, true)
    TriggerAddAction(gg_trg_Boss_Music, function Trig_Boss_Music_Actions)
endfunction
