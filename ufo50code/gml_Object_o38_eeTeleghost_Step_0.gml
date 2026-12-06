event_inherited();

if (!init)
{
    if (place_meeting(x, y, o38_eeTeleghost))
    {
        instance_destroy();
        exit;
    }
    
    init = true;
}

if (!active)
    exit;

if (tAnim++ >= 4)
{
    tAnim = 0;
    img2++;
    
    if (img2 >= 3)
        img2 = 0;
}

if (state == 1 || state == 10)
{
    sine += 5;
    
    if (sine >= 360)
        sine -= 360;
    
    ysin += (dsin(sine) * 0.3);
    y = round(yy + yoff + ysin);
}

x = round(xx + xoff);

if (state == 0)
{
    t++;
    
    if (t == 1)
    {
        with (o38_Mas)
            scrSfx(soundTeleghostSpawn, 50, false, false);
    }
    
    if (t == 60)
    {
        t = 100;
        damageValue = 1;
        state++;
    }
}
else if (state == 1)
{
    if (t++ >= 30)
    {
        t = 0;
        
        if (instance_exists(oPlayer))
        {
            dir = point_direction(x, y, oPlayer.x, oPlayer.y);
            dir = round(dir / 30) * 30;
            
            if (dir <= 30)
            {
                img = 0;
                face = 1;
            }
            else if (dir <= 120)
            {
                img = 6;
                face = 1;
            }
            else if (dir <= 210)
            {
                img = 0;
                face = -1;
            }
            else if (dir <= 300)
            {
                img = 3;
                face = 1;
            }
            else
            {
                img = 0;
                face = 1;
            }
        }
        
        if (step-- <= 0)
        {
            step = scrChoose(2, 3, 4);
            
            if (scrIRandomRange(0, 1) == 0 && instance_exists(oPlayer))
            {
                xshot = round(x + lengthdir_x(16, dir));
                yshot = round(y + lengthdir_y(16, dir));
                state = 5;
            }
            else
            {
                var safety = 0;
                
                while (pos == posPre || posValid[pos] == false)
                {
                    pos = scrIRandomRange(0, 8);
                    
                    if (safety++ >= 100)
                    {
                        instance_destroy();
                        break;
                    }
                }
                
                posPre = pos;
                damageValue = 0;
                state = 10;
            }
        }
    }
}
else if (state == 5)
{
    if (t++ >= 30)
    {
        with (o38_Mas)
            scrSfx(soundTeleghostShoot, 50, false, false);
        
        for (var i = -1; i < 2; i += 2)
        {
            var b = instance_create(xshot, yshot, o38_Bullet10);
            b.speed = 1.5;
            b.direction = dir + (i * 15);
            b.t = 180;
            b.depth = depth - 1;
        }
        
        state = 1;
    }
}
else if (state == 10)
{
    t++;
    
    if (abs(xoff - xpos[pos]) > 1 || abs(yoff - ypos[pos]) > 1)
    {
        xoff = lerp(xoff, xpos[pos], 0.1);
        yoff = lerp(yoff, ypos[pos], 0.1);
    }
    else
    {
        xoff = xpos[pos];
        yoff = ypos[pos];
        damageValue = 1;
        t = 0;
        state = 1;
    }
}

if (state == 1 || state == 5)
{
    if (place_meeting(x, y, o38_PBeam2))
    {
        with (o38_Mas)
            scrSfx(soundTeleghostSpawn, 60);
        
        t = 0;
        img = 9;
        damageValue = 0;
        state = 20;
    }
}
else if (state == 20)
{
    if (t++ >= 30)
        instance_destroy();
}

if (x < (camera_get_view_x(view_get_camera(0)) - 32) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 32))
    instance_destroy();
