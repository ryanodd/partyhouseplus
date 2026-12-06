if (state == 0 || state == 1)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else if (speed > 0)
    {
        speed -= 0.2;
    }
    else
    {
        speed = 0;
        
        if (state == 0)
            state = 3;
        else
            state = 2;
    }
}
else if (state == 2)
{
    direction = rand(1, 360);
    speed = 0.5;
    miscCount = 60;
    state = 0;
}
else if (state == 3)
{
    direction = point_direction(x, y, node.x, node.y);
    speed = 0.5;
    miscCount = 60;
    state = 1;
}

if (instance_place(x + hspeed, y, obj_floor))
{
    direction = rand(1, 360);
    speed = 0;
}

if (instance_place(x, y + vspeed, obj_floor))
{
    direction = rand(1, 360);
    speed = 0;
}

if (hspeed < 0)
    faceLeft = true;
else if (hspeed > 0)
    faceLeft = false;
