if (!operational)
    exit;

if (!init)
{
    if (dir == 0)
        image_index = 1;
    else if (dir == 90)
        image_index = 2;
    else if (dir == 180)
        image_index = 0;
    else
        image_index = 3;
    
    xx = x;
    yy = y;
    h = instance_create(-100, -100, o16_ShockBlockB);
    init = true;
}

if (state == 0)
{
    if (flip)
    {
        flip = false;
        state = 1;
    }
}
else if (state == 1)
{
    if (flip)
    {
        flip = false;
        t = 0;
        state = 0;
    }
    else if (t++ == 6)
    {
        t = 0;
        x = -100;
        
        if (instance_exists(h))
            h.image_index = image_index;
        
        state = 2;
    }
}

if (state == 2)
{
    if (flip)
    {
        dir = scrWrap(dir + 180, 360);
        flip = false;
    }
    
    var xm = lengthdir_x(8, dir);
    var ym = lengthdir_y(8, dir);
    xx += xm;
    yy += ym;
    
    if (instance_exists(h))
    {
        h.x = xx;
        h.y = yy;
    }
    
    if ((place_meeting(xx + xm, yy + ym, oBlockPar) || place_meeting(xx + (xm * 2), yy + (ym * 2), o16_ShockBlockB)) && !place_meeting(xx, yy, o16_AppearBlockSolid))
    {
        x = xx;
        y = yy;
        
        if (instance_exists(h))
            h.x = -100;
        
        dir = scrWrap(dir + 180, 360);
        
        if (dir == 0)
            image_index = 1;
        else if (dir == 90)
            image_index = 2;
        else if (dir == 180)
            image_index = 0;
        else
            image_index = 3;
        
        state = 0;
    }
}
