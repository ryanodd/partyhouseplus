event_inherited();

if (global.textboxExists || invincibility < 0)
{
    x = xprevious;
    y = yprevious;
    exit;
}

if (bump > 0 || stun > 0)
{
    if (bump > 0)
        bump--;
    
    if (stun > 0)
        stun--;
    
    speed *= 0.9;
    moveCount = moveCountMax;
    image_angle += 90;
    
    if (instance_place(x + (sign(hspeed) * max(1, abs(hspeed))), y, obj_floor))
    {
        hspeed *= -0.5;
        bump = 0;
        stun = 0;
    }
    
    if (instance_place(x, y + (sign(vspeed) * max(1, abs(hspeed))), obj_floor))
    {
        vspeed *= -0.5;
        bump = 0;
        stun = 0;
    }
    
    with (itemHolding)
        visible = true;
    
    itemHolding = -4;
    state = 0;
    exit;
}

if (state == 0)
{
    image_angle = 0;
    image_speed = 0.2;
    faceLeft = hspeed < 0;
    var _chase = 0;
    
    if (instance_exists(o10_Player) && !global.g10_playerIsDead)
    {
        if (point_distance(x, y, o10_Player.x, o10_Player.y) < 80 || moveCount < moveCountMax)
        {
            _chase = 1;
            var _x = o10_Player.x;
            var _y = o10_Player.y;
            var _stealwhat = -1;
            
            for (var i = 0; i < array_length(o10_Game.carry); i++)
            {
                _x = o10_Game.carry[i].x;
                _y = o10_Game.carry[i].y;
                _stealwhat = i;
            }
            
            if (speed > 0)
                speed = 0.5 + (1 * (moveCount / moveCountMax));
            
            if (point_distance(x, y, _x, _y) < 8)
            {
                o10_Player.toDrop = _stealwhat;
                
                with (o10_Player)
                    event_user(2);
                
                with (o10__Item)
                {
                    if (canMove && dropped == 80 && point_distance(x, y, other.x, other.y) < 32)
                    {
                        scrSfx(sfx_grind02, 50);
                        orbit_x = other.x - 8;
                        orbit_y = other.y - 8;
                        orbit_dist = 0;
                        x = other.x;
                        y = other.y;
                        dropped = 10;
                        other.itemHolding = id;
                        scrTextPopup(x, y, scrString("stolen"), 60);
                    }
                }
                
                state = 1;
                moveCount = moveCountMax;
                exit;
            }
            else if (_stealwhat == -1)
            {
                _chase = -1;
            }
            else
            {
                moveCount--;
                
                if (moveCount <= 0)
                {
                    var _dir = point_direction(x, y, _x, _y);
                    hspeed = lengthdir_x(0.5, _dir);
                    vspeed = lengthdir_y(0.5, _dir);
                    moveCount = moveCountMax;
                }
            }
        }
        
        if (_chase == -1 && !place_meeting(xstart, ystart, o10_eAnemoneD))
        {
            moveCount--;
            
            if (moveCount <= 0)
            {
                var _dir = point_direction(o10_Player.x, o10_Player.y, x, y);
                hspeed = lengthdir_x(2, _dir);
                vspeed = lengthdir_y(2, _dir);
                moveCount = moveCountMax;
            }
        }
    }
    
    if (_chase == 0)
    {
        var _dir = point_direction(x, y, xstart, ystart);
        var _dist = point_distance(x, y, xstart, ystart);
        hspeed = lengthdir_x(min(1, _dist), _dir);
        vspeed = lengthdir_y(min(1, _dist), _dir);
        
        if (_dist == 0)
            speed = 0;
    }
}

if (state == 1)
{
    image_angle = 0;
    image_speed = 0.2;
    faceLeft = hspeed < 0;
    var _anemonex = xstart;
    var _anemoney = ystart;
    var _dist = 10000;
    
    with (o10_eAnemoneD)
    {
        if (!collision_line(x, y, other.x, other.y, obj_floor, true, false) && point_distance(x, y, other.x, other.y) < _dist)
        {
            _anemonex = x;
            _anemoney = y;
            _dist = point_distance(x, y, other.x, other.y);
            other.depth = depth + 1;
        }
    }
    
    with (itemHolding)
    {
        if (point_distance(x, y, other.x, other.y) < 16 && dropped >= 0 && canMove)
        {
            orbit_x = other.x - 8;
            orbit_y = other.y - 8;
            orbit_dist = 0;
            x = other.x - 8;
            y = other.y - 8;
            dropped = 10;
            depth = other.depth + 1;
            visible = !visible;
        }
    }
    
    if (_dist < 10000)
    {
        var _dir = point_direction(x, y, _anemonex, _anemoney);
        _dist = point_distance(x, y, _anemonex, _anemoney);
        hspeed = lengthdir_x(min(0.75, _dist), _dir);
        vspeed = lengthdir_y(min(0.75, _dist), _dir);
    }
    else
    {
        var _dir = point_direction(o10_Player.x, o10_Player.y, x, y);
        hspeed = lengthdir_x(1, _dir);
        vspeed = lengthdir_y(1, _dir);
    }
}

if (instance_place(x + (sign(hspeed) * max(1, abs(hspeed))), y, obj_floor))
{
    hspeed *= -0.5;
    bump = 0;
    stun = 0;
}

if (instance_place(x, y + (sign(vspeed) * max(1, abs(hspeed))), obj_floor))
{
    vspeed *= -0.5;
    bump = 0;
    stun = 0;
}
