if (!init)
{
    if (place_meeting(x, y, o03_Water))
        sprite_index = s03_eBouncerWet;
    
    if (place_meeting(x - 8, y, oBlockPar))
        direction = 0;
    else
        direction = 90;
    
    init = true;
}

if (phase == 0)
{
    var _x = x + lengthdir_x(4, direction);
    var _y = y + lengthdir_y(4, direction);
    var wall = instance_place(_x, _y, oBlockPar);
    
    if (!verify(wall))
    {
        x += lengthdir_x(1, direction);
        y += lengthdir_y(1, direction);
    }
    else
    {
        image_speed = 0;
        image_index = 0;
        phase = 1;
    }
}
else if (phase == 1)
{
    if (t++ >= 120)
    {
        t = 0;
        image_speed = 0.2;
        direction = scrWrap(direction + 180, 360);
        phase = 0;
    }
}
