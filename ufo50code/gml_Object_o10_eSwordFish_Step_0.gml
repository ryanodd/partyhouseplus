event_inherited();

if (global.textboxExists || invincibility < 0)
{
    x = xprevious;
    y = yprevious;
    exit;
}

if (bump > 0 || stun > 0)
{
    bump = max(bump - 1, 0);
    stun = max(stun - 1, 0);
    speed *= 0.9;
    moveCount = moveCountMax;
    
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
    sprite_index = s10_Swordfish;
    image_speed = 0.08;
    moveCount--;
    
    if (moveCount <= 0)
    {
        if (faceLeft)
            hspeed = approach(hspeed, -2, 0.15);
        else
            hspeed = approach(hspeed, 2, 0.15);
    }
    
    vspeed = 0;
    
    if (instance_exists(o10_Player))
    {
        if (abs(o10_Player.y - y) < 64 && (o10_Player.x < x) == faceLeft && !collision_rectangle(x - (sign(o10_Player.x - x) * 16), y + 8, o10_Player.x, o10_Player.y - 8, obj_floor, true, false))
        {
            if (abs(hspeed) <= 3 && !place_meeting(x + (sign(hspeed) * 16), approach(y, o10_Player.y, 1), obj_floor))
                y = approach(y, o10_Player.y, 2);
            
            if (abs(o10_Player.x - x) < 96 && abs(o10_Player.y - y) < 8 && moveCount <= 0)
            {
                scrSfx(sfx_stab02, 41);
                state = 1;
                hspeed = 0;
                moveCount = 15;
            }
        }
        else
        {
            y = approach(y, ystart, 1);
        }
    }
    
    if (instance_place(x + (sign(hspeed) * 8), y, obj_floor))
    {
        if (abs(hspeed) >= 4)
        {
            scrSfx(sfx_kneel00, 42);
            
            repeat (8)
            {
                if (!place_meeting(x + sign(hspeed), y, obj_floor))
                    x += sign(hspeed);
                else
                    break;
            }
            
            hspeed = 0;
            state = 2;
            moveCount = moveCountMax * 4;
        }
        else
        {
            x = xprevious;
            
            repeat (abs(hspeed))
            {
                if (!place_meeting(x + sign(hspeed), y, obj_floor))
                    x += sign(hspeed);
                else
                    break;
            }
            
            hspeed = 0;
            faceLeft = !faceLeft;
        }
    }
}

if (state == 1)
{
    image_speed = 0.5;
    
    if (!place_meeting(x - 1, y, obj_floor) && !place_meeting(x + 1, y, obj_floor))
    {
        if (faceLeft)
            hspeed = 1;
        else
            hspeed = -1;
    }
    
    if (moveCount-- <= 0)
    {
        if (faceLeft)
            hspeed = -8;
        else
            hspeed = 8;
        
        state = 0;
        moveCount = moveCountMax;
    }
}

if (state == 2)
{
    sprite_index = s10_SwordfishStuck;
    image_speed = 0;
    
    if (moveCount-- <= 0)
    {
        faceLeft = !faceLeft;
        state = 0;
        moveCount = moveCountMax;
    }
}

if (instance_place(x, y, obj_floor))
{
    hspeed = 0;
    x -= sign(x - xstart);
}

if (instance_place(x, y + vspeed, obj_floor))
    vspeed = 0;
