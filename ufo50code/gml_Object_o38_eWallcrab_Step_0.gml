event_inherited();

if (!active)
    exit;

if (state == 0)
{
    if (t++ == 4)
    {
        t = scrChoose(-10, -20, -30, -60);
        dir = scrChoose(-1, 1);
        
        if (instance_exists(oPlayer))
        {
            var ydif = abs(y - oPlayer.y);
            
            if (((face == 1 && oPlayer.x > (x - 16)) || (face == -1 && oPlayer.x < (x + 16))) && ydif < 64)
            {
                if (ydif >= 16)
                {
                    if (scrIRandomRange(0, 2) != 0)
                    {
                        t = 0;
                        
                        if (oPlayer.y < y)
                            dir = -1;
                        else
                            dir = 1;
                    }
                }
                else
                {
                    t = 0;
                    state = 5;
                    exit;
                }
            }
        }
        
        if (scrIRandomRange(0, 4) != 0 || !collision_line(x, y, x + (80 * face), y, oBlockPar, 0, 0) || (y % 16) == 0)
        {
            if (!place_meeting(x, y + (8 * dir), oBlockPar))
            {
                if (!place_meeting(x + (16 * face), y + (8 * dir), oBlockPar) && !place_meeting(x, y + (8 * dir), oEnemy) && position_meeting(x - (16 * face), y + (12 * dir), oBlockPar))
                    state++;
            }
        }
        else
        {
            t = 0;
            image_index = 3;
            state = 10;
        }
    }
}
else if (state == 1)
{
    if (t++ == 4)
    {
        t = 0;
        step++;
        image_index++;
        
        if (step < 3)
        {
            y += (3 * dir);
        }
        else
        {
            y += (2 * dir);
            step = 0;
            image_index = 0;
            state = 0;
        }
    }
}
else if (state == 5)
{
    if (t++ == 10)
    {
        if (scrOnScreenEx(0))
        {
            with (o38_Mas)
                scrSfx(soundWallcrabShoot, 50, false, false);
        }
        
        t = 0;
        image_index = 3;
        var bul = instance_create(x + (12 * face), y, o38_Bullet01);
        bul.direction = 90 - (90 * face);
        bul.speed = 1;
        bul.sprite_index = s38_Bullet07;
        bul.image_speed = 1/3;
        var fx = scrFX(s38_WhiteBall, 0.5, x + (12 * face), y);
        fx.depth = -10;
        state++;
    }
}
else if (state == 6)
{
    if (t > 9)
        image_index = 0;
    
    if (t++ == 90)
    {
        t = 0;
        state = 0;
    }
}
else if (state == 10)
{
    if (t++ == 20)
    {
        if (scrOnScreenEx(0))
        {
            with (o38_Mas)
                scrSfx(soundWallcrabLeap, 50, false, false);
        }
        
        t = 0;
        image_index = 4;
        state++;
    }
}
else if (state == 11)
{
    x += (2 * face);
    
    if (place_meeting(x + face, y, oBlockPar))
    {
        face *= -1;
        image_index = 3;
        state++;
    }
}
else if (state == 12)
{
    if (t++ == 20)
    {
        t = 0;
        image_index = 0;
        state = 0;
    }
}
