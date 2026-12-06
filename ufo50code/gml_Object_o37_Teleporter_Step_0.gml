if (!active)
{
    if (o37_Game.teleporter[n] == 1)
    {
        var numTeleporters = 0;
        
        for (i = 0; i < 4; i++)
        {
            if (o37_Game.teleporter[i] == 1)
                numTeleporters += 1;
        }
        
        if (o37_Game.teleporter[n] == 1 && numTeleporters > 1)
        {
            active = true;
            sprite_index = s37_TeleporterOn;
            image_speed = 0.2;
        }
        
        if (numTeleporters > 1)
        {
            if (place_meeting(x, y, oPlayer))
            {
                paused = true;
            }
            else
            {
                active = true;
                sprite_index = s37_TeleporterOn;
            }
        }
    }
}
else if (paused)
{
    sprite_index = s37_Teleporter;
    
    if (instance_exists(oPlayer))
    {
        if (point_distance(x + 16, y + 16, oPlayer.x, oPlayer.y) > 32)
        {
            paused = false;
            sprite_index = s37_TeleporterOn;
        }
    }
}
