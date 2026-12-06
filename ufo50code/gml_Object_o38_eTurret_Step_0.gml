if (!active)
    exit;

if (state == 0)
{
    t++;
    
    if ((t % 15) == 0)
    {
        var paim = aim;
        
        if (verify(oPlayer))
        {
            var pdir = point_direction(x, y, oPlayer.x, oPlayer.y);
            var ad = angle_difference(aim, pdir);
            
            if (face == 1)
            {
                if (oPlayer.x > (x - 40))
                {
                    if (abs(ad) > 15)
                    {
                        if (sign(ad) == -1)
                        {
                            if (aim != 60)
                                aim += 30;
                        }
                        else if (aim != 300)
                        {
                            aim -= 30;
                        }
                        
                        aim = scrWrap(aim, 360);
                    }
                }
                else
                {
                    if (aim == 30 || aim == 60)
                        aim -= 30;
                    else if (aim == 300 || aim == 330)
                        aim += 30;
                    
                    aim = scrWrap(aim, 360);
                }
                
                if (aim != paim)
                {
                    if (aim == 60)
                        image_index = 0;
                    else if (aim == 30)
                        image_index = 1;
                    else if (aim == 0)
                        image_index = 2;
                    else if (aim == 330)
                        image_index = 3;
                    else
                        image_index = 4;
                }
            }
            else
            {
                if (oPlayer.x < (x + 40))
                {
                    if (abs(ad) > 15)
                    {
                        if (sign(ad) == -1)
                        {
                            if (aim != 240)
                                aim += 30;
                        }
                        else if (aim != 120)
                        {
                            aim -= 30;
                        }
                        
                        aim = scrWrap(aim, 360);
                    }
                }
                else if (aim == 120 || aim == 150)
                {
                    aim += 30;
                }
                else if (aim == 210 || aim == 240)
                {
                    aim -= 30;
                }
                
                if (aim != paim)
                {
                    if (aim == 120)
                        image_index = 0;
                    else if (aim == 150)
                        image_index = 1;
                    else if (aim == 180)
                        image_index = 2;
                    else if (aim == 210)
                        image_index = 3;
                    else
                        image_index = 4;
                }
            }
        }
    }
    
    if (t >= 90)
    {
        t = 0;
        
        if (scrOnScreenEx(0))
            state = 1;
    }
}
else if (state == 1)
{
    if (t++ >= 30)
    {
        with (o38_Mas)
            scrSfx(soundTurretShoot, 50, false, false);
        
        t = 0;
        var xS, yS;
        
        if (type == 0)
        {
            xS = round(x + lengthdir_x(12, aim));
            yS = round(y + lengthdir_y(12, aim));
            var bullet = instance_create(xS, yS, o38_Bullet01);
            bullet.direction = aim;
            bullet.speed = 2;
        }
        else
        {
            for (var i = -1; i < 2; i++)
            {
                var aimB = aim + (15 * i);
                xS = round(x + lengthdir_x(12, aimB));
                yS = round(y + lengthdir_y(12, aimB));
                var bullet = instance_create(xS, yS, o38_Bullet01);
                bullet.direction = aimB;
                bullet.speed = 2;
            }
            
            t = -120;
        }
        
        var _fx = scrFX(s38_WhiteBall, 0.5, xS, yS);
        _fx.depth = -1;
        state = 2;
    }
}
else if (state == 2)
{
    if (t++ >= 30)
    {
        t = 0;
        state = 0;
    }
}
