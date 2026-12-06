if (!init)
{
    if (state == 50)
        sprite_index = sPeek;
    else
        sprite_index = sRun;
    
    visible = true;
    init = true;
}

if (state == 0)
{
    xsp = spd;
    var oe = collision_line(x - 12, y, x + 12, y, o24_eKarda, 0, 1);
    
    if (verify(oe))
    {
        if (oe.state == 0 && face == oe.face)
        {
            if ((face == -1 && oe.x < x) || (face == 1 && oe.x > x))
                xsp = 0.5;
        }
    }
    
    if (!instance_place(x, y + 1, oBlockPar) && !collision_point(x + (4 * face), y + 16, oCliff, 1, 0))
    {
        ysp = -2.8;
        sprite_index = sJump;
        mask_index = sJump;
        image_index = 0;
        image_speed = 0.25;
        state = 5;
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
    
    if (round((x - 8) / 32) == ((x - 8) / 32) && !place_meeting(x, y - 1, oBlockPar) && scrIRandomRange(0, 3) == 0)
    {
        if (instance_exists(oPlayer))
        {
            if (oPlayer.y > y)
            {
                ysp = -1;
                yPlat = y;
                sprite_index = sDrop;
                state = 1;
            }
        }
    }
}
else if (state == 1)
{
    if (ysp < 4)
        ysp += 0.1;
    
    if (y <= yPlat)
    {
        yy += ysp;
        y = floor(yy);
    }
    else
    {
        var fTest = scrMovGrav(ysp);
        
        if (fTest == 2)
        {
            if (instance_exists(oPlayer))
            {
                if ((face == 1 && oPlayer.x < x) || (face == -1 && oPlayer.x > x))
                    face = -face;
            }
            
            sprite_index = sRun;
            image_index = 0;
            image_speed = 0.16666666666666666;
            ysp = 0;
            state = 0;
        }
    }
}
else if (state == 5)
{
    scrMovX(face * 1.3);
    
    if (ysp < 4)
        ysp += 0.1;
    
    var fTest = scrMovGrav(ysp);
    
    if (fTest == 2)
    {
        sprite_index = sRun;
        mask_index = sRun;
        image_index = 0;
        image_speed = 0.16666666666666666;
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
        sprite_index = sRun;
        image_index = 0;
        image_speed = 0.16666666666666666;
        depth = -10;
        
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
