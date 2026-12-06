event_inherited();

if (state == 0)
{
    if ((x - 8) < ((camera_get_view_x(view_get_camera(0)) + 384) - 32))
        state++;
}
else if (state == 1)
{
    if (t++ == 30)
    {
        t = 0;
        x = xx;
        y = yy;
        state++;
    }
}
else if (state == 2)
{
    if (t++ == 30)
    {
        t = 0;
        scrSfx(sfx_laser00, 50, false, false);
        var bullet = instance_create(x + (20 * face), y + 8, o34_eBullet5);
        
        if (face == -1)
            bullet.speed = -0.5;
        else
            bullet.speed = 0.5;
        
        state++;
    }
}
else if (state == 3)
{
    if (t++ == 150)
    {
        t = 0;
        xPrev = x;
        yPrev = y;
        var platNext = scrIRandomRange(0, platNum);
        
        while (platNext == platPrev)
            platNext = scrIRandomRange(0, platNum);
        
        platPrev = platNext;
        xx = xPlat[platNext];
        yy = yPlat[platNext];
        y = -512;
        var p = scr34_playerfind(x, y);
        
        if (p != -1)
        {
            if (p.x < x)
                face = -1;
            else
                face = 1;
        }
        
        state = 1;
    }
}

if (x < camera_get_view_x(view_get_camera(0)))
    instance_destroy();
