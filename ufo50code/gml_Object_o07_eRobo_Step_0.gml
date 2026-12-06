if (instance_exists(oTextBox) || (verify(o07__Game) && o07__Game.state != 0) || (verify(o07_Player) && o07_Player.sprite_index == s07_pRespawn))
{
    x -= hspeed;
    y -= vspeed;
    image_index -= image_speed;
    exit;
}

event_inherited();

if (state == 0)
{
    if (hspeed > 0)
        faceLeft = false;
    else if (hspeed < 0)
        faceLeft = true;
    
    if (place_meeting(x + hspeed, y, obj_floor) || place_meeting(x + hspeed, y, obj_jumpthru) || place_meeting(x + hspeed, y, o07_zDoor) || place_meeting(x + hspeed, y, o07__ExitArea))
        hspeed *= -1;
    
    if (!place_meeting(x, y + (8 * image_yscale), obj_floor) && !place_meeting(x, y + (8 * image_yscale), obj_jumpthru))
        hp = 0;
    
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
