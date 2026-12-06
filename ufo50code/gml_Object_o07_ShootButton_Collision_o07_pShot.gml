if (!on)
{
    on = true;
    alarm[0] = 10;
    image_index = 1;
    var _done = true;
    
    with (o07_ShootButton)
    {
        if (id != other.id)
        {
            if (!on && myScreen == other.myScreen)
            {
                _done = false;
                alarm[0] = -1;
            }
        }
    }
    
    if (_done)
    {
        with (o07__Game)
            scrSfx(soundButtonToggleOn, 40);
        
        alarm[0] = -1;
        image_index = 1;
        
        with (o07_SwitchWall)
        {
            if (myScreen == other.myScreen)
                active = false;
        }
        
        with (o07_ShootButton)
        {
            if (id != other.id)
            {
                if (on && myScreen == other.myScreen)
                {
                    alarm[0] = -1;
                    image_index = 1;
                }
            }
        }
    }
}

with (other.id)
{
    if (!phase)
    {
        instance_create(x, y, oFX_WhiteBall);
        instance_destroy();
    }
}
