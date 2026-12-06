event_inherited();

if (instance_exists(o07_Player))
{
    if (point_distance(x, y, o07_Player.x, o07_Player.y) < 128 && abs(o07_Player.y - y) <= 32)
        speed = 2.5;
    else
        speed = 1;
}
else
{
    speed = 1;
}

if (state == 0)
{
    if (hspeed > 0)
        faceLeft = false;
    else if (hspeed < 0)
        faceLeft = true;
    
    if (place_meeting(x + hspeed, y, obj_floor) || place_meeting(x + hspeed, y, obj_jumpthru))
        hspeed *= -1;
    
    if (faceLeft)
    {
        if (!place_meeting((x - 16) + hspeed, y + (8 * image_yscale), obj_floor) && !place_meeting((x - 16) + hspeed, y + (8 * image_yscale), obj_jumpthru))
        {
            faceLeft = !faceLeft;
            hspeed *= -1;
        }
    }
    else if (!place_meeting(x + 16 + hspeed, y + (8 * image_yscale), obj_floor) && !place_meeting(x + 16 + hspeed, y + (8 * image_yscale), obj_jumpthru))
    {
        faceLeft = !faceLeft;
        hspeed *= -1;
    }
}
