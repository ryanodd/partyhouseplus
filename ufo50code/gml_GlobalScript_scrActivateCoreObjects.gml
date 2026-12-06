function scrActivateCoreObjects()
{
    instance_activate_object(oScreenHandler);
    instance_activate_object(oAudioHandler);
    instance_activate_object(oController);
    instance_activate_object(oAchManager);
    instance_activate_object(oIdleTimer);
    
    if (!global.paused)
        instance_activate_object(oGame);
}
