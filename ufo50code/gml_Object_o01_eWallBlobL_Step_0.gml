event_inherited();

if (direction == 90)
{
    if (!place_meeting(x + tx, y - sprite_height, obj_floor))
        direction = 270;
    
    if (place_meeting(x, y - 1, obj_floor))
        direction = 270;
}
else if (direction == 270)
{
    if (!place_meeting(x + tx, y + sprite_height, obj_floor))
        direction = 90;
    
    if (place_meeting(x, y + 1, obj_floor))
        direction = 90;
}

if (shotCount > 0)
{
    shotCount -= 1;
}
else if (instance_exists(o01__Player) && point_distance(x, y, o01__Player.x, o01__Player.y) < 96)
{
    var shoot = false;
    
    if (leftWall)
    {
        if (o01__Player.x > (x + 16))
            shoot = true;
    }
    else if (o01__Player.x < (x - 16))
    {
        shoot = true;
    }
    
    if (shoot)
    {
        if (scrOnScreenEx(0))
            scrSfx(sfx_shot07, 10);
        
        var obj = instance_create(x, y, o01_Fireball);
        obj.direction = point_direction(obj.x, obj.y, o01__Player.x, o01__Player.y);
        obj.speed = 1;
        shotCount = shotCountMax;
    }
}
