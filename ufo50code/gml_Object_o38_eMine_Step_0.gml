if (!active)
    exit;

sine += 3;
sine = scrWrap(sine, 360);
ysin = dsin(sine) * 0.15;

if (state == 0)
{
    y += ysin;
    
    if (verify(oPlayer))
    {
        if (point_distance(x, y - ysin, oPlayer.x, oPlayer.y) < 48 || life < 2)
        {
            with (o38_Mas)
                scrSfx(soundMineWake, 50, false, false);
            
            image_index = 1;
            dir = round(point_direction(x, y, oPlayer.x, oPlayer.y) / 15) * 15;
            y = round(y);
            yy = y;
            state++;
        }
    }
}
else if (state == 1)
{
    if (spd < 0.5)
    {
        spd += 0.01;
        spd = min(spd, 0.5);
    }
    
    if (verify(oPlayer))
        dir = (point_direction(x, y - ysin, oPlayer.x, oPlayer.y) / 15) * 15;
    
    scrMovX(lengthdir_x(spd, dir));
    scrMovY(lengthdir_y(spd, dir) + ysin);
    t++;
    
    if (t >= 60)
    {
        if ((t % 5) == 0)
        {
            if (image_index == 1)
                image_index = 2;
            else
                image_index = 1;
        }
    }
    
    if (t >= 120)
    {
        if (scrOnScreenEx(64))
        {
            with (o38_Mas)
                scrSfx(soundMineExplode, 50);
            
            for (var i = 0; i < 4; i++)
            {
                var bul = instance_create(x, y, o38_Bullet01);
                bul.direction = (90 * i) + 45;
                bul.speed = 1;
            }
            
            scr38_deathAnim(19, false);
        }
        
        instance_destroy();
    }
}
