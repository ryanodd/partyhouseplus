event_inherited();
var accel;

if (on_ground)
{
    accel = S_RUN_ACCEL;
    var fric = S_RUN_FRIC;
}
else
{
    accel = S_AIR_ACCEL;
    var fric = S_AIR_FRIC;
}

if (on_ground)
{
    if (!instance_exists(o01__Player))
    {
        hspd = 0;
    }
    else if (state == 0)
    {
        sprite_index = s01_Chicken;
        hspd = 0;
        
        if (instance_exists(o01__Player))
        {
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else if (point_distance(x, y, o01__Player.x, o01__Player.y) < 96 && !(o01__Player.x > x && place_meeting(x - 16, y, obj_floor)) && !(o01__Player.x < x && place_meeting(x + 16, y, obj_floor)))
            {
                moveCount = 100;
                state = 4;
            }
            else if (point_distance(x, y, o01__Player.x, o01__Player.y) < 192 && !(o01__Player.x > x && place_meeting(x - 16, y, obj_floor)) && !(o01__Player.x < x && place_meeting(x + 16, y, obj_floor)))
            {
                if (o01__Player.x < x)
                    faceLeft = true;
                else if (o01__Player.x > x)
                    faceLeft = false;
                
                hspd = 0;
                state = 2;
                moveCount = 30;
                sprite_index = s01_ChickenAttack;
            }
            else
            {
                moveCount = 100;
                state = 1;
            }
        }
    }
    else if (state == 1)
    {
        if (o01__Player.x < (x - 128) || place_meeting(x + 96, y, obj_floor))
        {
            hspd = approach(hspd, -S_MAX_H, accel);
        }
        else if (o01__Player.x > (x + 128) || place_meeting(x - 96, y, obj_floor))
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
        hspd = 0;
        
        if (!instance_exists(o01__Player))
        {
            state = 0;
        }
        else if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            if (scrOnScreenEx(0))
                scrSfx(sfx_shot08, 21);
            
            var obj;
            
            if (faceLeft)
            {
                obj = instance_create(x - 20, y - 32, o01_FireballBig);
                
                if (o01__Player.x < x)
                    obj.direction = point_direction(obj.x, obj.y, o01__Player.x, o01__Player.y - (shotCount * 12));
                else
                    obj.direction = point_direction(obj.x, obj.y, x + (x - o01__Player.x), o01__Player.y - (shotCount * 12));
            }
            else
            {
                obj = instance_create(x + 20, y - 32, o01_FireballBig);
                
                if (o01__Player.x > x)
                    obj.direction = point_direction(obj.x, obj.y, o01__Player.x, o01__Player.y - (shotCount * 12));
                else
                    obj.direction = point_direction(obj.x, obj.y, x - (o01__Player.x - x), o01__Player.y - (shotCount * 12));
            }
            
            obj.direction += randSpace(20);
            obj.speed = 2;
            obj.grav = false;
            shotCount += 1;
            
            if (shotCount >= shotCountMax)
            {
                shotCount = 0;
                state = 4;
                moveCount = 60;
            }
            else
            {
                moveCount = 5;
            }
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
    sprite_index = s01_ChickenWalk;
else if (sprite_index != s01_ChickenAttack)
    sprite_index = s01_Chicken;

if (thrownCount > 0)
    thrownCount -= 1;

if (reloadCount > 0)
    reloadCount -= 1;
