function scr24_eSpawnSide(arg0, arg1)
{
    var scount = 0;
    var sx;
    
    if (arg0 == -1)
        sx = scrQuantize(camera_get_view_x(view_get_camera(0)), 16);
    else
        sx = scrQuantize(camera_get_view_x(view_get_camera(0)) + 384, 16);
    
    var yv = floor16(camera_get_view_y(view_get_camera(0)));
    var eSpawnArray;
    
    for (var i = yv; i < (yv + 216); i += 16)
    {
        var stest;
        
        for (var j = 0; j < 3; j++)
        {
            stest[j] = false;
            var sxi = (sx - 16) + (16 * j);
            
            if ((position_meeting(sxi, i + 16, oBlockPar) || position_meeting(sxi, i + 16, oCliff)) && !collision_rectangle(sxi - 8, i - 16, sxi + 8, i + 15, oBlockPar, 1, 1))
                stest[j] = true;
        }
        
        if (stest[0] && stest[1] && stest[2])
        {
            eSpawnArray[scount] = i - 16;
            scount++;
        }
    }
    
    if (scount > 0)
    {
        var rarray = eSpawnArray[scrIRandomRange(0, scount - 1)];
        var sEnemy = instance_create(sx + (16 * arg0), rarray + 16, arg1);
        sEnemy.face = -arg0;
        
        if (scrIRandomRange(0, 3) == 0)
        {
            sEnemy = instance_create(sx + (16 * arg0), rarray + 16, arg1);
            sEnemy.face = -arg0;
            sEnemy.state = 10;
        }
        
        return 1;
    }
    
    return 0;
}
