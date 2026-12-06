if (scr07_CheckEnemyFreeze(true, true, false))
    exit;

event_inherited();

if (is_undefined(flip))
    exit;

if (on_ground)
{
    moveCount = max(moveCount - 1, 0);
    
    if (moveCount == 0)
    {
        if (hspd == 0)
        {
            if (instance_exists(o07_Player))
            {
                if (o07_Player.x != x)
                    hspd = 2 * sign(o07_Player.x - x);
            }
            else if (faceLeft)
            {
                hspd = -2;
            }
            else
            {
                hspd = 2;
            }
            
            image_speed = 0.2;
            moveCount = 80;
        }
        else
        {
            hspd = 0;
            image_speed = 0;
            moveCount = 60;
        }
    }
    
    if (hspd > 0)
        faceLeft = false;
    else if (hspd < 0)
        faceLeft = true;
    
    if (place_meeting(x + hspd, y, obj_floor) || place_meeting(x + hspd, y, obj_jumpthru) || place_meeting(x + hspd, y, o07_zDoor))
        hspd *= -1;
    
    if (faceLeft)
    {
        if (!place_meeting((x - 16) + hspd, y + (8 * image_yscale), obj_floor) && !place_meeting((x - 16) + hspd, y + (8 * image_yscale), obj_jumpthru))
            hspd *= -1;
    }
    else if (!place_meeting(x + 16 + hspd, y + (8 * image_yscale), obj_floor) && !place_meeting(x + 16 + hspd, y + (8 * image_yscale), obj_jumpthru))
    {
        hspd *= -1;
    }
    
    if (!(place_meeting(x, y + (8 * image_yscale), obj_floor) || place_meeting(x, y + (8 * image_yscale), obj_jumpthru)))
    {
        hspd = 0;
        moveCount = 0;
    }
    
    if (instance_exists(o07_Player))
    {
        if (o07_Player.flip != flipPrev)
        {
            flip = o07_Player.flip;
            hspd = 0;
            vspd = 0;
        }
        
        flipPrev = o07_Player.flip;
    }
}
else if (image_yscale == 1)
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}
else
{
    vspd = approach(vspd, -S_MAX_V, S_GRAVITY);
}

if (yScaleStart == -1)
{
    if (flip)
        image_yscale = yScaleStart;
    else
        image_yscale = -yScaleStart;
}
else if (flip)
{
    image_yscale = yScaleStart;
}
else
{
    image_yscale = -yScaleStart;
}

if (hspd < 0)
    faceLeft = true;
else if (hspd > 0)
    faceLeft = false;
