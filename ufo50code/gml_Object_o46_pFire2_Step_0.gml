event_inherited();

if (hit)
    exit;

var wall = instance_place(x, y, oBlockPar);

if (verify(wall))
{
    if (bounce < 1)
    {
        bounce++;
        
        while (place_meeting(x, y, oBlockPar))
        {
            x -= lengthdir_x(1, direction);
            y -= lengthdir_y(1, direction);
        }
        
        if (place_meeting(x, y + 1, oBlockPar) || place_meeting(x, y - 1, oBlockPar))
            vspeed *= -1;
        else
            hspeed *= -1;
    }
    else
    {
        instance_destroy();
        exit;
    }
}

if (!scrOnScreenEx(0))
{
    instance_destroy();
    exit;
}
