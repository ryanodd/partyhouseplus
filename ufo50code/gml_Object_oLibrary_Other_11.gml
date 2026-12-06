SUB_INIT = 0;
SUB_WAIT = 1;
SUB_EXIT = 2;
SUB_BACK = 3;

if (substate == SUB_INIT)
{
    with (oAudioHandler)
    {
        if (audio_is_playing(bgmCracktro))
            audio_stop_sound(bgmCracktro);
        
        bgmLxStinger = audio_play_sound(bgm00_stingLX, 100, false);
    }
    
    scrSwitchSub(SUB_WAIT);
}
else if (substate == SUB_WAIT)
{
    if (stateCounter++ > 252)
        scrSwitchSub(SUB_EXIT);
}
else if (substate == SUB_EXIT)
{
    unload_datagroup(52, true, false);
    scrSwitchState(STATE_INTRO);
}
