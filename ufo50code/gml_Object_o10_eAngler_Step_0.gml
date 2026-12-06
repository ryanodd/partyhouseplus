event_inherited();

if (global.textboxExists || invincibility < 0)
{
    x = xprevious;
    y = yprevious;
    exit;
}

var _dist = 9999;
var _inShadow = false;
var _px = -999;
var _py = -999;
var _player_is_alive = instance_exists(o10_Player) && !global.g10_playerIsDead;

if (_player_is_alive)
{
    _px = o10_Player.x;
    _py = o10_Player.y;
    _dist = point_distance(_px, _py, x, y);
}

if (_dist < 96 && (_dist > 64 || place_meeting(x, y, obj_floor)))
    _inShadow = true;

if (bump > 0 || stun > 0)
{
    if (bump > 0)
        bump--;
    
    if (stun > 0)
        stun--;
    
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
    if (direction == 0)
    {
        moveUp = -sign(ystart - y);
        direction = 90;
    }
    
    if (_player_is_alive)
    {
        faceLeft = _px < x;
        _dist = point_distance(_px, _py, x, y);
    }
    
    if (_dist >= 96 || _inShadow)
    {
        if (_dist <= 96)
        {
            if (_player_is_alive)
                moveUp = _py < y;
            
            if (moveUp)
                vspeed = approach(vspeed, -1, 0.05);
            else
                vspeed = approach(vspeed, 1, 0.05);
        }
        
        hspeed = lengthdir_y(1, moveCount * 2);
    }
    else
    {
        if (_player_is_alive)
            moveUp = _py < y;
        
        if (moveUp)
            vspeed = approach(vspeed, -1, 0.05);
        else
            vspeed = approach(vspeed, 1, 0.05);
        
        if (_player_is_alive && abs(_py - y) < 16)
        {
            vspeed = approach(vspeed, sign(vspeed) * 0.5, 0.1);
            hspeed = approach(hspeed, lengthdir_y(3, moveCount * 5), 0.1);
        }
    }
    
    if (_player_is_alive && scrOnScreenEx(-16))
    {
        if (shotCount++ == shotCountMax)
        {
            scrSfx(sfx_shot11, 30, false, false);
            var obj = instance_create(x + (image_xscale * 9), y - 13, o10__EnemyShot);
            obj.direction = point_direction(obj.x, obj.y, _px, _py) + (scrRandomRange(-20, 20) * shotNumb);
            obj.friction = 0.05;
            obj.speed = 3 + shotNumb;
            shotNumb++;
            
            if (shotNumb < 3)
            {
                shotCount = shotCountMax - 10;
            }
            else
            {
                shotCount = 0;
                shotNumb = 0;
            }
        }
    }
    else
    {
        shotCount = 0;
        shotNumb = 0;
    }
    
    moveCount--;
    
    if ((moveCount % 360) <= 0)
        moveCount = 360;
    
    if (instance_place(xstart, y + vspeed, obj_floor) || instance_place(x, y + vspeed, obj_floor))
    {
        y = yprevious;
        
        repeat (abs(vspeed))
        {
            if (!place_meeting(xstart, y + sign(vspeed), obj_floor) && !place_meeting(x, y + sign(vspeed), obj_floor))
                y += sign(vspeed);
            else
                break;
        }
        
        vspeed = 0;
        state = 1;
        moveCount = moveCountMax;
        moveUp = !moveUp;
    }
}

if (state == 1)
{
    vspeed = 0;
    hspeed = 0;
    x = approach(x, xstart, 1);
    
    if (moveCount-- <= 0)
    {
        vspeed = 0;
        
        if (instance_place(xstart, y + 2, obj_floor) || instance_place(x, y + 2, obj_floor))
        {
            vspeed = -1.5;
            moveUp = true;
        }
        else if (instance_place(xstart, y - 2, obj_floor) || instance_place(x, y - 2, obj_floor))
        {
            vspeed = 1.5;
            moveUp = false;
        }
        else
        {
            vspeed = -sign(ystart - y);
            moveUp = vspeed < 0;
        }
        
        state = 0;
        moveCount = moveCountMax * 6;
    }
}

if (instance_place(x + hspeed, y, obj_floor))
{
    hspeed = 0;
    x -= sign(x - xstart);
}

if (instance_place(x, y + vspeed, obj_floor))
{
    vspeed = 0;
    y -= sign(y - ystart);
}
