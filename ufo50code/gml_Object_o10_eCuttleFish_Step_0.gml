event_inherited();

if (bump > 0 || stun > 0)
{
    bump = max(bump - 1, 0);
    stun = max(stun - 1, 0);
    speed *= 0.9;
    moveCount = moveCountMax;
    sprite_index = s10_Cuttlefish;
    visible = max(bump, stun) % 2;
    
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
    
    sprite_index = s10_Cuttlefish;
    
    if (moveCount < 60)
    {
        visible = false;
    }
    else if (moveCount < 100)
    {
        sprite_index = s10_CuttlefishVanish;
        image_speed = 0;
        image_index = lerp(0, 6, vanishCount);
        vanishCount = min(vanishCount + 0.1, 1);
    }
    
    if (moveCount-- <= 0)
        moveCount = moveCountMax * 6;
    
    if (true && !place_meeting(x + (sign(hspeed) * 16), ystart + 16, obj_floor) && !place_meeting(x, ystart + 16, obj_floor) && !place_meeting(x + (sign(hspeed) * 16), ystart - 16, obj_floor) && !place_meeting(x, ystart - 16, obj_floor))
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
        
        repeat (abs(hspeed))
        {
            if (place_meeting(x + sign(hspeed), y, obj_floor))
                x += sign(hspeed);
            else
                break;
        }
        
        hspeed = 0;
        state = 1;
        moveCount = moveCountMax;
        faceLeft = !faceLeft;
    }
}

if (state == 1)
{
    visible = true;
    
    if (moveCount < 10)
    {
        sprite_index = s10_Cuttlefish;
        image_speed = 0.2;
    }
    else if (moveCount < 20)
    {
        sprite_index = s10_CuttlefishVanish;
        image_speed = 0;
        image_index = lerp(0, 6, vanishCount);
        vanishCount = max(vanishCount - 0.1, 0);
    }
    
    y = ystart;
    
    if (moveCount-- <= 0)
    {
        hspeed = 0;
        
        if (instance_place(x + 2, y, obj_floor))
        {
            hspeed = -1;
            faceLeft = true;
        }
        else if (instance_place(x - 2, y, obj_floor))
        {
            hspeed = 1;
            faceLeft = false;
        }
        else
        {
            hspeed = scrChoose(-3, 3);
            faceLeft = hspeed < 0;
        }
        
        state = 0;
        moveCount = moveCountMax * 6;
    }
}

if (instance_place(x, y, obj_floor))
{
    hspeed = 0;
    x -= sign(x - xstart);
}

if (instance_place(x, y + vspeed, obj_floor))
    vspeed = 0;
