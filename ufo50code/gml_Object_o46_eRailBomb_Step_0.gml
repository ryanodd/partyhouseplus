event_inherited();

if (photoed)
    exit;

if (state == 0)
{
    if ((direction % 180) == 0)
    {
        state = 5;
        image_index = 0;
    }
    else
    {
        state = 6;
        image_index = 2;
    }
}

if (state == 5)
{
    if (image_index >= 2)
        image_index = 0;
}
else if (state == 6)
{
    if (image_index >= 4 || image_index < 2)
        image_index = 2;
}

if (t++ == 2)
{
    t = 0;
    var xd = lengthdir_x(1, direction);
    var yd = lengthdir_y(1, direction);
    x += xd;
    y += yd;
    
    if (place_meeting(x + (3 * xd), y + (3 * yd), oBlockPar))
    {
        direction += 180;
        
        if (direction >= 360)
            direction -= 360;
    }
}
