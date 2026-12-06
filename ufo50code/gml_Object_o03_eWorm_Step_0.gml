if (!init)
{
    if (place_meeting(x, y - 1, oBlockPar))
        dir = 0;
    else
        dir = 180;
    
    for (var i = 0; i < 3; i++)
    {
        part[i] = instance_create(x, y, o03_eWormPart);
        part[i].depth = depth + 1 + i;
        part[i].dad = id;
        part[i].timer = (i + 1) * 4;
    }
    
    for (var i = 64; i > 0; i--)
    {
        xTail[i] = x;
        yTail[i] = y;
    }
    
    init = true;
}

if (state == 0)
{
    if (t < 48)
    {
        t++;
    }
    else
    {
        t = 0;
        state = 1;
    }
}
else if (state == 1)
{
    if (t < 48)
    {
        t++;
        
        if (!instance_place(x + lengthdir_x(1, dir + 90), y + lengthdir_y(1, dir + 90), obj_floor))
            dir += 90;
        else if (instance_place(x + lengthdir_x(1, dir), y + lengthdir_y(1, dir), obj_floor))
            dir -= 90;
        
        x += lengthdir_x(1, dir);
        y += lengthdir_y(1, dir);
        xTail[0] = x;
        yTail[0] = y;
        
        for (var i = 64; i > 0; i--)
        {
            xTail[i] = xTail[i - 1];
            yTail[i] = yTail[i - 1];
        }
        
        for (var i = 0; i < 3; i++)
        {
            part[i].x = xTail[(i * 16) + 17];
            part[i].y = yTail[(i * 16) + 17];
        }
    }
    else
    {
        t = 0;
        state = 0;
    }
}
