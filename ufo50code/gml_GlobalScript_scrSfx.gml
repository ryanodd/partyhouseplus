function scrSfx()
{
    var currSfx = argument[0];
    var currPriority = argument[1];
    var currLoop = false;
    var currDominant = true;
    
    if (argument_count > 2)
        currLoop = argument[2];
    
    if (argument_count > 3)
        currDominant = argument[3];
    
    if (global.attractModeLibrary)
        return -1;
    
    if (currPriority < global.SFX_PRIORITY)
        return -1;
    
    if (!currDominant)
    {
        if (currPriority == global.SFX_PRIORITY)
            return -1;
        
        if (audio_get_name(currSfx) == audio_get_name(global.SFX))
            return -1;
    }
    
    global.SFX_BUFFERED = currSfx;
    global.SFX_PRIORITY = currPriority;
    global.SFX_LOOP = currLoop;
    global.SFX_MOTHER = id;
    return global.SFX_BUFFERED;
}
