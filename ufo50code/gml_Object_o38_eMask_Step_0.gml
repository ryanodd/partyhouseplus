event_inherited();

if (!active)
    exit;

if (state == 0)
{
    t++;
    
    if (t == 38)
    {
        image_index = 1;
    }
    else if (t == 40)
    {
        image_index = 0;
        t = 0;
    }
    
    if (instance_exists(o38_Ufo))
    {
        image_index = 2;
        face = 1;
        t = 0;
        dir = 90;
        plife = life;
        life = -1;
        state++;
    }
}
else if (state == 1)
{
    if (t++ == 4)
    {
        t = 0;
        
        if (step++ == 20)
        {
            step = 0;
            state = 7;
        }
        else if (instance_exists(o38_Ufo))
        {
            if (o38_Ufo.y < (y + 24))
            {
                var ang = angle_difference(point_direction(x, y, o38_Ufo.x, o38_Ufo.y), dir);
                
                if (ang > 11.25)
                {
                    if (dir < 135)
                    {
                        dir += 22.5;
                    }
                    else if (ang > 22.5)
                    {
                        if (!place_meeting(x + 16, y, oBlockPar) && place_meeting(x + 16, y + 16, oBlockPar) && !place_meeting(x + 16, y, oEnemy))
                        {
                            step = 0;
                            x += 4;
                            dir2 = 1;
                            face *= -1;
                            state = 5;
                            exit;
                        }
                    }
                }
                else if (ang < -11.25)
                {
                    if (dir > 45)
                    {
                        dir -= 22.5;
                    }
                    else if (ang < -22.5)
                    {
                        if (!place_meeting(x - 16, y, oBlockPar) && place_meeting(x - 16, y + 16, oBlockPar) && !place_meeting(x - 16, y, oEnemy))
                        {
                            step = 0;
                            x -= 4;
                            dir2 = -1;
                            face *= -1;
                            state = 5;
                            exit;
                        }
                    }
                }
                
                if (dir == 45)
                {
                    image_index = 4;
                    face = 1;
                }
                else if (dir == 67.5)
                {
                    image_index = 3;
                    face = 1;
                }
                else if (dir == 90)
                {
                    image_index = 2;
                    face = 1;
                }
                else if (dir == 112.5)
                {
                    image_index = 3;
                    face = -1;
                }
                else
                {
                    image_index = 4;
                    face = -1;
                }
            }
        }
        else
        {
            state = 10;
        }
    }
}
else if (state == 5)
{
    if (t++ == 4)
    {
        t = 0;
        x += (dir2 * 4);
        face *= -1;
        step++;
        
        if (step == 3)
        {
            step = 0;
            state = 1;
        }
    }
}
else if (state == 7)
{
    if (t++ == 6)
    {
        if (x > (camera_get_view_x(view_get_camera(0)) - 16) && x < (camera_get_view_x(view_get_camera(0)) + 384 + 16) && y > camera_get_view_y(view_get_camera(0)) && y < (camera_get_view_y(view_get_camera(0)) + 216 + 64))
        {
            with (o38_Mas)
                scrSfx(soundMaskShoot, 50);
        }
        
        t = 0;
        var xb = x + lengthdir_x(12, dir);
        var yb = y + lengthdir_y(12, dir);
        var fx = scrFX(s38_WhiteBall, 0.5, xb, yb);
        fx.depth = -1;
        var bul = instance_create(xb, yb, o38_Bullet05);
        bul.direction = dir + scrRandomRange(-3, 3);
        bul.speed = 2.5;
        
        if (dir == 45)
        {
            bul.image_index = 4;
            bul.face = 1;
        }
        else if (dir == 67.5)
        {
            bul.image_index = 2;
            bul.face = 1;
        }
        else if (dir == 90)
        {
            bul.image_index = 0;
            bul.face = 1;
        }
        else if (dir == 112.5)
        {
            bul.image_index = 2;
            bul.face = -1;
        }
        else
        {
            bul.image_index = 4;
            bul.face = -1;
        }
        
        if (step++ == 3)
        {
            step = 0;
            state = 1;
        }
    }
}
else if (state == 10)
{
    if (t++ == 8)
    {
        t = 0;
        
        if (dir == 90)
        {
            image_index = 0;
            face = 1;
            step = 0;
            life = plife;
            state = 0;
            exit;
        }
        else if (dir < 90)
        {
            dir += 22.5;
        }
        else if (dir > 90)
        {
            dir -= 22.5;
        }
        
        if (dir == 45)
        {
            image_index = 4;
            face = 1;
        }
        else if (dir == 67.5)
        {
            image_index = 3;
            face = 1;
        }
        else if (dir == 90)
        {
            image_index = 2;
            face = 1;
        }
        else if (dir == 112.5)
        {
            image_index = 3;
            face = -1;
        }
        else
        {
            image_index = 4;
            face = -1;
        }
    }
}
