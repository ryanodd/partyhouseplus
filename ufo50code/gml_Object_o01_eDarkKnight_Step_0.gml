event_inherited();

if (on_ground)
{
    var accel = S_RUN_ACCEL;
    var fric = S_RUN_FRIC;
}
else
{
    var accel = S_AIR_ACCEL;
    var fric = S_AIR_FRIC;
}

if (on_ground)
{
    if (state == 0)
    {
        image_speed = 0.1;
        
        if (hspd == 0)
        {
            if (faceLeft)
                hspd = -S_MAX_H;
            else
                hspd = S_MAX_H;
            
            sprite_index = s01_DarkKnight;
        }
        
        if (hspd > 0)
            faceLeft = false;
        else if (hspd < 0)
            faceLeft = true;
        
        if (place_meeting(x + (24 * hspd), y, obj_floor))
            hspd *= -1;
        
        if (faceLeft)
        {
            if (!place_meeting((x - 24) + hspd, y + 8, obj_floor))
            {
                faceLeft = !faceLeft;
                hspd *= -1;
            }
        }
        else if (!place_meeting(x + 24 + hspd, y + 8, obj_floor))
        {
            faceLeft = !faceLeft;
            hspd *= -1;
        }
        
        if (instance_exists(o01__Player))
        {
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else if (point_distance(x, y, o01__Player.x, o01__Player.y) < 128)
            {
                if (o01__Player.x < x)
                    faceLeft = true;
                else if (o01__Player.x > x)
                    faceLeft = false;
                
                image_speed = 0.1;
                sprite_index = s01_DarkKnightAttack;
                image_index = 0;
                hspd = 0;
                state = 1;
                moveCount = 30;
            }
        }
    }
    else if (state == 1)
    {
        hspd = 0;
    }
    else if (state == 2)
    {
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            shotCount = 0;
            state = 0;
            moveCount = 30;
        }
    }
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (thrownCount > 0)
    thrownCount -= 1;
