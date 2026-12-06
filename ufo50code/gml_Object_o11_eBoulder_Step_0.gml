if (!active)
    exit;

var siz = 8 + (8 * type);
tRot += ((4 - xsp) + abs(ysp));

if (tRot >= 40)
{
    tRot = 0;
    rot -= (face * 90);
    rot = scrWrap(rot, 360);
}

if (state == 0)
{
    if (t++ >= xsp)
    {
        t = 0;
        
        if (global.halfTime)
        {
            if (xsp > 1)
                xsp--;
        }
        
        if (collision_line(x - siz, y + siz, (x + siz) - 1, y + siz, oBlockPar, 0, 0) || collision_line(x - siz, y + siz, (x + siz) - 1, y + siz, oCliff, 0, 0))
        {
            if (!place_meeting(x + (face * 5), y, oBlockPar))
                x += face;
            else
                face *= -1;
        }
        else
        {
            state++;
        }
    }
}
else if (state == 1)
{
    if (ysp < 2)
        ysp += 0.025;
    else
        ysp = 2;
    
    if (ysp < 0)
    {
        if (!collision_rectangle(x - siz, (y - siz) + ysp, x + siz, y + siz + ysp, oBlockPar, 0, 0))
            y += ysp;
        else
            ysp = 0;
    }
    else
    {
        var cliff = instance_place(x, y + ysp, oBlockPar);
        
        if (!cliff)
            cliff = collision_rectangle((x - siz) + 1, y + siz, (x + siz) - 1, y + siz + ysp, oCliff, 0, 0);
        
        if (!cliff)
        {
            y += ysp;
        }
        else
        {
            y = cliff.y - siz;
            xsp = 4;
            ysp = 0;
            state = 0;
        }
    }
}

var ob = collision_rectangle(x - siz - 1, y - siz, x + siz + 1, y + siz, o11_eBoulder, 0, 1);

if (ob)
{
    with (ob)
    {
        if (type == 0)
        {
            scrFX(s11_FxExpl, 0.5, x, y - 8);
        }
        else
        {
            scrFX(s11_FxExpl, 0.5, x - 8, y - 16);
            scrFX(s11_FxExpl, 0.5, x + 8, y - 16);
            scrFX(s11_FxExpl, 0.5, x - 8, y);
            scrFX(s11_FxExpl, 0.5, x + 8, y);
        }
        
        instance_destroy();
    }
    
    if (type == 0)
    {
        scrFX(s11_FxExpl, 0.5, x, y - 8);
    }
    else
    {
        scrFX(s11_FxExpl, 0.5, x - 8, y - 16);
        scrFX(s11_FxExpl, 0.5, x + 8, y - 16);
        scrFX(s11_FxExpl, 0.5, x - 8, y);
        scrFX(s11_FxExpl, 0.5, x + 8, y);
    }
    
    instance_destroy();
    exit;
}

if (y >= (camera_get_view_y(view_get_camera(0)) + 216))
    instance_destroy();
