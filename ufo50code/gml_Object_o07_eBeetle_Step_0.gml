if (scr07_CheckEnemyFreeze(true, true, false))
    exit;

event_inherited();

if (place_meeting(x, y + hspd, o07_zDoor))
    event_user(0);

if (on_ground)
{
    if (hspd == 0)
    {
        if (faceLeft)
            hspd = approach(hspd, -2, 2);
        else
            hspd = approach(hspd, 2, 2);
    }
    
    if (instance_exists(o07_Player))
    {
        if (moveCount-- <= 0 && distance_to_point(o07_Player.x, o07_Player.y) > 32)
        {
            if (hspd > 0)
            {
                if (o07_Player.x < x)
                    hspd *= -1;
            }
            else if (o07_Player.x > x)
            {
                hspd *= -1;
            }
            
            moveCount = 120;
        }
    }
}
else
{
    vspd = approach(vspd, S_MAX_V * image_yscale, S_GRAVITY * 2);
}

faceLeft = hspd < 0;
