function scr48_TriggerMessage(arg0, arg1, arg2)
{
    with (o48_Spaceman)
    {
        deltaX = 0;
        deltaY = 0;
        disableMovement = true;
    }
    
    with (o48_Game)
    {
        openMessage = true;
        speaker = arg2;
        
        if (arg0 != -1)
            scr48_MessageLocal(arg0, arg1);
    }
}
