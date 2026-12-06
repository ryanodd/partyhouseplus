function muteBGM()
{
    if (audio_exists(global.BGM))
    {
        if (audio_is_playing(global.BGM))
            audio_stop_sound(global.BGM);
        
        global.BGM = -1;
    }
}
