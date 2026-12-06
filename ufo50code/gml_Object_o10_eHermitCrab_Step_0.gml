event_inherited();

if (global.textboxExists || invincibility < 0)
{
    x = xprevious;
    y = yprevious;
    exit;
}

if (state == 0)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 1;
        sprite_index = s10_HermitHide;
        hspeed = 0;
        moveCount = moveCountMax;
        invincibility = 999;
    }
    
    if (hspeed > 0)
        faceLeft = false;
    else if (hspeed < 0)
        faceLeft = true;
    
    if (place_meeting(x + hspeed, y, obj_floor) && !place_meeting(x, y, obj_floor))
        hspeed *= -1;
    
    if (faceLeft)
    {
        if (!place_meeting((x - 16) + hspeed, y + 8, obj_floor))
        {
            if (!place_meeting(x + 8, y, obj_floor))
            {
                faceLeft = !faceLeft;
                hspeed *= -1;
            }
            else
            {
                hspeed = 0;
            }
        }
    }
    else if (!place_meeting(x + 16 + hspeed, y + 8, obj_floor))
    {
        if (!place_meeting(x - 8, y, obj_floor))
        {
            faceLeft = !faceLeft;
            hspeed *= -1;
        }
        else
        {
            hspeed = 0;
        }
    }
    
    if (shotCount > 0)
    {
        shotCount -= 1;
    }
    else if (!global.g10_playerIsDead && instance_exists(oPlayer) && point_distance(x, y, oPlayer.x, oPlayer.y) < 128)
    {
        if (oPlayer.y <= (y + 16))
        {
            if (instance_number(o10__EnemyShot) < 3)
            {
                scrSfx(sfx_shot11, 30, false, false);
                var obj = instance_create(x, y, o10__EnemyShot);
                obj.direction = point_direction(obj.x, obj.y, oPlayer.x, oPlayer.y);
                obj.friction = 0.01;
                obj.speed = 1;
            }
            
            shotCount = shotCountMax;
        }
    }
}
else if (state == 1)
{
    if (moveCount < 20)
    {
        x = xstart + lengthdir_x(1, (current_time div 10) * 45);
    }
    else
    {
        xstart = x;
        ystart = y;
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        x = xstart;
        y = ystart;
        
        if (!global.g10_playerIsDead && scrDistToPlayer() < 96 && !collision_line(x, y, oPlayer.x, oPlayer.y, obj_floor, false, false) && image_angle == 0)
        {
            scrSfx(sfx_toss01, 40);
            state = 2;
            
            if (faceLeft)
                hspeed = -2;
            else
                hspeed = 2;
            
            vspeed = -2;
            moveCount = moveCountMax;
            shotCount = shotCountMax;
            invincibility = 999;
        }
        else
        {
            image_angle = 0;
            state = 0;
            sprite_index = s10_Hermit;
            
            if (faceLeft)
                hspeed = -1;
            else
                hspeed = 1;
            
            moveCount = moveCountMax;
            shotCount = shotCountMax;
            invincibility = 0;
        }
    }
}
else if (state == 2)
{
    if (moveCount < (moveCountMax - 4))
    {
        hspeed = approach(hspeed, 0, 0.1);
        vspeed = 1;
        image_angle = 180;
        
        if (place_meeting(x, y + 1, obj_floor) && !place_meeting(x, y, obj_floor))
        {
            state = 1;
            hspeed = 0;
            vspeed = 0;
            moveCount = moveCountMax div 2;
            invincibility = 999;
        }
    }
    else
    {
        hspeed = sign(hspeed) * 2;
        vspeed = sign(vspeed) * 2;
        image_angle = scrWrap(image_angle + 90, 360);
        
        if (place_meeting(x + hspeed, y, obj_floor))
        {
            hspeed *= -1;
            moveCount--;
        }
        
        if (place_meeting(x, y + vspeed, obj_floor))
        {
            if (vspeed < 0)
                moveCount--;
            
            vspeed *= -1;
        }
        
        if (moveCount < (moveCountMax - 4))
            vspeed = -2;
    }
}
