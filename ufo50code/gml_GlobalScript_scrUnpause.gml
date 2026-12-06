function scrUnpause()
{
    if (!global.paused)
        exit;
    
    global.paused = false;
    scrSetFont(global.prePauseFont);
    
    if (audio_exists(global.SFX))
        audio_resume_sound(global.SFX);
    
    if (audio_exists(global.BGM))
        audio_resume_sound(global.BGM);
    
    if (global.needToSaveConfig == true)
    {
        scrSaveConfig();
        global.needToSaveConfig = false;
    }
    
    if (global.needToSaveProfileSettings == true)
    {
        scrSaveProfile();
        global.needToSaveProfileSettings = false;
    }
    
    with (oPauseMenu)
    {
        for (var i = 0; i < instNum; i++)
            instance_activate_object(instId[i]);
        
        instance_activate_object(oPet_Item);
        
        with (oMemPage)
            instance_destroy();
        
        instance_destroy();
    }
}
