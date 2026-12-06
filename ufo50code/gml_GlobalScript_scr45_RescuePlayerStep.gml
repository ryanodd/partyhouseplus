function scr45_RescuePlayerStep(arg0)
{
    var RESCUE = o45_rescueController;
    var _pickup = false;
    var _in_melee = false;
    
    with (o45_rescueEntity)
    {
        if (id != other.id && image_index != RESCUE.SPRITE_RESCUE_SNIPER_HIDE && type != UnknownEnum.Value_2 && type != UnknownEnum.Value_0 && type != UnknownEnum.Value_1 && type != UnknownEnum.Value_8 && ((x == other.x && abs(y - other.y) == 1) || (y == other.y && abs(x - other.x) == 1)))
        {
            _in_melee = true;
            break;
        }
    }
    
    if (intro > 0)
    {
        if (o45__Game.modeTransition == 0)
            intro = max(intro - 4, 0);
        
        if (intro == 0)
        {
            with (o45__Game)
                scrSfx(soundRescuerSpawn, 50);
            
            for (var i = 0; i < 4; i++)
            {
                var _xpoof = camera_get_view_x(view_get_camera(0)) + (RESCUE.TILE_XOFFSET * TILE_SIZE) + 8 + (x * TILE_SIZE);
                var _ypoof = camera_get_view_y(view_get_camera(0)) + 8 + (y * TILE_SIZE);
                
                with (instance_create(_xpoof, _ypoof, oFX_CloudPuff))
                {
                    direction = i * 90;
                    speed = 0.5;
                    depth = -99;
                }
            }
        }
        
        exit;
    }
    
    scrGetInput(0);
    
    if (o45__Game.state != 5)
        exit;
    
    if (hp <= 0)
    {
        if (visible)
        {
            if (subtype == "octavio")
            {
                with (o45__Game)
                    scrSfx(soundOctavioDie, 80, false, false);
            }
            else if (subtype == "engle")
            {
                with (o45__Game)
                    scrSfx(soundEngleDie, 80, false, false);
            }
            else if (subtype == "guin")
            {
                with (o45__Game)
                    scrSfx(soundGuinDie, 80, false, false);
            }
            else if (subtype == "huxley")
            {
                with (o45__Game)
                    scrSfx(soundHuxleyDie, 80, false, false);
            }
            
            for (var i = 0; i < 4; i++)
            {
                with (instance_create(camera_get_view_x(view_get_camera(0)) + (RESCUE.TILE_XOFFSET * TILE_SIZE) + 8 + (x * TILE_SIZE), camera_get_view_y(view_get_camera(0)) + 8 + (y * TILE_SIZE), oFX_CloudPuff))
                {
                    direction = i * 90;
                    depth = -99;
                    speed = 0.5;
                }
            }
            
            visible = false;
            o45_rescueController.endMissionCount = 90;
        }
        
        o45_rescueController.endMissionCount = max(o45_rescueController.endMissionCount - 1, 0);
        
        if (o45_rescueController.endMissionCount == 0)
        {
            scrBGM(bgm45_stingLose, false);
            o45__Game.state = o45__Game.GAMESTATE_GAME_OVER;
            o45__Game.miscCount = 160;
        }
        
        exit;
    }
    
    up = pressUp;
    down = pressDown;
    left = pressLeft;
    right = pressRight;
    special1 = fire1pressed;
    special2 = fire2pressed;
    var _det = detectable;
    
    if (special1)
    {
        if (special_ready[0] < 0)
        {
            with (o45__Game)
                scrSfx(soundRescuerSpecialUnavailable, 40, false, false);
        }
        else if (special_ready[0] == 0)
        {
            with (o45__Game)
                scrSfx(soundRescuerSpecialArm, 40, false, false);
            
            special_ready[0] = 1;
            
            if (detectable && !(subtype == "engle" && special_ready[1] == 2))
            {
                special_ready[1] = min(special_ready[1], 0);
            }
            else if (!detectable)
            {
                detectable = true;
                _det = detectable;
                special_ready[1] = -8 + special_ready[1];
                
                with (o45__Game)
                    scrSfx(soundGuinCloak, 50, false, false);
            }
            
            specialCount = 0;
        }
        else if (special_ready[0] > 0)
        {
            with (o45__Game)
                scrSfx(soundRescuerSpecialDisarm, 40, false, false);
            
            special_ready[0] = 0;
            
            if (!detectable)
            {
                image_index = image_index_default + 2;
                
                if (_in_melee)
                    image_index = 39;
            }
            else
            {
                image_index = image_index_default;
            }
        }
    }
    
    if (special2)
    {
        if (special_ready[1] < 0 || subtype == "octavio")
        {
            with (o45__Game)
                scrSfx(soundRescuerSpecialUnavailable, 40, false, false);
        }
        else if (special_ready[1] == 0)
        {
            with (o45__Game)
                scrSfx(soundRescuerSpecialArm, 40, false, false);
            
            special_ready[1] = 1;
            special_ready[0] = min(special_ready[0], 0);
            specialCount = 0;
        }
        else if (special_ready[1] > 0)
        {
            with (o45__Game)
                scrSfx(soundRescuerSpecialDisarm, 40, false, false);
            
            if (subtype == "engle")
            {
                if (special_ready[1] == 2)
                {
                    with (o45_rescueEntity)
                    {
                        if (type == UnknownEnum.Value_8 && ((x == other.x && abs(y - other.y) == 1) || (y == other.y && abs(x - other.x) == 1)))
                        {
                            instance_destroy();
                            break;
                        }
                    }
                    
                    special_ready[1] = 0;
                    arg0 = true;
                    _pickup = true;
                }
            }
            
            if (!detectable)
                special_ready[1] = -8 + special_ready[1];
            else
                special_ready[1] = 0;
            
            detectable = true;
            image_index = image_index_default;
        }
    }
    
    specialCount++;
    
    if (special_ready[0] == 1)
    {
        switch (subtype)
        {
            case "octavio":
                image_index = image_index_default + 2;
                break;
            
            case "engle":
                image_index = image_index_default + 0.9;
                break;
            
            case "guin":
                image_index = image_index_default + 0.9;
                break;
            
            case "huxley":
                image_index = image_index_default + 0.9;
                break;
        }
    }
    else if (special_ready[1] == 1)
    {
        switch (subtype)
        {
            case "octavio":
                special_ready[1] = 0;
                break;
            
            case "engle":
                image_index = image_index_default + 1.8;
                break;
            
            case "guin":
                image_index = image_index_default + 2;
                special_ready[1] = 8;
                detectable = false;
                break;
            
            case "huxley":
                image_index = image_index_default + 1.8;
                break;
        }
    }
    else if (special_ready[0] <= 0 && special_ready[1] <= 0 && arg0)
    {
        image_index = approach(image_index, floor(image_index), 0.1);
        
        if (image_index == floor(image_index) || !detectable)
        {
            if (_in_melee)
            {
                switch (subtype)
                {
                    case "octavio":
                        image_index = 35;
                        break;
                    
                    case "engle":
                        image_index = 37;
                        break;
                    
                    case "guin":
                        image_index = 36;
                        
                        if (!detectable)
                            image_index = 39;
                        
                        break;
                    
                    case "huxley":
                        image_index = 38;
                        break;
                }
            }
            else
            {
                image_index = image_index_default;
            }
        }
    }
    else if (special_ready[1] == 2 && subtype == "engle")
    {
        image_index = image_index_default;
    }
    else if (subtype == "guin")
    {
        if (!detectable && _in_melee)
            image_index = 39;
        else if (!detectable)
            image_index = image_index_default + 2;
    }
    
    if (_det != detectable)
    {
        with (o45__Game)
            scrSfx(soundGuinCloak, 50, false, false);
    }
    
    if (_pickup)
    {
        with (o45__Game)
            scrSfx(soundEnglePickUp, 50, false, false);
    }
    
    RESCUE = o45_rescueController;
    
    if (arg0 && ((up && (ds_grid_get(RESCUE.MAP, x, y - 1) > -1 || (subtype == "engle" && special_ready[1] > 0))) || (down && (ds_grid_get(RESCUE.MAP, x, y + 1) > -1 || (subtype == "engle" && special_ready[1] > 0))) || (left && (ds_grid_get(RESCUE.MAP, x - 1, y) > -1 || (subtype == "engle" && special_ready[1] > 0))) || (right && (ds_grid_get(RESCUE.MAP, x + 1, y) > -1 || (subtype == "engle" && special_ready[1] > 0))) || _det != detectable || _pickup))
    {
        o45_rescueController.turn_count++;
        event_user(0);
        
        if (o45__Game.state != 5)
            exit;
        
        with (o45_rescueEntity)
        {
            if (type == UnknownEnum.Value_8)
                event_user(0);
        }
        
        with (o45_rescueEntity)
        {
            if (type == UnknownEnum.Value_3)
            {
                event_user(0);
                act = false;
            }
        }
        
        with (o45_rescueEntity)
        {
            if (type == UnknownEnum.Value_4)
            {
                event_user(0);
                act = false;
            }
        }
        
        with (o45_rescueEntity)
        {
            if (type == UnknownEnum.Value_5)
                event_user(0);
        }
        
        with (o45_rescueEntity)
        {
            if (type == UnknownEnum.Value_6)
                event_user(0);
        }
        
        with (o45_rescueEntity)
        {
            if (type == UnknownEnum.Value_7)
                event_user(0);
        }
        
        with (o45_rescueEntity)
        {
            if (type == UnknownEnum.Value_9)
                event_user(0);
        }
        
        with (o45_rescueEntity)
        {
            if (type == UnknownEnum.Value_10)
                event_user(0);
        }
        
        if (special_ready[0] < 0 && special_ready[0] > -9)
            special_ready[0]++;
        
        if (special_ready[1] < 0 && special_ready[1] > -9)
            special_ready[1]++;
        
        if (subtype == "engle" && special_ready[1] == 2)
            special_ready[1] = -99;
        
        if (special_ready[1] == -99)
        {
            with (o45_rescueEntity)
            {
                if (type == UnknownEnum.Value_8 && ((x == other.x && abs(y - other.y) == 1) || (y == other.y && abs(x - other.x) == 1)))
                    other.special_ready[1] = 2;
            }
        }
    }
    
    xoffset = round(xoffset - sign(xoffset));
    yoffset = round(yoffset - sign(yoffset));
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9,
    Value_10
}
