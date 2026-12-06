with (o45__Game)
{
    if (state != 2 || modeTransition != 0)
        exit;
}

if (!instance_exists(oTextBox))
{
    with (instance_create(x + 8, 844, oFX_CloudPuff))
    {
        hspeed = 2;
        depth = 100;
    }
    
    with (instance_create(x - 8, 844, oFX_CloudPuff))
    {
        hspeed = -2;
        depth = 100;
    }
    
    alarm[0] = 60;
}
