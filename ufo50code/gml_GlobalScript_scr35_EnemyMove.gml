function scr35_EnemyMove(arg0)
{
    var _lr = 0;
    
    if (state == UnknownEnum.Value_1)
        _lr = -1;
    
    if (state == UnknownEnum.Value_2)
        _lr = 1;
    
    var _ecoll = -4;
    
    if (object_index != o35_eAbyssLord)
    {
        with (o35__Enemy)
        {
            if (id != other.id && object_index != o35_eBroodQueenArm)
            {
                if ((inForeground == other.inForeground || state == UnknownEnum.Value_7 || state == UnknownEnum.Value_8) && !isFlying && place_meeting(x - (other.currSpeed * _lr), y, other.id))
                    _ecoll = id;
            }
        }
    }
    
    switch (arg0)
    {
        case 0:
            break;
        
        case 1:
            if (_ecoll != -4)
            {
                state = lerp(UnknownEnum.Value_2, UnknownEnum.Value_1, state == UnknownEnum.Value_2);
                _lr = -sign(_ecoll.x - x);
                
                if (_lr == 0)
                    _lr = scrChoose(-1, 1);
                
                x += (currSpeed * _lr);
            }
            else
            {
                x += (currSpeed * _lr);
                
                if (x < 112 || x > 272)
                {
                    x = clamp(x, 112, 272);
                    state = lerp(UnknownEnum.Value_2, UnknownEnum.Value_1, state == UnknownEnum.Value_2);
                }
            }
            
            y += ySpeed;
            ySpeed += 0.2;
            z = (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground) - y;
            
            if (y > ((camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground)) && ySpeed > 0)
            {
                y = min(y, (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground));
                ySpeed = 0;
            }
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                moveCount = 20;
                state = UnknownEnum.Value_0;
            }
            
            break;
        
        case 2:
            if (_ecoll != -4)
            {
                state = lerp(UnknownEnum.Value_2, UnknownEnum.Value_1, state == UnknownEnum.Value_2);
            }
            else
            {
                x += (currSpeed * _lr);
                
                if (x < 112 || x > 272)
                {
                    x = clamp(x, 112, 272);
                    
                    if (state == 2)
                        state = 1;
                    else
                        state = 2;
                }
            }
            
            y += ySpeed;
            ySpeed += 0.2;
            z = (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground) - y;
            
            if (y > ((camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground)) && ySpeed > 0)
            {
                y = min(y, (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground));
                ySpeed = 0;
            }
            
            if (moveCount-- <= 0)
            {
                moveCount = 20;
                state = UnknownEnum.Value_0;
            }
            else if ((moveCount % 25) == 0)
            {
                if (instance_exists(target))
                {
                    if (target.x < (x - 8))
                        state = UnknownEnum.Value_1;
                    else if (target.x > (x + 8))
                        state = UnknownEnum.Value_2;
                }
            }
            
            break;
        
        case 3:
            if (_ecoll != -4)
            {
                state = lerp(UnknownEnum.Value_2, UnknownEnum.Value_1, state == UnknownEnum.Value_2);
            }
            else
            {
                x += (currSpeed * _lr);
                
                if (x < 112 || x > 272)
                {
                    x = clamp(x, 112, 272);
                    state = lerp(UnknownEnum.Value_2, UnknownEnum.Value_1, state == UnknownEnum.Value_2);
                }
            }
            
            y += ySpeed;
            ySpeed += 0.2;
            z = (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground) - y;
            
            if (y > ((camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground)) && ySpeed > 0)
            {
                y = min(y, (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground));
                ySpeed = 0;
            }
            
            if (moveCount-- <= 0)
            {
                moveCount = 20;
                state = UnknownEnum.Value_0;
            }
            else if ((moveCount % 10) == 0)
            {
                if (instance_exists(target) && abs(x - target.x) < 24)
                {
                    if (target.x < (x - 8) || target.x < (room_width * 0.5))
                        state = UnknownEnum.Value_2;
                    
                    if (target.x > (x + 8) || target.x > (room_width * 0.5))
                        state = UnknownEnum.Value_1;
                }
            }
            
            break;
        
        case 5:
            _ecoll = -4;
            
            if (_ecoll != -4 && y < 96)
            {
                state = lerp(UnknownEnum.Value_2, UnknownEnum.Value_1, state == UnknownEnum.Value_2);
                
                if (_ecoll.x > x)
                    x--;
                else if (_ecoll.x < x)
                    x++;
                else
                    x += scrChoose(-1, 1);
                
                x = clamp(x, 112, 272);
            }
            else
            {
                x += (currSpeed * _lr);
                
                if (x < 112 || x > 272)
                {
                    x = clamp(x, 112, 272);
                    state = lerp(UnknownEnum.Value_2, UnknownEnum.Value_1, state == UnknownEnum.Value_2);
                }
            }
            
            y += ySpeed;
            
            if (flyType == 0)
            {
                ySpeed = approach(ySpeed, 4, 0.1);
                
                if (y > (flyHeight + (16 * inForeground)) && ySpeed > 0)
                    ySpeed = -2;
            }
            
            if (flyType == 1)
            {
                if (y > (flyHeight + (16 * inForeground)))
                    ySpeed = approach(ySpeed, -2, 0.1);
                else
                    ySpeed = approach(ySpeed, 2, 0.1);
            }
            
            y = min(y, (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground));
            z = (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground) - y;
            break;
        
        case 6:
            image_speed = 0;
            y = clamp(y + ySpeed, 0, room_height - 64 - (16 * !inForeground));
            z = (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground) - y;
            
            if (y == (room_height - 64 - (16 * !inForeground)))
            {
                ySpeed = -5;
                image_index = ((image_index div 2) + 1) * 2;
                
                if (instance_exists(target) && abs(x - target.x) > 24)
                {
                    if (target.x < (x - 8))
                        state = UnknownEnum.Value_1;
                    else if (target.x > (x + 8))
                        state = UnknownEnum.Value_2;
                }
            }
            else
            {
                ySpeed += 0.15;
                
                if (ySpeed > 0)
                    image_index = ((image_index div 2) * 2) + 1;
            }
            
            x += (currSpeed * _lr);
            
            if (x < 112 || x > 272)
            {
                x = clamp(x, 112, 272);
                state = lerp(UnknownEnum.Value_2, UnknownEnum.Value_1, state == UnknownEnum.Value_2);
            }
            
            break;
        
        case 7:
            if (moveCount < 30 || moveCount > 230)
            {
                visible = (moveCount % 3) != 0;
                attackCount = 30;
            }
            else
            {
                visible = true;
            }
            
            if (moveCount-- < 0)
            {
                repeat (10)
                {
                    var _b = true;
                    x = scrIRandomRange(112, 272);
                    
                    with (o35__Enemy)
                    {
                        if (id != other.id && place_meeting(x, y, other.id) && inForeground == other.inForeground)
                            _b = false;
                    }
                    
                    if (_b)
                        break;
                }
                
                var _i = 0;
                
                while (_i <= 1)
                {
                    with (instance_create(lerp(xprevious, x, _i), y, oFX_TimedSprite))
                    {
                        sprite_index = other.sprite_index;
                        image_index = other.image_index;
                        image_speed = 0;
                        alarm[0] = 1 + round(_i * 5);
                        matte = global.palette[24];
                        depth = other.depth + 1;
                    }
                    
                    _i += 0.25;
                }
                
                moveCount = 260;
                visible = true;
            }
            
            break;
        
        case 8:
            if (_ecoll != -4)
            {
                state = lerp(UnknownEnum.Value_2, UnknownEnum.Value_1, state == UnknownEnum.Value_2);
                _lr = -sign(_ecoll.x - x);
                
                if (_lr == 0)
                    _lr = scrChoose(-1, 1);
                
                x += (currSpeed * _lr);
            }
            else if (moveCount > 30 && moveCount < 180)
            {
                x += (currSpeed * _lr);
                
                if (x < 112 || x > 272)
                {
                    x = clamp(x, 112, 272);
                    state = lerp(UnknownEnum.Value_2, UnknownEnum.Value_1, state == UnknownEnum.Value_2);
                }
            }
            
            y += ySpeed;
            ySpeed += 0.2;
            z = (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground) - y;
            
            if (y > ((camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground)) && ySpeed > 0)
            {
                y = min(y, (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground));
                ySpeed = 0;
            }
            
            if (moveCount < 30)
            {
                visible = !visible;
                attackCount = 30;
            }
            
            if (moveCount-- < 0)
            {
                repeat (10)
                {
                    var _b = true;
                    x = scrIRandomRange(112, 272);
                    
                    with (o35__Enemy)
                    {
                        if (id != other.id && place_meeting(x, y, other.id) && inForeground == other.inForeground)
                            _b = false;
                    }
                    
                    if (_b)
                        break;
                }
                
                var _i = 0;
                
                while (_i <= 1)
                {
                    with (instance_create(lerp(xprevious, x, _i), y, oFX_TimedSprite))
                    {
                        sprite_index = other.sprite_index;
                        image_index = other.image_index;
                        image_speed = 0;
                        alarm[0] = 1 + round(_i * 5);
                        matte = global.palette[24];
                        depth = other.depth + 1;
                    }
                    
                    _i += 0.25;
                }
                
                moveCount = 210;
                visible = true;
            }
            
            break;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_7 = 7,
    Value_8
}
