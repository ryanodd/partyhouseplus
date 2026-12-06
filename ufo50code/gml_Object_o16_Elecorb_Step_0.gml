if (t++ == 2)
{
    t = 0;
    
    if (image_index == 0)
        image_index = 1;
    else
        image_index = 0;
    
    for (var i = 2; i > 0; i--)
    {
        xt[i] = xt[i - 1];
        yt[i] = yt[i - 1];
    }
    
    xt[0] = x;
    yt[0] = y;
    x += lengthdir_x(8, dir);
    y += lengthdir_y(8, dir);
    var l = instance_place(x, y, o16_TurnL);
    
    if (instance_exists(l))
    {
        if (x == l.x && y == l.y)
            dir = scrWrap(dir + (90 * face), 360);
    }
    
    var r = instance_place(x, y, o16_TurnR);
    
    if (instance_exists(r))
    {
        if (x == r.x && y == r.y)
            dir = scrWrap(dir - (90 * face), 360);
    }
}
