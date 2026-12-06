SUB_INIT = 0;
SUB_LOGO = 1;

if (substate == SUB_INIT)
{
    titleStarCount = 0;
    global.drawLibraryBG = false;
    
    with (oIcon)
        instance_destroy();
    
    scrSwitchSub(SUB_LOGO);
}
else if (substate == SUB_LOGO)
{
    if (screenShakeCount > 0)
        screenShakeCount--;
    
    parallaxCounter += PARALLAX_SPEED;
    
    if (fire1pressed)
    {
        with (oAudioHandler)
        {
            if (libraryBgmPlaying)
            {
                if (audio_is_playing(bgmLibraryNormal))
                    audio_sound_gain(bgmLibraryNormal, 0, 1000);
                
                if (audio_is_playing(bgmLibraryGarden))
                    audio_sound_gain(bgmLibraryGarden, 0, 1000);
                
                if (audio_is_playing(bgmLibraryInfinity))
                    audio_sound_gain(bgmLibraryInfinity, 0, 1000);
                
                introStingerState = 0;
                libraryBgmPlaying = false;
            }
        }
        
        with (oTitleLeaves)
            instance_destroy();
        
        scrSwitchState(STATE_INTRO);
    }
    
    if (fire2pressed)
    {
        scrSfxLibrary(soundTitleConfirm);
        
        with (oTitleLeaves)
            instance_destroy();
        
        scrSwitchState(STATE_PROFILE);
    }
}
