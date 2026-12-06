image_index %= 2;

if (!init)
{
    init = true;
    
    for (i = 0; i < siz; i++)
    {
        part[i] = instance_create(x, y, o16_eWormPart);
        part[i].num = i;
        part[i].dir = dir;
        part[i].image_index = 2 + (i % 2);
        part[i].depth = depth + 1 + i;
    }
    
    var i = siz * 2;
    
    while (i >= 0)
    {
        xPart[i] = x;
        yPart[i] = y;
        dirPart[i] = dir;
        i--;
    }
}

if (t++ == spd)
{
    t = 0;
    
    if (step == 0)
    {
        if ((x % 16) == 0 && (y % 16) == 0)
        {
            var _dir90 = scrWrap(dir - (90 * face), 360);
            var x1 = x + lengthdir_x(1, dir);
            var y1 = y + lengthdir_y(1, dir);
            var x2 = x + lengthdir_x(16, _dir90);
            var y2 = y + lengthdir_y(16, _dir90);
            var b2 = collision_rectangle(x1, y1, x1 + 16, y1 + 16, oBlockSq, 0, 1);
            
            if (!collision_rectangle(x2, y2, x2 + 16, y2 + 16, oBlockSq, 0, 1) ^^ collision_rectangle(x2, y2, x2 + 16, y2 + 16, o16_SoftplatA, 0, 1))
            {
                dir = _dir90;
            }
            else if (instance_exists(b2))
            {
                if (b2.object_index != o16_SoftplatA)
                    dir = scrWrap(dir + (90 * face), 360);
            }
        }
        
        x += lengthdir_x(4, dir);
        y += lengthdir_y(4, dir);
        var i = siz * 2;
        
        while (i > 0)
        {
            xPart[i] = xPart[i - 1];
            yPart[i] = yPart[i - 1];
            dirPart[i] = dirPart[i - 1];
            i--;
        }
        
        xPart[0] = x;
        yPart[0] = y;
        dirPart[0] = dir;
    }
    else
    {
        part[step - 1].x = xPart[2 * step];
        part[step - 1].y = yPart[2 * step];
        part[step - 1].dir = dirPart[2 * step];
        
        with (part[step - 1])
        {
            if (image_index == 2)
                image_index = 3;
            else
                image_index = 2;
        }
    }
    
    if (step++ == siz)
        step = 0;
}
