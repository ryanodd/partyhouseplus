event_inherited();

if (global.textboxExists || invincibility < 0)
    exit;

if (state == -1)
{
    speed = 0;
    
    if (scrDistToPlayer() < 128)
        state = 0;
}
else if (state == 0)
{
    direction = scrIRandomRange(1, 360);
    speed = 2;
    state = 1;
}
else if (state == 1)
{
    if (speed > 0)
    {
        speed -= 0.1;
    }
    else
    {
        miscCount = 10;
        state = 2;
    }
}
else if (state == 2)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        if (scrIRandomRange(1, 2) == 1)
            direction = point_direction(x, y, oPlayer.x, oPlayer.y);
        else
            direction = scrIRandomRange(1, 360);
        
        speed = 2;
        state = 1;
    }
}

if (instance_place(x + hspeed, y, obj_floor))
    hspeed = 0;

if (instance_place(x, y + vspeed, obj_floor))
    vspeed = 0;
