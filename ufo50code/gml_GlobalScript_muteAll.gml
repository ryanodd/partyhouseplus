function muteAll()
{
    if (audio_exists(global.SFX))
    {
        if (audio_is_playing(global.SFX))
            audio_stop_sound(global.SFX);
    }
    
    if (audio_exists(global.BGM))
    {
        if (audio_is_playing(global.BGM))
            audio_stop_sound(global.BGM);
    }
    
    global.BGM = -1;
    global.SFX = -1;
    global.SFX_BUFFERED = -1;
    global.SFX_PRIORITY = 0;
    global.SFX_LOOP = false;
    global.SFX_ARRAY_SIZE = 0;
    global.SFX_ARRAY[0] = -1;
    global.SFX_MOTHER = -4;
}
