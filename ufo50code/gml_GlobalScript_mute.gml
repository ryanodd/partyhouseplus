function mute()
{
    var currSfx = argument[0];
    var fadeOutTime = 30;
    
    if (argument_count > 1)
        fadeOutTime = argument[1];
    
    if (is_undefined(currSfx) || is_undefined(global.SFX))
        exit;
    
    if (audio_get_name(currSfx) == audio_get_name(global.SFX_BUFFERED))
    {
        global.SFX_BUFFERED = -1;
        global.SFX_PRIORITY = 0;
    }
    
    if (audio_get_name(currSfx) == audio_get_name(global.SFX))
    {
        if (audio_is_playing(global.SFX))
        {
            audio_sound_gain(global.SFX, 0.7, 0);
            audio_sound_gain(global.SFX, 0, fadeOutTime);
            global.SFX = -1;
            global.SFX_PRIORITY = 0;
        }
    }
}
