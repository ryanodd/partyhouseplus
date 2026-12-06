if (state == 0)
{
    if (t-- <= 0)
    {
        t = 0;
        
        if (scrIRandomRange(0, 1) == 0 && !attPrev)
        {
            attPrev = true;
            image_index = 2;
            state = 20;
        }
        else
        {
            attPrev = false;
            image_index = 1;
            yJumpStart = y;
            dropDown = false;
            
            if (scrIRandomRange(0, 2) == 0 && place_meeting(x, y + 1, oCliff) && !place_meeting(x, y + 1, oBlockSq))
            {
                dropDown = true;
                yy = y;
                ysp = -2;
                xsp = 0;
            }
            else
            {
                var jumpType = scrChoose(0, 1, 2);
                
                if (jumpType == 0)
                {
                    xsp = 0.7;
                    ysp = -4.2;
                }
                else if (jumpType == 0)
                {
                    xsp = 1;
                    ysp = -3.55;
                }
                else
                {
                    xsp = 1.3;
                    ysp = -2.8;
                }
                
                if (instance_exists(oPlayer))
                {
                    if (x < oPlayer.x)
                        face = 1;
                    else
                        face = -1;
                }
                
                if (scrIRandomRange(0, 3) == 0)
                    face *= -1;
                
                if (x < (camera_get_view_x(view_get_camera(0)) + 80))
                    face = 1;
                else if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 80))
                    face = -1;
            }
            
            state = 10;
        }
    }
}
else if (state == 10)
{
    scrMovX(face * xsp);
    ysp += 0.15;
    
    if (dropDown && y < (yJumpStart + 4))
    {
        yy += ysp;
        y = floor(yy);
    }
    else
    {
        var land = scrMovGrav(ysp);
        
        if (land == 2 && (!dropDown || y > yJumpStart))
        {
            image_index = 0;
            
            if (scrIRandomRange(0, 7) == 0)
                t = 60;
            else
                t = scrChoose(10, 20);
            
            state = 0;
        }
    }
}
else if (state == 20)
{
    if (t++ >= 15)
    {
        with (o24_Mas)
            scrSfx(soundFrogTongue[scrChoose(0, 1)], 50);
        
        image_index++;
        tx = x + (16 * face);
        txs = tx;
        
        for (var i = 0; i < 8; i++)
        {
            txp[i] = tx;
            typ[i] = y;
        }
        
        tongue = instance_create(tx, y, o24__eBulletPar);
        tongue.sprite_index = s24_eFrogBigTongue;
        tongue.image_speed = 0;
        tongue.dest = false;
        aSpd = 5 * face;
        state++;
    }
}
else if (state == 21)
{
    if (verify(tongue))
    {
        aSpd -= (face * 0.15);
        tx += aSpd;
        tongue.x = round(tx);
        
        for (var i = 0; i < 8; i++)
        {
            txp[i] = round(lerp(tx, txs, i / 7));
            typ[i] = y;
            typ[i] += max(lerp(2, 0, abs(tx - txs) / 60), 0) * (((i % 2) - 0.5) * 2);
        }
        
        if ((face == -1 && tx >= txs) || (face == 1 && tx <= txs))
        {
            with (tongue)
                instance_destroy();
            
            image_index = 0;
            t = 20;
            state = 0;
        }
    }
}
else if (state == 50)
{
    if (t++ >= 60)
    {
        xsp = 1.3;
        ysp = scrChoose(-2.8, -3.55);
        
        if (x < (camera_get_view_x(view_get_camera(0)) + 192))
            face = 1;
        else
            face = -1;
        
        dangerous = true;
        image_index = 1;
        depth = -10;
        state = 10;
    }
}
