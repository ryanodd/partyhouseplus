if (instance_exists(oTextBox))
{
    speed = 0;
    hspd = 0;
    exit;
}

with (o45__pAsimov)
{
    if (aes_intro < 100)
        exit;
}

with (o45__Game)
{
    if (modeTransition != 0)
        exit;
}

event_inherited();
var accel, fric;

if (on_ground)
{
    accel = S_RUN_ACCEL;
    fric = S_RUN_FRIC;
}
else
{
    accel = S_AIR_ACCEL;
    fric = S_AIR_FRIC;
}

if (stunned)
{
    sprite_index = s45_eGruntHit;
    image_speed = 0;
    
    if (hp > 0)
    {
        image_index = 0;
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    }
    else if (on_ground)
    {
        image_index = min(image_index + 1, 2);
        
        if (vspd >= 1 && image_index < 2)
        {
            on_ground = false;
            vspd = -vspd * 0.8;
            hspd = hspd / 2;
        }
        else
        {
            vspd = 0;
            hspd = approach(hspd, 0, 0.5);
            
            if (!dead)
            {
                dead = true;
                blink = 999;
                alarm[10] = 120;
                alarm[11] = 1;
            }
        }
    }
    else
    {
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    }
    
    exit;
}
else
{
    image_speed = 0.2;
}

if (on_ground)
{
    if (!instance_exists(o45__pAsimov))
    {
        hspd = 0;
    }
    else if (state == -1)
    {
        if (o45__pAsimov.x < (x - 64))
        {
            hspd = approach(hspd, -S_MAX_H, accel);
        }
        else if (o45__pAsimov.x > (x + 64))
        {
            hspd = approach(hspd, S_MAX_H, accel);
        }
        else
        {
            moveCount = 10;
            state = 0;
        }
    }
    else if (state == 0)
    {
        hspd = 0;
        
        if (point_distance(x, y, o45__pAsimov.x, o45__pAsimov.y) < 240 && abs(o45__pAsimov.y - y) < 64)
        {
            if (reloadCount == 0)
            {
                if (moveCount > 0)
                {
                    moveCount -= 1;
                }
                else if (point_distance(x, y, o45__pAsimov.x, o45__pAsimov.y) < 96)
                {
                    if (o45__pAsimov.x < x)
                        faceLeft = true;
                    else
                        faceLeft = false;
                    
                    if (faceLeft)
                    {
                        if (instance_place(x - 16, y, obj_floor))
                        {
                            moveCount = 100;
                            state = 4;
                        }
                        else
                        {
                            moveCount = 20;
                            state = 5;
                        }
                    }
                    else if (instance_place(x + 16, y, obj_floor))
                    {
                        moveCount = 100;
                        state = 4;
                    }
                    else
                    {
                        moveCount = 20;
                        state = 5;
                    }
                }
                else
                {
                    moveCount = 100;
                    state = 1;
                }
            }
            else if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else if (point_distance(x, y, o45__pAsimov.x, o45__pAsimov.y) < 64)
            {
                moveCount = 100;
                state = 4;
            }
            else
            {
                moveCount = 100;
                state = 1;
            }
        }
        else
        {
            moveCount = 0;
        }
    }
    else if (state == 1)
    {
        if (o45__pAsimov.x < (x - 48))
        {
            hspd = approach(hspd, -S_MAX_H, accel);
        }
        else if (o45__pAsimov.x > (x + 48))
        {
            hspd = approach(hspd, S_MAX_H, accel);
        }
        else
        {
            moveCount = 10;
            state = 0;
        }
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            moveCount = 10;
            state = 0;
        }
    }
    else if (state == 2)
    {
        hspd = approach(hspd, 0, fric);
        
        if (on_ground)
        {
            state = 3;
            moveCount = 50;
        }
    }
    else if (state == 3)
    {
        hspd = approach(hspd, 0, fric);
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            moveCount = 30;
            state = 0;
        }
    }
    else if (state == 4)
    {
        if (x < o45__pAsimov.x)
            hspd = approach(hspd, -S_MAX_H, accel);
        else
            hspd = approach(hspd, S_MAX_H, accel);
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            moveCount = rand(30, 40);
            state = 0;
        }
    }
    else if (state == 5)
    {
        hspd = 0;
        sprite_index = s45_eGruntSwing;
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            moveCount = 80;
            state = 6;
            
            if (faceLeft)
                hspd = -4;
            else
                hspd = 4;
        }
    }
    else if (state == 6)
    {
        sprite_index = s45_eGruntStab;
        
        if (moveCount > 0)
            moveCount -= 1;
        
        if (hspd != 0)
        {
            hspd = approach(hspd, 0, 0.25);
        }
        else if (moveCount == 0)
        {
            moveCount = 20;
            state = 0;
        }
    }
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (hspd != 0)
{
    if (sprite_index != s45_eGruntStab)
        sprite_index = s45_eGruntWalk;
}
else if (sprite_index != s45_eGruntStand && sprite_index != s45_eGruntSwing)
{
    sprite_index = s45_eGruntStand;
}

if (thrownCount > 0)
    thrownCount -= 1;

if (reloadCount > 0)
    reloadCount -= 1;

if (hspd < 0)
    faceLeft = true;
else if (hspd > 0)
    faceLeft = false;
