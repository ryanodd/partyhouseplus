if (invincibility > 0)
    invincibility--;

if (blink > 0)
    blink--;

if (state == 0)
{
    if (point_distance(x, y, o15_Player.x, o15_Player.y) < 64)
        state = 1;
    
    if (!instance_place(x, y - 8, o15__Platform) && !instance_place(x, y - 8, o15__JumpThru))
        state = 1;
}
else if (state == 1)
{
    sprite_index = s15_BatFly;
    direction = point_direction(x, y, o15_Player.x, o15_Player.y);
    speed = 1;
    
    if (direction > 90 && direction < 270)
        faceLeft = true;
    
    if (direction < 90)
        faceLeft = false;
    
    if (direction > 270)
        faceLeft = false;
    
    if (instance_place(x + hspeed, y, obj_floor))
        hspeed = 0;
    
    if (instance_place(x, y + vspeed, obj_floor))
        vspeed = 0;
}
