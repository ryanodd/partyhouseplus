function scr45_RescuePlayerBehavior()
{
    var RESCUE = o45_rescueController;
    xprevious = x;
    yprevious = y;
    var _move_ok = true;
    
    if (special_ready[0] >= 1)
    {
        switch (subtype)
        {
            case "octavio":
                with (o45__Game)
                    scrSfx(soundOctavioPunch, 50, false, false);
                
                scr45_RescueOctPunch();
                break;
            
            case "guin":
                with (o45__Game)
                    scrSfx(soundGuinShotDart, 50, false, false);
                
                _move_ok = false;
                scr45_RescueGuinShoot();
                break;
            
            case "engle":
                with (o45__Game)
                    scrSfx(soundEngleShot, 50, false, false);
                
                _move_ok = false;
                scr45_RescueEngleShoot();
                break;
            
            case "huxley":
                with (o45__Game)
                    scrSfx(soundHuxleyShot, 50, false, false);
                
                _move_ok = false;
                scr45_RescueHuxShoot();
                break;
        }
    }
    else if (special_ready[1] >= 1)
    {
        switch (subtype)
        {
            case "octavio":
                break;
            
            case "guin":
                special_ready[1] -= 1;
                
                if (special_ready[1] == 2)
                {
                    with (o45__Game)
                        scrSfx(soundGuinCloak, 50, false, false);
                    
                    special_ready[1] = -5;
                    detectable = true;
                }
                
                break;
            
            case "engle":
                if (special_ready[1] == 2)
                    break;
                
                _move_ok = false;
                interp = 0;
                xstart = x;
                ystart = y;
                var _x = x;
                var _y = y;
                var _break = false;
                var _xdir = 0;
                var _ydir = 0;
                
                if (up)
                {
                    _y += -3;
                    _ydir = -1;
                }
                else if (down)
                {
                    _y += 3;
                    _ydir = 1;
                }
                else if (left)
                {
                    _x += -3;
                    _xdir = -1;
                    image_xscale = -1;
                }
                else if (right)
                {
                    _x += 3;
                    _xdir = 1;
                    image_xscale = 1;
                }
                
                repeat (3)
                {
                    if (ds_grid_get(RESCUE.MAP, _x, _y) > -1)
                    {
                        _break = true;
                        
                        with (o45_rescueEntity)
                        {
                            if (id != other.id && image_index != RESCUE.SPRITE_RESCUE_SNIPER_HIDE && x == _x && y == _y)
                            {
                                _x -= _xdir;
                                _y -= _ydir;
                                _break = false;
                            }
                        }
                    }
                    else
                    {
                        _x -= _xdir;
                        _y -= _ydir;
                    }
                    
                    if (_break)
                        break;
                }
                
                if (_x == x && _y == y)
                {
                    with (o45__Game)
                        scrSfx(soundRescuerSpecialUnavailable, 40, false, false);
                    
                    _move_ok = false;
                    special_ready[1] = 0;
                }
                else
                {
                    with (o45__Game)
                        scrSfx(soundEngleThrow, 50, false, false);
                    
                    special_ready[1] = -99;
                    
                    with (instance_create(_x, _y, o45_rescueEntity))
                    {
                        xstart = other.x;
                        ystart = other.y;
                        interp = 0;
                        hp = 2;
                        type = UnknownEnum.Value_8;
                        xoffset = (_x - xstart) * 16;
                        yoffset = (_y - ystart) * 16;
                        xprevious = x + xoffset;
                        yprevious = y + yoffset;
                        image_index = RESCUE.SPRITE_RESCUE_GRENADE;
                    }
                }
                
                xoffset = lerp((xstart - x) * 16, 0, interp);
                yoffset = lerp((ystart - y) * 16, 4, interp);
                xprevious = x;
                yprevious = y;
                break;
            
            case "huxley":
                with (o45__Game)
                    scrSfx(soundHuxleyDash, 50, false, false);
                
                _move_ok = false;
                interp = 0;
                xstart = x;
                ystart = y;
                
                if (up)
                {
                    repeat (2)
                    {
                        if (ds_grid_get(RESCUE.MAP, x, y - 1) > -1)
                            y -= 1;
                    }
                }
                else if (down)
                {
                    repeat (2)
                    {
                        if (ds_grid_get(RESCUE.MAP, x, y + 1) > -1)
                            y += 1;
                    }
                }
                else if (left)
                {
                    repeat (2)
                    {
                        if (ds_grid_get(RESCUE.MAP, x - 1, y) > -1)
                        {
                            x -= 1;
                            image_xscale = -1;
                        }
                    }
                }
                else if (right)
                {
                    repeat (2)
                    {
                        if (ds_grid_get(RESCUE.MAP, x + 1, y) > -1)
                        {
                            x += 1;
                            image_xscale = 1;
                        }
                    }
                }
                
                special_ready[1] = -3;
                xoffset = lerp((xstart - x) * 16, 0, interp);
                yoffset = lerp((ystart - y) * 16, 4, interp);
                xprevious = x;
                yprevious = y;
                break;
        }
    }
    
    var prevX = x;
    var prevY = y;
    
    if (_move_ok)
    {
        xstart = x;
        ystart = y;
        
        if (up && ds_grid_get(RESCUE.MAP, x, y - 1) > -1)
        {
            y -= 1;
        }
        else if (down && ds_grid_get(RESCUE.MAP, x, y + 1) > -1)
        {
            y += 1;
        }
        else if (left && ds_grid_get(RESCUE.MAP, x - 1, y) > -1)
        {
            x -= 1;
            image_xscale = -1;
        }
        else if (right && ds_grid_get(RESCUE.MAP, x + 1, y) > -1)
        {
            x += 1;
            image_xscale = 1;
        }
    }
    
    scr45_RescuePlayerBump();
    
    if ((x != prevX || y != prevY) && detectable)
    {
        with (o45__Game)
            scrSfx(soundRescuerMove[scrIRandom(2)], 10);
    }
}

enum UnknownEnum
{
    Value_8 = 8
}
