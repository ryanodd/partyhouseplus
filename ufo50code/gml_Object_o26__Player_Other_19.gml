with (ball)
{
    if (verify(player))
    {
        if (player.faceLeft)
            x = player.x - 8;
        else
            x = player.x + 8;
        
        y = player.y + 7;
        
        if (place_meeting(x, y, obj_floor))
        {
            if (player.faceLeft)
            {
                x = player.x + 6;
                
                if (hspeed < 0)
                    hspeed = -hspeed;
            }
            else
            {
                x = player.x - 6;
                
                if (hspeed > 0)
                    hspeed = -hspeed;
            }
        }
    }
    
    visible = true;
    on_ground = false;
    player = -4;
}

ball = -4;
