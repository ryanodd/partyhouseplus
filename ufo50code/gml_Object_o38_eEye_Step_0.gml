if (!active)
    exit;

if (!verify(oPlayer))
{
    t = 0;
    exit;
}

if (point_distance(x, y, oPlayer.x, oPlayer.y) < 128)
{
    if (tt++ == 10)
    {
        tt = 0;
        
        if ((state == 0 && t < 30) || (state == 1 && t > 30))
        {
            var _dir = round(point_direction(x, y, oPlayer.x, oPlayer.y) / 45);
            dir = _dir * 45;
            image_index = _dir;
        }
    }
    
    if (state == 0)
    {
        if (t++ == 50)
        {
            with (o38_Mas)
                scrSfx(soundEyeShoot, 50, false, false);
            
            t = 0;
            var xb = x + lengthdir_x(6, dir);
            var yb = y + lengthdir_y(6, dir);
            var fx = scrFX(s38_WhiteBall, 0.5, xb, yb);
            fx.depth = -10;
            
            for (var i = -1; i < 2; i++)
            {
                var bul = instance_create(xb, yb, o38_Bullet01);
                bul.direction = dir + (30 * i);
                bul.speed = 1;
            }
            
            state = 1;
        }
    }
}
else if (state == 0)
{
    t = 0;
}

if (state == 1)
{
    if (t++ == 150)
    {
        t = 0;
        state = 0;
    }
}
