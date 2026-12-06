event_inherited();

if (!instance_exists(o01__Player))
{
    state = 0;
    speed = 0;
    
    if (scrOnScreenEx(8))
        vspeed = -0.25;
    
    exit;
}

if (o01__Player.hp < 1)
{
    state = 0;
    speed = 0;
    
    if (scrOnScreenEx(8))
        vspeed = -0.25;
    
    exit;
}

if (point_distance(x, y, o01__Player.x, o01__Player.y) > 192 || o01__Player.y < (y - 64))
{
    state = 0;
    speed = 0;
    exit;
}

if (state == 0)
{
    if (scrOnScreenEx(8))
        state = 1;
}
else if (state == 1)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 2;
        direction = round(point_direction(x, y, o01__Player.x, o01__Player.y + 16) / 20) * 20;
        speed = 1;
        moveCount = 60;
        
        if (o01__Player.y < y)
        {
            hspeed = 0;
            vspeed = -1;
        }
        else if (o01__Player.y < (y + 80))
        {
            vspeed = 0;
        }
    }
}
else if (state == 2)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (scrOnScreenEx(8))
    {
        speed = 0;
        t = 0;
        state = 3;
        moveCount = 30;
    }
}
else if (state == 3)
{
    speed = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        if (scrOnScreenEx(0))
            scrSfx(sfx_shot08, 21);
        
        scrCreateBulletSpread(o01_FireballBig, x, y, -1, o01__Player.x, o01__Player.y, 1, 30, 2);
        shotCount += 2;
        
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

if (instance_place(x + hspeed, y, obj_floor))
    hspeed = 0;

if (instance_place(x, y + vspeed, obj_floor))
    vspeed = 0;

if (hspeed < 0)
    faceLeft = true;
else if (hspeed > 0)
    faceLeft = false;
