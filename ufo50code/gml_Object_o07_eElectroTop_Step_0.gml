if (instance_exists(oTextBox) || (verify(o07__Game) && o07__Game.state != 0) || (verify(o07_Player) && o07_Player.sprite_index == s07_pRespawn))
{
    x -= hspeed;
    y -= vspeed;
    image_index -= image_speed;
    exit;
}

event_inherited();

if (moveCount > 0)
    moveCount -= 1;

if (state == 0)
{
    if (moveCount == 0)
    {
        state = 1;
        moveCount = 200;
        image_speed = 0.5;
    }
    else
    {
        faceLeft = hspeed < 0;
        
        if (place_meeting(x + hspeed, y, obj_floor) || place_meeting(x + hspeed, y, obj_jumpthru) || place_meeting(x + hspeed, y, o07_zDoor) || place_meeting(x + hspeed, y, o07__ExitArea))
            hspeed *= -1;
        
        if (faceLeft)
        {
            if (!place_meeting((x - 16) + hspeed, y - 8, obj_floor) && !place_meeting((x - 16) + hspeed, y - 8, obj_jumpthru))
            {
                faceLeft = !faceLeft;
                hspeed *= -1;
            }
        }
        else if (!place_meeting(x + 16 + hspeed, y - 8, obj_floor) && !place_meeting(x + 16 + hspeed, y - 8, obj_jumpthru))
        {
            faceLeft = !faceLeft;
            hspeed *= -1;
        }
    }
}

if (state == 1)
{
    var n = 140;
    
    if (moveCount == 0)
    {
        state = 0;
        moveCount = moveCountMax;
        image_speed = 0.1;
        
        if (faceLeft)
            hspeed = maxSpeed * -1;
        else
            hspeed = maxSpeed;
    }
    else if (moveCount == n)
    {
        if (scrOnScreenEx(48))
        {
            with (o07__Game)
                scrSfx(soundEnemyZap, 50, false, false);
        }
        
        for (var i = 1; i < 4; i += 1)
        {
            with (instance_create(x - 8 - (i * 32), y - 8, o07_eElec))
                alarm[0] = n;
            
            with (instance_create((x - 24) + (i * 32), y - 8, o07_eElec))
                alarm[0] = n;
            
            with (instance_create(x - 8, (y - 24) + (i * 32 * image_yscale), o07_eElec))
            {
                alarm[0] = n;
                sprite_index = s07_eElecVert;
                
                if (other.image_yscale == -1)
                    y += 32;
            }
        }
    }
    else
    {
        hspeed = 0;
    }
}
