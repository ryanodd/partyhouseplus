event_inherited();

if (state == 0)
{
    if (t++ >= 30)
    {
        t = 0;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ == 10)
    {
        with (o38_Mas)
            scrSfx(soundJumperSpawn, 50, false, false);
        
        t = 0;
        ysp = -2.4;
        state = 2;
    }
}
else if (state == 2)
{
    ysp += 0.08;
    
    if (ysp >= 0)
    {
        if (life == -1)
        {
            life = 2;
            image_index = 2;
            depth = 0;
        }
    }
    
    var jumptest = scrMovGrav(ysp);
    
    if (jumptest == 1)
    {
        ysp *= 0.6;
    }
    else if (jumptest == 2)
    {
        ysp = 0;
        t = 10;
        image_index = 0;
        immobile = 1;
        state = 10;
    }
}
else if (state == 10)
{
    if (t-- == 0)
    {
        if (instance_exists(oPlayer))
        {
            if (x > oPlayer.x)
                dir = -1;
            else
                dir = 1;
            
            if (oPlayer.y > (y + 16) && scrIRandomRange(0, 1) == 0 && place_meeting(x, y + 1, oCliff) && !place_meeting(x, y + 1, oBlockPar))
            {
                t = 40;
                ysp = -1.5;
                dir = 0;
                yfloor = y;
            }
        }
        else
        {
            dir = scrChoose(-1, 1);
        }
        
        if (yfloor == -1)
        {
            if (scrIRandomRange(0, 2) == 0)
            {
                t = 10;
                ysp = -1.5;
                
                if (scrIRandomRange(0, 2) == 0)
                    dir *= -1;
            }
            else
            {
                ysp = -2.6;
                t = 40;
            }
        }
        
        image_index = 2;
        damageValue = 2;
        immobile = 0;
        state = 11;
    }
}
else if (state == 11)
{
    if (place_meeting(x + dir, y, oBlockPar))
        dir *= -1;
    
    scrMovX(dir * 0.7);
    ysp += 0.08;
    
    if (yfloor != -1)
    {
        var jumptest = scrMovY(ysp);
        
        if (jumptest == 1)
            ysp *= 0.6;
        
        if (y > yfloor)
            yfloor = -1;
    }
    else
    {
        var jumptest = scrMovGrav(ysp);
        
        if (jumptest == 1)
        {
            ysp *= 0.6;
        }
        else if (jumptest == 2)
        {
            ysp = 0;
            immobile = 1;
            
            if (scrIRandom(1) == 0)
            {
                t = 0;
                image_index = 1;
                state = 20;
            }
            else
            {
                t = 20;
                image_index = 0;
                state = 10;
            }
        }
    }
}
else if (state == 20)
{
    if (t++ >= 20)
    {
        t = 0;
        
        if (verify(o38_Ibell))
        {
            with (o38_Mas)
                scrSfx(soundJumperShoot, 50, false, false);
            
            var _bdir = point_direction(x, y, o38_Ibell.x, o38_Ibell.y);
            _bdir = round(_bdir / 10) * 10;
            var bul = instance_create(x, y - 2, o38_Bullet01);
            bul.direction = _bdir;
            bul.speed = 1;
            bul.sprite_index = s38_Bullet01;
            bul.image_speed = 1/3;
        }
        
        t = 20;
        state = 10;
    }
}

if (x < (camera_get_view_x(view_get_camera(0)) - 24) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 24))
    instance_destroy();
