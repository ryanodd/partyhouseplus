if (state == 0)
{
    if (t++ == 90)
    {
        t = 0;
        state++;
    }
}
else if (state == 1)
{
    x += face;
    var stop = instance_place(x, y, o03_eChairEnd);
    
    if (stop)
    {
        if (x == stop.x)
        {
            face = -face;
            state = 0;
        }
    }
    
    if (x == xx)
    {
        face = -face;
        state = 0;
    }
}
