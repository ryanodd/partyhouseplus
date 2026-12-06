if (state == 1)
{
    if (t++ == 2)
    {
        t = 0;
        image_index++;
        
        if (step++ == 2)
            instance_destroy();
    }
}
else if (state == 10)
{
    if (t++ == 2)
    {
        t = 0;
        image_index--;
        
        if (step++ == 1)
        {
            with (o16_Mas)
                scrSfx(soundSwitchDoorClose, 50);
            
            with (dad)
                state = STATE_IDLE;
            
            step = 0;
            image_index = 0;
            state = 0;
        }
    }
}
