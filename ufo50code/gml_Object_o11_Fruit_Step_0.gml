event_inherited();

if (hazard != 0)
{
    if (!init)
    {
        init = true;
        
        for (var i = 0; i < hazard; i++)
        {
            var xh = x + 8 + lengthdir_x(20, 270 + (i * (360 / hazard)));
            var yh = y + 8 + lengthdir_y(20, 270 + (i * (360 / hazard)));
            zoop[i] = instance_create(xh, yh, o11_eZoopin);
            
            if (instance_exists(zoop[i]))
                zoop[i].passiveMode = true;
        }
    }
    
    rot -= 1.25;
    rot = scrWrap(rot, 360);
    
    for (var i = 0; i < hazard; i++)
    {
        if (instance_exists(zoop[i]))
        {
            var _dir = 270 + (i * (360 / hazard)) + rot;
            _dir = scrWrap(_dir, 360);
            zoop[i].x = round(x + 8 + lengthdir_x(20, _dir));
            zoop[i].y = round(y + 8 + lengthdir_y(20, _dir));
        }
    }
}
