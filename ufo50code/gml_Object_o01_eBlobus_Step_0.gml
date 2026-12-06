event_inherited();

if (state == 0)
{
    image_speed = 0.1;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        image_speed = 0.2;
        hspd = 0;
        state = 1;
        moveCount = 30;
    }
}
else if (state == 1)
{
    if (instance_exists(o01__Player))
    {
        if (moveCount > 0)
            moveCount -= 1;
        else if (point_distance(x, y, o01__Player.x, o01__Player.y) < 128)
            state = 2;
    }
}
else if (state == 2)
{
    hspd = 0;
    
    if (!instance_exists(o01__Player))
    {
        state = 0;
    }
    else if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        if (scrOnScreenEx(0))
            scrSfx(sfx_shot08, 21);
        
        var obj = instance_create(x - 8, y + 4, o01_FireballBig);
        obj.direction = point_direction(obj.x, obj.y, x - 32, (y + 20) - (shotCount * 8));
        obj.speed = 1;
        obj = instance_create(x + 8, y + 4, o01_FireballBig);
        obj.direction = point_direction(obj.x, obj.y, x + 32, (y + 20) - (shotCount * 8));
        obj.speed = 1;
        shotCount += 1;
        
        if (shotCount >= shotCountMax)
        {
            shotCount = 0;
            state = 0;
            moveCount = 30;
        }
        else
        {
            moveCount = 10;
        }
    }
}
