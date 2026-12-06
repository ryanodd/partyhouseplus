event_inherited();

if (!active)
    exit;

if (life == -1)
{
    if (tInit++ >= 30)
    {
        life = 1;
        damageValue = 2;
    }
}

if (!acid)
{
    if (place_meeting(x, y, o38_Acidpit))
    {
        sprite_index = s38_eeBuggerB;
        acid = true;
    }
}

if (state == 0)
{
    var vmod = camera_get_view_y(view_get_camera(0)) % 16;
    
    if (((x - 8) % 16) == 0 && ((y - 8) % 16) == vmod)
    {
        scount++;
        
        if (!onCliff)
        {
            if ((dir + (90 * face)) == 90 && position_meeting(x, y + 8, oCliff))
                onCliff = true;
        }
        
        var xt = x + lengthdir_x(16, dir - (90 * face));
        var yt = y + lengthdir_y(16, dir - (90 * face));
        var xf = x + lengthdir_x(16, dir);
        var yf = y + lengthdir_y(16, dir);
        
        if (scrIRandomRange(0, 3) == 0 && scount > 3 && place_meeting(xt, yt, oBlockPar))
        {
            scount = 0;
            
            if (scrIRandomRange(0, 2) == 0 && !place_meeting(x, y + 16, oBlockPar) && !onCliff)
            {
                image_index = 3;
                xx = x;
                yy = y;
                ysp = 0;
                tHold = 0;
                face = 1;
                dir = 0;
                state = 2;
            }
            else
            {
                image_index = 0;
                state++;
            }
        }
        else if (!(place_meeting(xt, yt, oBlockPar) || ((dir + (90 * face)) == 90 && position_meeting(x, y + 8, oCliff))))
        {
            if (onCliff)
            {
                onCliff = false;
                image_index = 3;
                xx = x;
                yy = y;
                ysp = 0;
                tHold = 0;
                face = 1;
                dir = 0;
                state = 2;
            }
            else
            {
                dir -= (90 * face);
                dir = scrWrap(dir, 360);
            }
        }
        else if (place_meeting(xf, yf, oBlockPar))
        {
            onCliff = false;
            dir += (90 * face);
            dir = scrWrap(dir, 360);
            xf = x + lengthdir_x(16, dir);
            yf = y + lengthdir_y(16, dir);
            
            if (place_meeting(xf, yf, oBlockPar))
            {
                dir += (90 * face);
                dir = scrWrap(dir, 360);
            }
        }
        
        if (onCliff && !place_meeting(x, y + 8, oCliff))
            onCliff = false;
    }
    
    if (state == 0)
    {
        if (!acid)
        {
            x += lengthdir_x(1, dir);
            y += lengthdir_y(1, dir);
        }
        else
        {
            x += lengthdir_x(2, dir);
            y += lengthdir_y(2, dir);
        }
        
        image_index += 0.2;
        
        if (floor(image_index) == 3)
            image_index = 0;
    }
}
else if (state == 1)
{
    if (t++ >= 15)
    {
        t = 0;
        
        if (scrIRandomRange(0, 2) == 0)
        {
            dir += 180;
            dir = scrWrap(dir, 360);
            face *= -1;
        }
        
        state = 0;
    }
}
else if (state == 2)
{
    if (tHold < 5)
        tHold++;
    else
        ysp = min(ysp + 0.05, 3);
    
    var jumptest = scrMovGrav(ysp);
    
    if (jumptest == 2)
    {
        image_index = 4;
        y -= 3;
        state++;
    }
}
else if (state == 3)
{
    if (t++ >= 15)
    {
        t = 0;
        image_index = 0;
        face = scrChoose(-1, 1);
        dir = 90 - (90 * face);
        
        if (position_meeting(x, y + 8, oCliff))
            onCliff = true;
        
        state = 0;
    }
}

if (x < (camera_get_view_x(view_get_camera(0)) - 32) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 32))
    instance_destroy();
