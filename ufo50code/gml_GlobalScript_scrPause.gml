function scrPause(arg0)
{
    if (global.paused)
        exit;
    
    global.paused = true;
    global.prePauseFont = global.currFont;
    game_set_speed(60, gamespeed_fps);
    
    if (audio_exists(global.SFX))
    {
        if (audio_is_playing(global.SFX))
            audio_pause_sound(global.SFX);
    }
    
    if (audio_exists(global.BGM))
    {
        if (audio_is_playing(global.BGM))
            audio_pause_sound(global.BGM);
    }
    
    var pauseMenu = instance_create_depth(room_width + 16, 0, 0, oPauseMenu);
    
    with (pauseMenu)
    {
        player = arg0;
        joySlot = global.joySlot[arg0];
    }
    
    with (pauseMenu)
    {
        instNum = instance_count;
        
        for (var i = instNum; i > 0; i--)
            instId[i - 1] = instance_find(-3, i - 1);
        
        instance_deactivate_all(true);
        scrActivateCoreObjects();
        instance_activate_object(oLibraryBG);
        instance_activate_object(oMemPage);
        instance_activate_object(oSaveIcon);
        event_perform(ev_step, ev_step_begin);
    }
}
