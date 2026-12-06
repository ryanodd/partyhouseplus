if (!verify(o21_Game))
    exit;

if (spinning)
{
    image_speed = spinSpeed;
    spinSpeed -= 0.01;
    
    if (spinSpeed <= 0.1 && image_index < 1)
    {
        spinning = false;
        image_speed = 0;
        image_index = 0;
        
        with (o21_Game)
        {
            if (windDirection == 0)
                windDirection = scrChoose(-1, 1);
            else
                windDirection = 0;
            
            if (numPlayers == 1)
            {
                if (windIndex < array_length(windChanges))
                {
                    if ((windChanges[windIndex][0] - percent) < 15)
                        windIndex++;
                }
            }
        }
        
        sprite_index = s21_WeathervaneInactive;
    }
}
else if (!spinning)
{
    if ((o21_Game.windDirection == 1 && image_index != 2) || (o21_Game.windDirection == -1 && image_index != 0))
    {
        timer++;
        
        if ((timer % 8) == 0)
            image_index++;
        
        if (image_index >= 4)
            image_index = 0;
    }
}

if (o21_Game.numPlayers == 2 && !instance_place(x, y, o21_Waldorf) && !spinning && !active)
{
    sprite_index = s21_Weathervane;
    image_speed = 0;
    active = true;
    image_index = 0;
    spinning = false;
    spinSpeed = 0.8;
    timer = 0;
}
