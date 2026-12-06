if (invincibility > 0)
    invincibility -= 1;

if (blink > 0)
    blink -= 1;

if (state == 0)
{
    if (vspeed > -1)
        vspeed -= 0.05;
    
    if (hspeed != 0)
        hspeed = approach(hspeed, 0, 0.1);
    else
        state = 1;
}
else if (state == 1)
{
    direction = point_direction(x, y, o15_Player.x, o15_Player.y);
    speed = 1;
    
    if (direction > 90 && direction < 270)
        faceLeft = true;
    
    if (direction < 90)
        faceLeft = false;
    
    if (direction > 270)
        faceLeft = false;
}

if (instance_place(x + hspeed, y, obj_floor))
    hspeed = 0;

if (instance_place(x, y + vspeed, obj_floor))
    vspeed = 0;
