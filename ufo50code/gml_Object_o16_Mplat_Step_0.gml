if (!operational)
    exit;

if (t++ >= 35)
{
    t = 0;
    xx = lengthdir_x(16, dir);
    yy = lengthdir_y(16, dir);
    var tankmove = false;
    
    for (var i = 0; i < 4; i++)
    {
        var dirTest = 90 * i;
        var xTest = x + lengthdir_x(1, dirTest);
        var yTest = y + lengthdir_y(1, dirTest);
        tank[i] = instance_place(xTest, yTest, oPlayer);
        
        if (instance_exists(tank[i]))
        {
            if (dir == dirTest && tank[i].dir == dirTest)
            {
                with (tank[i])
                {
                    var mpcheck = instance_place(x + other.xx, y + other.yy, oBlockPar);
                    
                    if (!mpcheck)
                    {
                        x += other.xx;
                        y += other.yy;
                        scr16_TankUpdate();
                        tankmove = true;
                    }
                }
            }
            
            break;
        }
    }
    
    var enm = instance_place(x, y + 1, o16_eTurret);
    
    if (instance_exists(enm))
    {
        enm.x += xx;
        enm.y += yy;
    }
    
    enm = instance_place(x - 1, y, o16_eSniper);
    
    if (instance_exists(enm))
    {
        enm.x += xx;
        enm.y += yy;
    }
    
    enm = instance_place(x + 1, y, o16_eSniper);
    
    if (instance_exists(enm))
    {
        enm.x += xx;
        enm.y += yy;
    }
    
    var pb = instance_place(x, y - 1, o16_PushBlock);
    
    if (instance_exists(pb))
    {
        pb.x += xx;
        pb.y += yy;
    }
    
    x += xx;
    y += yy;
    
    if (!tankmove)
    {
        for (var i = 0; i < 4; i++)
        {
            if (instance_exists(tank[i]))
            {
                var dirTest = 90 * i;
                
                if (tank[i].dir == dirTest)
                {
                    with (tank[i])
                    {
                        var mpcheck = instance_place(x + other.xx, y + other.yy, oBlockPar);
                        
                        if (!mpcheck)
                        {
                            x += other.xx;
                            y += other.yy;
                            scr16_TankUpdate();
                            tankmove = true;
                        }
                    }
                }
                
                break;
            }
        }
    }
    
    var wall = instance_place(x + xx, y + yy, oBlockPar);
    
    if (instance_exists(wall))
    {
        if (wall.object_index == o16_Mplat)
        {
            if (abs(dir - wall.dir) == 180)
            {
                with (wall)
                    dir = scrWrap(dir + 180, 360);
            }
        }
        
        if (wall.object_index != o16_PushBlock)
            dir = scrWrap(dir + 180, 360);
    }
    
    if (tankmove)
    {
        with (o16_Mas)
        {
            if (instance_exists(oPlayer))
            {
                if (global.g16_camera_mode == UnknownEnum.Value_1)
                {
                    if (scrollDir == 1)
                        xv = clamp(oPlayer.x - 192, -32, ((lvSize[global.g16_lvCurr] - 1) * 384) + 16);
                    else
                        xv = clamp(oPlayer.x - 192, room_width - (lvSize[global.g16_lvCurr] * 384) - 32, room_width - 368);
                }
            }
            
            var _xview = camera_get_view_x(view_get_camera(0));
            
            if (_xview < (xv - 16))
                set_xview(_xview + 16);
            else if (_xview > (xv + 32))
                set_xview(_xview - 16);
        }
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
