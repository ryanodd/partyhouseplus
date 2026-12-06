if (verify(o41_Game) && o41_Game.state == o41_Game.STATE_INVENTORY)
    exit;

if (verify(o41_Game) && o41_Game.blackScreen)
    exit;

animationTimer++;

if (animationTimer >= 300)
{
    if (t-- <= 0)
    {
        t = 5;
        image_index++;
        
        if (image_index == (image_number - 1))
        {
            with (o41_Game)
                scrSfx(soundWaterDrip, 10, false, false);
        }
        
        if (image_index >= image_number)
        {
            image_index = 0;
            animationTimer = 0;
        }
    }
}
