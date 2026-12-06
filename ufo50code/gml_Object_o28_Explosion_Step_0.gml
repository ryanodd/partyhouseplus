if (!trig)
{
    trig = true;
    var fdir = scrIRandomRange(0, 359);
    
    for (var i = 0; i < 3; i++)
    {
        var dirOffset = scrIRandomRange(-30, 30);
        var xf = round(x + lengthdir_x(scrIRandomRange(8, 24), fdir + (120 * i) + dirOffset));
        var yf = round(y + lengthdir_y(scrIRandomRange(8, 24), fdir + (120 * i) + dirOffset));
        var flame = instance_create(xf, yf, o28_Mace);
        flame.mode = 1;
        flame.dad = dad;
    }
    
    var ccount = instance_number(oUFO);
    
    for (var i = 0; i < ccount; i++)
        ccollision[i] = instance_find(oUFO, i);
    
    for (var i = 0; i < ccount; i++)
    {
        if (ccollision[i] != dad)
        {
            var range = 48;
            
            if (collision_rectangle(x - range, y - range, x + range, y + range, ccollision[i], 0, 0))
            {
                var xdir = point_direction(x, y, ccollision[i].x, ccollision[i].y);
                var ppush = (64 - point_distance(x, y, ccollision[i].x, ccollision[i].y)) * 0.15;
                ppush = clamp(ppush, 1, 5);
                ccollision[i].xSpeedXtra = lengthdir_x(ppush, xdir);
                ccollision[i].ySpeedXtra = lengthdir_y(ppush, xdir);
            }
            
            if (place_meeting(x, y, ccollision[i]))
            {
                with (ccollision[i])
                    scr28_Damage();
            }
        }
    }
}

if (t++ >= 2)
{
    t = 0;
    image_index++;
    
    if (step++ >= 5)
        instance_destroy();
}
