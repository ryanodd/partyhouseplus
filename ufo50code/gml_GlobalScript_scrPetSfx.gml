function scrPetSfx(arg0)
{
    var _sound = arg0;
    
    if (!instance_exists(oPet_Buddy))
        return false;
    
    if (!oPet_Buddy.visible)
        return false;
    
    with (oLibrary)
    {
        if (state == STATE_GAMES && substate == SUB_PET_COLLECTION)
            return false;
    }
    
    scrSfxLibrary(_sound);
    sfxTrig = true;
    return true;
}
