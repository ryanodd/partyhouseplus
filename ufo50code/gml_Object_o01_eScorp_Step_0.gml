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

if (on_ground)
{
    if (!instance_exists(o01__Player))
    {
        hspd = 0;
    }
    else if (state == 0)
    {
        hspd = 0;
        
        if (point_distance(x, y, o01__Player.x, o01__Player.y) < 256)
        {
            if (reloadCount == 0)
            {
                sprite_index = s01_ScorpPrep;
                state = 5;
                moveCount = 60;
                exit;
            }
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else if (point_distance(x, y, o01__Player.x, o01__Player.y) < 128)
            {
                if (rand(1, 4) == 1)
                {
                    moveCount = 60;
                    state = 1;
                }
                else if (place_meeting(x + (sign(x - o01__Player.x) * 8), y, obj_floor))
                {
                    if (rand(1, 2) == 1)
                    {
                        moveCount = 90;
                        state = 1;
                    }
                    else
                    {
                        reloadCount = 0;
                        sprite_index = s01_ScorpPrep;
                        state = 5;
                        moveCount = 60;
                    }
                }
                else
                {
                    moveCount = 40;
                    state = 4;
                }
            }
            else
            {
                moveCount = 80;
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
        if (o01__Player.x < (x - 96) || (o01__Player.x < x && place_meeting(x + 64, y, obj_floor)))
        {
            hspd = approach(hspd, -S_MAX_H, accel);
        }
        else if (o01__Player.x > (x + 96) || (o01__Player.x > x && place_meeting(x - 64, y, obj_floor)))
        {
            hspd = approach(hspd, S_MAX_H, accel);
        }
        else
        {
            moveCount = 30;
            state = 0;
        }
        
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
        if (x < o01__Player.x)
            hspd = approach(hspd, -S_MAX_H, accel);
        else
            hspd = approach(hspd, S_MAX_H, accel);
        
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
    else if (state == 5)
    {
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            if (scrOnScreenEx(0))
                scrSfx(sfx_jump02, 20);
            
            sprite_index = s01_ScorpThrow;
            var obj = instance_create(x, y - 32, o01_eWorm);
            obj.alarm[0] = 480;
            obj.state = 1;
            
            if (faceLeft)
                obj.hspd = -2;
            else
                obj.hspd = 2;
            
            obj.vspd = -1.8;
            reloadCount = reloadCountMax;
            moveCount = 30;
            state = 0;
        }
    }
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (instance_exists(o01__Player))
{
    if (o01__Player.x < x)
        faceLeft = true;
    else
        faceLeft = false;
}

if (sprite_index != s01_ScorpThrow && sprite_index != s01_ScorpPrep)
{
    if (hspd != 0)
        sprite_index = s01_ScorpWalk;
    else
        sprite_index = s01_Scorp;
}

if (thrownCount > 0)
    thrownCount -= 1;

if (reloadCount > 0)
    reloadCount -= 1;
