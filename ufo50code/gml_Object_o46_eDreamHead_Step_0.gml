event_inherited();

if (state == 20)
{
    if (t++ >= 5)
    {
        t = 0;
        var pp = scr46_ClosestPlayer(x, y);
        
        if (verify(pp))
        {
            var pdir = point_direction(x, y, pp.x, pp.y);
            var adir = angle_difference(pdir, dir);
            
            if (abs(adir) > 10)
                dir += (sign(adir) * 10);
            else
                dir = round(lerp(dir, round(dir / 45) * 45, 0.75));
            
            while (dir < 0)
                dir += 360;
        }
    }
    
    if (tShot++ >= 210)
    {
        tShot = choose(0, 30, 60);
        var n = choose(1, 3, 5);
        
        if (instance_exists(body[n]))
            body[n].state = 10;
    }
}
else if (state == 21)
{
    if (t++ >= 5)
    {
        t = 0;
        
        if (instance_exists(dad))
        {
            var pdir = point_direction(x, y, dad.x, dad.y + 24);
            var adir = angle_difference(pdir, dir);
            
            if (abs(adir) > 10)
                dir += (sign(adir) * 10);
            else
                dir = round(lerp(dir, round(dir / 45) * 45, 0.75));
            
            while (dir < 0)
                dir += 360;
        }
    }
}

if (state >= 20)
{
    xx += lengthdir_x(1.5, dir);
    yy += lengthdir_y(1.5, dir);
    xx = clamp(xx, 8, 376);
    yy = clamp(yy, 8, 208);
    x = floor(xx);
    y = floor(yy);
    
    for (var i = stretch; i > 0; i--)
    {
        xBody[i] = xBody[i - 1];
        yBody[i] = yBody[i - 1];
    }
    
    xBody[0] = x;
    yBody[0] = y;
    
    for (var i = 0; i < 7; i++)
    {
        if (instance_exists(body[i]))
        {
            body[i].x = xBody[(i + 1) * gap];
            body[i].y = yBody[(i + 1) * gap];
        }
    }
}

if (dir < 22.5)
{
    image_index = 0;
    rot = 0;
}
else if (dir < 67.5)
{
    image_index = 1;
    rot = 0;
}
else if (dir < 112.5)
{
    image_index = 0;
    rot = 90;
}
else if (dir < 157.5)
{
    image_index = 1;
    rot = 90;
}
else if (dir < 202.5)
{
    image_index = 0;
    rot = 180;
}
else if (dir < 247.5)
{
    image_index = 1;
    rot = 180;
}
else if (dir < 292.5)
{
    image_index = 0;
    rot = 270;
}
else if (dir < 337.5)
{
    image_index = 1;
    rot = 270;
}
else
{
    image_index = 0;
    rot = 0;
}
