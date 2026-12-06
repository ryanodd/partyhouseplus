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
        
        if (point_distance(x, y, o01__Player.x, o01__Player.y) < 128)
        {
            if (reloadCount == 0)
            {
                if (scrOnScreenEx(0))
                    scrSfx(sfx_toss00, 20);
                
                sprite_index = s01_GruntThrow;
                var obj = instance_create(x, y, o01_EnemyAxe);
                
                if (rand(1, 3) == 1)
                {
                    if (faceLeft)
                        obj.direction = 120;
                    else
                        obj.direction = 60;
                }
                else if (faceLeft)
                {
                    obj.direction = 110;
                }
                else
                {
                    obj.direction = 70;
                }
                
                obj.speed = 3;
                reloadCount = reloadCountMax;
            }
            
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else if (point_distance(x, y, o01__Player.x, o01__Player.y) < 64)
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
        if (o01__Player.x < (x - 96))
        {
            hspd = approach(hspd, -S_MAX_H, accel);
        }
        else if (o01__Player.x > (x + 96))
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

if (hspd != 0)
    sprite_index = s01_GruntWalk;
else if (sprite_index != s01_GruntThrow)
    sprite_index = s01_GruntStand;

if (thrownCount > 0)
    thrownCount -= 1;

if (reloadCount > 0)
    reloadCount -= 1;
