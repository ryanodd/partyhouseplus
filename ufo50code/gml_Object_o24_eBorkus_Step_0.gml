if (activeState == STATE_FROZEN)
    exit;

if (state == 0)
{
    if (camera_get_view_x(view_get_camera(0)) == 4992)
    {
        activeState = STATE_ACTIVE;
        state = 1;
    }
}
else if (state == 1)
{
    y += 4;
    
    if (y >= yy)
    {
        y = yy;
        image_index = 4;
        state++;
    }
}
else if (state == 2)
{
    if (t++ >= 20)
    {
        t = 0;
        invincible = 0;
        var _xv = camera_get_view_x(view_get_camera(0));
        var _yv = camera_get_view_y(view_get_camera(0));
        yfloor[0] = _yv + 56;
        yfloor[1] = _yv + 104;
        yfloor[2] = _yv + 152;
        xLeft = _xv + 32;
        xMid = _xv + 192;
        xRight = (_xv + 384) - 32;
        image_index = 1;
        state = 10;
    }
}
else if (state == 10)
{
    x += (face * 3);
    var edge = false;
    
    if (t++ >= 4)
    {
        t = 0;
        image_index++;
        
        if (image_index > 3)
            image_index = 1;
    }
    
    if (tBomb++ >= 20)
    {
        tBomb = 0;
        
        if (scrIRandomRange(0, 3) == 0)
        {
            with (o24_Mas)
                scrSfx(soundBorkusBombDrop, 50);
            
            var bomb = instance_create(x, y, o24_BigBomb);
            bomb.ysp = -2;
            bomb.visible = true;
        }
    }
    
    if (midStop)
    {
        if (face == 1 && x >= xMid)
        {
            x = xMid;
            edge = true;
        }
        else if (face == -1 && x <= xMid)
        {
            x = xMid;
            edge = true;
        }
    }
    else if (face == 1 && x >= xRight)
    {
        x = xRight;
        edge = true;
    }
    else if (face == -1 && x <= xLeft)
    {
        x = xLeft;
        edge = true;
    }
    
    if (edge)
    {
        t = 0;
        face = 1;
        image_index = 4;
        state++;
    }
}
else if (state == 11)
{
    if (t++ >= 20)
    {
        with (o24_Mas)
            scrSfx(soundBorkusJump, 50);
        
        t = 0;
        image_index = 5;
        var yPrev = yCurr;
        
        while (yCurr == yPrev)
            yCurr = scrChoose(0, 1, 2);
        
        if (yCurr > yPrev)
            ysp = -2;
        else if ((yPrev - yCurr) == 1)
            ysp = -3.6;
        else
            ysp = -4.8;
        
        state++;
    }
}
else if (state == 12)
{
    ysp += 0.1;
    yy += ysp;
    y = ceil(yy);
    
    if (ysp > 0)
    {
        if (y >= yfloor[yCurr])
        {
            y = yfloor[yCurr];
            yy = y;
            image_index = 4;
            state++;
        }
    }
}
else if (state == 13)
{
    if (t++ >= 20)
    {
        t = 0;
        
        if (x == xRight)
            face = -1;
        
        image_index = 0;
        
        if (midStop)
        {
            midStop = false;
            face = scrChoose(-1, 1);
        }
        else if (scrIRandomRange(0, 2) != 0)
        {
            midStop = true;
        }
        
        state = 10;
    }
}
