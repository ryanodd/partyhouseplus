function scr13_UnfreezeObject(arg0)
{
    if (frozen)
    {
        frozen = false;
        image_speed = oldImageSpeed;
        speed = oldSpeed;
        
        if (arg0)
        {
            isFlickering = oldFlickering;
            flickerTimer = oldFlickerTimer;
        }
    }
}
