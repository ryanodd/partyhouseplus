if (state == 0)
{
    if (scrOnScreenEx(0))
    {
        var tank = collision_rectangle(xAim, y, xAim + (384 * face), y + 15, oPlayer, 1, 1);
        
        if (tank)
        {
            if (tank.moveStep == 0)
                state = 1;
        }
    }
}
else if (state == 1)
{
    if (t++ == 29)
    {
        with (o16_Mas)
            scrSfx(soundSniperLaser, 40);
        
        t = 0;
        image_index = 1;
        var bullet = instance_create(x + xOff + (20 * face), y + 8, o16_Bullet01);
        
        if (face == 1)
            bullet.direction = 0;
        else
            bullet.direction = 180;
        
        bullet.speed = 6;
        scrFX(s16_FxShot, 1, x + xOff + (20 * face), y + 8);
        state = 2;
    }
}
else if (state == 2)
{
    if (t < 90)
    {
        t++;
    }
    else
    {
        t = 0;
        image_index = 0;
        state = 0;
    }
}
