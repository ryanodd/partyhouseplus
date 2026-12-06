if (state == 1)
{
    if (place_meeting(x, y - 1, o24_Player) || place_meeting(x, y - 1, o24_eFool))
    {
        if (!verify(dad))
        {
            instance_destroy();
            exit;
        }
        
        if (dad.state == 0)
        {
            with (o24_Mas)
                scrSfx(soundSpearTrapSwitch, 50);
            
            state = 0;
            image_index = 0;
            dad.preTrigger = id;
            dad.state = 5;
        }
    }
}
