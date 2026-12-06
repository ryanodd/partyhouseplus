if (destroy)
{
    destroyTimer++;
    
    if (destroyTimer >= 96)
    {
        var weathervane = instance_place(x, y - 1, o21_Weathervane);
        
        if (verify(weathervane))
        {
            with (weathervane)
                instance_destroy();
            
            with (o21_Game)
                windDirection = 0;
        }
        
        instance_destroy();
    }
    
    isFlickering = true;
}
