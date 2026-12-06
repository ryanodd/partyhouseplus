event_inherited();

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
    if (faceLeft)
        hspeed = approach(hspeed, -1, 0.05);
    else
        hspeed = approach(hspeed, 1, 0.05);
    
    if (moveCount-- <= 0)
        moveCount = moveCountMax * 6;
    
    var _xdir = sign(hspeed);
    
    if (moveCount < 60 && !place_meeting(x + (_xdir * 16), ystart + 16, obj_floor) && !place_meeting(x + (_xdir * 16), ystart - 16, obj_floor) && !place_meeting(x, ystart - 16, obj_floor) && !place_meeting(x, ystart + 16, obj_floor))
    {
        y = lerp(y, ystart + lengthdir_y(16, moveCount * 6), 0.2);
    }
    else
    {
        loopX = x + (hspeed * 6);
        y = approach(y, ystart, 1);
    }
    
    if (instance_place(x + hspeed, y, obj_floor))
    {
        x = xprevious;
        _xdir = sign(hspeed);
        
        repeat (abs(hspeed))
        {
            if (place_meeting(x + _xdir, y, obj_floor))
                x += _xdir;
            else
                break;
        }
        
        hspeed = 0;
        moveCount = moveCountMax;
        faceLeft = !faceLeft;
        sprite_index = s10_FishReady;
        state = 1;
    }
}

if (state == 1)
{
    y = ystart;
    
    if (moveCount-- <= 0)
    {
        hspeed = 0;
        
        if (instance_place(x + 2, y, obj_floor))
        {
            hspeed = -3;
            faceLeft = true;
        }
        else if (instance_place(x - 2, y, obj_floor))
        {
            hspeed = 3;
            faceLeft = false;
        }
        else
        {
            hspeed = scrChoose(-3, 3);
            faceLeft = hspeed < 0;
        }
        
        moveCount = moveCountMax * 6;
        sprite_index = s10_Fish;
        state = 0;
    }
}

if (instance_place(x, y, obj_floor))
{
    hspeed = 0;
    x -= sign(x - xstart);
}

if (instance_place(x, y + vspeed, obj_floor))
    vspeed = 0;
