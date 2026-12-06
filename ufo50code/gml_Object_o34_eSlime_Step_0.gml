event_inherited();

if (state == 0)
{
    if (t < 150)
    {
        t++;
    }
    else
    {
        t = 0;
        image_index = 1;
        state = 1;
    }
}
else if (state == 1)
{
    if (t < 20)
    {
        t++;
    }
    else
    {
        t = 0;
        var bullet = instance_create(x + (8 * face), y + 8, o34_eBullet1);
        bullet.face = face;
        
        if (loopP == 1 && step == 0)
        {
            step++;
        }
        else
        {
            step = 0;
            state = 2;
        }
    }
}
else if (state == 2)
{
    if (t < 20)
    {
        t++;
    }
    else
    {
        t = 0;
        image_index = 0;
        var p = scr34_playerfind(x, y);
        
        if (p != -1)
        {
            if (p.x < x)
                face = -1;
            else
                face = 1;
        }
        
        state = 0;
    }
}
