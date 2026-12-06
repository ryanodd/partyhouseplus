function scrTitleStart()
{
    screenShakeCount = screenShakeCountMax;
    
    with (oAudioHandler)
        libraryBgmDelay = 64;
    
    with (instance_create_depth(48, 216, -2, oTitleLeaves))
        vspeed = -4;
    
    instance_create_depth(96, 216, -2, oTitleLeaves);
    instance_create_depth(288, 216, -2, oTitleLeaves);
    
    with (instance_create_depth(336, 216, -2, oTitleLeaves))
        vspeed = -4;
}
