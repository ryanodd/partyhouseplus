if (global.paused)
    exit;

if (audio_exists(global.SFX_BUFFERED))
{
    var _SFX_BUFFERED = global.SFX_BUFFERED;
    var _SFX_PRIORITY = global.SFX_PRIORITY;
    
    if (audio_get_name(global.SFX_BUFFERED) == audio_get_name(global.SFX))
        mute(global.SFX, 15);
    else
        mute(global.SFX);
    
    global.SFX_BUFFERED = _SFX_BUFFERED;
    global.SFX_PRIORITY = _SFX_PRIORITY;
    global.SFX = audio_play_sound(global.SFX_BUFFERED, global.SFX_PRIORITY, global.SFX_LOOP);
    global.SFX_ARRAY[global.SFX_ARRAY_SIZE] = global.SFX;
    global.SFX_ARRAY_SIZE++;
    global.SFX_BUFFERED = -1;
}
