for (var i = 0; i < global.SFX_ARRAY_SIZE; i++)
{
    var currSFX = global.SFX_ARRAY[i];
    
    if (!audio_is_playing(currSFX) || audio_sound_get_gain(currSFX) == 0)
    {
        audio_stop_sound(currSFX);
        global.SFX_ARRAY_SIZE--;
        
        for (var j = i; j < global.SFX_ARRAY_SIZE; j++)
            global.SFX_ARRAY[j] = global.SFX_ARRAY[j + 1];
        
        i--;
        
        if (currSFX == global.SFX)
        {
            global.SFX = -1;
            global.SFX_PRIORITY = 0;
        }
    }
}
