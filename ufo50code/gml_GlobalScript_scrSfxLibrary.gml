function scrSfxLibrary(arg0)
{
    var _previousSound = currentSound;
    var _newSound = arg0;
    
    if (_previousSound != -1)
    {
        if (audio_is_playing(_previousSound))
            audio_sound_gain(_previousSound, 0.5, 0);
    }
    
    if (_newSound != -1)
        currentSound = audio_play_sound(_newSound, 50, false);
}
