event_inherited();

if (bump > 0 || stun > 0)
{
    bump = max(bump - 1, 0);
    stun = max(stun - 1, 0);
    speed *= 0.9;
    moveCount = moveCountMax * 6;
    
    if (instance_place(x + hspeed, y, obj_floor))
    {
        hspeed = 0;
        bump = 0;
        stun = 0;
    }
    
    if (instance_place(x, y + vspeed, obj_floor))
    {
        vspeed = 0;
        bump = 0;
        stun = 0;
    }
    
    exit;
}

if (state == 0)
{
    image_speed = 0.1;
    sprite_index = s10_MantaSwim;
    speed = 1;
    var _y = approach(y, round(y / 8) * 8, 1);
    
    if (!place_meeting(x, _y, obj_floor))
        y = _y;
    
    if (instance_place(x + lengthdir_x(32, direction), y + lengthdir_y(32, direction), obj_floor))
    {
        turnDir = 0;
        state = 1;
        moveCount = moveCountMax;
    }
}

if (state == 1)
{
    sprite_index = s10_MantaGlide;
    speed = 1;
    image_speed = 0;
    image_index = round(direction / 45);
    
    if (instance_place(x + lengthdir_x(48, direction), y + lengthdir_y(48, direction), obj_floor) || (y + lengthdir_y(48, direction)) > room_height || (y + lengthdir_y(48, direction)) < 0)
    {
        var _turn = false;
        
        for (var i = 24; i < 64; i += 16)
        {
            if (instance_place(x + lengthdir_x(16, direction) + lengthdir_x(i, direction + 90), y + lengthdir_y(16, direction) + lengthdir_y(i, direction + 90), obj_floor) || instance_place(x + lengthdir_x(16, direction) + lengthdir_x(i, direction - 90), y + lengthdir_y(16, direction) + lengthdir_y(i, direction - 90), obj_floor) || (y + lengthdir_y(48, direction)) > room_height || (y + lengthdir_y(48, direction)) < 0)
            {
                if (!instance_place(x + lengthdir_x(16, direction) + lengthdir_x(i, direction + 90), y + lengthdir_y(16, direction) + lengthdir_y(i, direction + 90), obj_floor))
                {
                    turnDir = approach(turnDir, 10, 1);
                    _turn = true;
                }
                else if (!instance_place(x + lengthdir_x(16, direction) + lengthdir_x(i, direction - 90), y + lengthdir_y(16, direction) + lengthdir_y(i, direction - 90), obj_floor))
                {
                    turnDir = approach(turnDir, -10, 1);
                    _turn = true;
                }
                else if (!instance_place(x + lengthdir_x(i, direction + 90), y + lengthdir_y(i, direction + 90), obj_floor))
                {
                    turnDir = approach(turnDir, 10, 1);
                    _turn = true;
                }
                else if (!instance_place(x + lengthdir_x(i, direction - 90), y + lengthdir_y(i, direction - 90), obj_floor))
                {
                    turnDir = approach(turnDir, -10, 1);
                    _turn = true;
                }
                
                if (_turn)
                    break;
            }
        }
        
        direction += turnDir;
        faceLeft = false;
        moveCount = max(moveCountMax * 0.15, moveCount++);
        speed = approach(speed, 0.5, 0.1);
    }
    else
    {
        direction = round(direction / 45) * 45;
        turnDir = approach(turnDir, 0, 0.1);
    }
    
    if (moveCount-- <= 0 && (abs(angle_difference(direction, 0)) <= 45 || abs(angle_difference(direction, 180)) <= 45))
    {
        direction = round(direction / 180) * 180;
        faceLeft = direction == 180;
        state = 0;
        moveCount = moveCountMax;
    }
}

if (place_meeting(x + hspeed, y, obj_floor))
{
    repeat (6)
    {
        var _y = y;
        
        if (!place_meeting(x, _y - 1, obj_floor))
            y -= 1;
        else if (!place_meeting(x, _y + 1, obj_floor))
            y += 1;
        else
            break;
    }
    
    if (place_meeting(x + hspeed, y, obj_floor))
    {
        repeat (abs(hspeed))
        {
            if (!place_meeting(x + sign(hspeed), y, obj_floor))
                x += sign(hspeed);
            else
                break;
        }
        
        hspeed = 0;
    }
}

if (place_meeting(x, y + vspeed, obj_floor))
{
    repeat (6)
    {
        var _x = x;
        
        if (!place_meeting(_x + 1, y, obj_floor))
            x -= 1;
        else if (!place_meeting(_x - 1, y, obj_floor))
            x += 1;
        else
            break;
    }
    
    if (place_meeting(x, y + vspeed, obj_floor))
    {
        repeat (abs(vspeed))
        {
            if (!place_meeting(x, y + sign(vspeed), obj_floor))
                y += sign(vspeed);
            else
                break;
        }
        
        vspeed = 0;
    }
}

if (place_meeting(x, y, obj_floor))
{
    x = xprevious;
    y = yprevious;
}
