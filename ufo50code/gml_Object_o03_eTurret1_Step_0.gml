if (!init)
{
    if (instance_place(x, y, oBlockD1))
    {
        dir = 135;
        x -= 4;
        y -= 4;
    }
    else if (instance_place(x, y, oBlockD2))
    {
        dir = 45;
        x += 4;
        y -= 4;
    }
    else if (instance_place(x, y, oBlockD3))
    {
        dir = 315;
        x += 4;
        y += 4;
    }
    else
    {
        dir = 225;
        x -= 4;
        y += 4;
    }
    
    xx = x + 8;
    yy = y + 8;
    init = true;
}

if (state == 0)
{
    if (t++ >= 110)
    {
        t = 0;
        image_index = 1;
        state++;
    }
}
else if (state == 1)
{
    if (t++ >= 10)
    {
        t = 0;
        image_index = 2;
        state++;
    }
}
else if (state == 2)
{
    if (t++ >= 30)
    {
        with (o03_Mas)
            scrSfx(soundTurretShot, 30);
        
        t = 0;
        image_index = 0;
        image_speed = 0.2;
        var _x = xx + lengthdir_x(10, dir);
        var _y = yy + lengthdir_y(10, dir);
        var bullet = instance_create(_x, _y, o03_eBullet);
        bullet.direction = dir;
        bullet.speed = 4;
        bullet.sprite_index = s03_eBullet9;
        bullet.image_speed = 0;
        
        if (dir == 135 || dir == 315)
            bullet.image_index = 1;
        
        state = 0;
    }
}
