function scr13_FreezeObject(arg0)
{
    if (!verify(o13_Game))
        exit;
    
    if (!frozen && id != o13_Game.dontFreeze)
    {
        frozen = true;
        oldImageSpeed = image_speed;
        image_speed = 0;
        oldSpeed = speed;
        speed = 0;
        
        if (arg0)
        {
            oldFlickering = isFlickering;
            oldFlickerTimer = flickerTimer;
            isFlickering = false;
        }
    }
}
