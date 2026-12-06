function scrBGM()
{
    var myBgm = argument[0];
    var loop = true;
    
    if (argument_count > 1)
        loop = argument[1];
    
    muteBGM();
    
    if (global.attractMode)
        return -4;
    
    global.BGM = audio_play_sound(myBgm, 100, loop);
    return global.BGM;
}
