if (!init)
{
    if (state == 50)
        sprite_index = sPeek[type];
    else
        sprite_index = sRun[type];
    
    if (type == 1 && state == 0)
        t = 60 * scrIRandomRange(2, 4);
    
    visible = true;
    init = true;
}

if (state == 0)
{
    xsp = spd;
    var oe = collision_line(x - 12, y, x + 12, y, o24_eFool, 0, 1);
    
    if (verify(oe))
    {
        if (oe.state == 0 && face == oe.face)
        {
            if ((face == -1 && oe.x < x) || (face == 1 && oe.x > x))
                xsp = 0.5;
        }
    }
    
    if (type == 0)
    {
        player = collision_rectangle(x, y - 16, x + (64 * face), y, oPlayer, 0, 0);
        
        if (aMode == 0)
        {
            if (player)
            {
                sprite_index = sAtt[type];
                slash = instance_create(x + (16 * face), y - 8, o24_eFoolSlash);
                slash.dad = id;
                aMode = 1;
            }
        }
        else
        {
            if (instance_exists(slash))
            {
                slash.x = x + (16 * face);
                slash.y = y - 8;
            }
            
            if (player)
            {
                tAtt = 0;
            }
            else if (tAtt++ >= 45)
            {
                tAtt = 0;
                sprite_index = sRun[type];
                
                with (slash)
                    instance_destroy();
                
                aMode = 0;
            }
        }
    }
    else if (type == 1)
    {
        if (t-- <= 0)
        {
            t = 0;
            
            if (scrOnScreenEx(0))
            {
                if (instance_exists(oPlayer))
                {
                    if (oPlayer.x < x)
                        face = -1;
                    else
                        face = 1;
                }
                
                sprite_index = sAtt[type];
                image_index = 0;
                image_speed = 0;
                state = 20;
            }
            else
            {
                t = 60;
            }
        }
    }
    
    if (!instance_place(x, y + 1, oBlockPar) && !collision_line(bbox_left, y + 16, bbox_right, y + 16, oCliff, 1, 0))
    {
        if (aMode == 1)
        {
            tAtt = 0;
            
            with (slash)
                instance_destroy();
            
            aMode = 0;
        }
        
        sprite_index = sRun[type];
        image_index = 0;
        image_speed = 0;
        state = 1;
    }
    else if (!instance_place(x + face, y, obj_floor))
    {
        if (face == -1)
            xTest = x - 11;
        else
            xTest = x + 10;
        
        scrMovX(face * xsp);
    }
    else if (!instance_place(x + face, y - 16, obj_floor))
    {
        yy -= 16;
        y -= 16;
        scrMovX(face * xsp);
    }
    else
    {
        face = -face;
    }
}
else if (state == 1)
{
    tAir++;
    
    if (ysp < 4)
        ysp += 0.1;
    
    var fTest = scrMovGrav(ysp);
    
    if (fTest == 2)
    {
        if (tAir > 20)
        {
            if (instance_exists(oPlayer))
            {
                if ((face == 1 && oPlayer.x < x) || (face == -1 && oPlayer.x > x))
                    face = -face;
            }
        }
        
        sprite_index = sRun[type];
        image_index = 0;
        image_speed = 0.16666666666666666;
        tAir = 0;
        ysp = 0;
        state = 0;
    }
}
else if (state == 10)
{
    if (t++ >= 30)
    {
        t = 0;
        state = 0;
    }
}
else if (state == 20)
{
    if (t++ >= 20)
    {
        with (o24_Mas)
            scrSfx(soundFoolSpearToss, 52, false, false);
        
        t = 0;
        image_index++;
        var bul = instance_create(x + (12 * face), y - 8, o24_eBullet2);
        bul.direction = 90 - (90 * face);
        bul.speed = 3;
        bul.sprite_index = s24_Spear;
        bul.image_speed = 0;
        state++;
    }
}
else if (state == 21)
{
    if (t++ >= 40)
    {
        t = 60 * scrIRandomRange(3, 6);
        sprite_index = sRun[type];
        image_index = 0;
        image_speed = 0.16666666666666666;
        state = 0;
    }
}
else if (state == 50)
{
    if (step == 0)
    {
        if (t++ >= 8)
        {
            t = 0;
            image_index = 0;
            step++;
        }
    }
    else if (step == 1)
    {
        if (t++ >= 24)
        {
            t = 0;
            image_index = 1;
            step++;
        }
    }
    else if (step == 2)
    {
        if (t++ >= 8)
        {
            t = 0;
            image_index = 2;
            step++;
        }
    }
    else if (step == 3)
    {
        if (t++ >= 24)
        {
            t = 0;
            visible = false;
            step = 0;
            state++;
        }
    }
}
else if (state == 51)
{
    if (t++ >= 20)
    {
        t = 0;
        dangerous = true;
        visible = true;
        sprite_index = sRun[type];
        image_index = 0;
        image_speed = 0.16666666666666666;
        depth = -10;
        
        if (type == 1)
            t = 60 * scrIRandomRange(2, 4);
        
        if (instance_exists(oPlayer))
        {
            if (x < oPlayer.x)
                face = 1;
            else
                face = -1;
        }
        
        if (jumpSpawn)
        {
            y -= 8;
            yy = y;
            state = 1;
        }
        else
        {
            state = 0;
        }
    }
}

if (!scrOnScreenEx(48))
    instance_destroy();
