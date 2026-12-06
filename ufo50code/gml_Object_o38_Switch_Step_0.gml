if (state == 0)
{
    if (flick)
    {
        flick = false;
        image_index = 0;
    }
    
    var _bullet = instance_place(x, y, o38_PBeam2);
    
    if (verify(_bullet))
    {
        with (o38_Mas)
            scrSfx(soundSwitchHit, 60);
        
        with (_bullet)
            instance_destroy();
        
        life--;
        flick = true;
        image_index = 1;
        
        if (life <= 0)
        {
            with (o38_Mas)
            {
                screenshake = 20;
                scrSfx(soundSwitchActivate, 85);
            }
            
            flick = false;
            
            if (global.g38_level == 10)
            {
                global.g38_lights = true;
                
                with (o38_Veil)
                    instance_destroy();
            }
            else if (global.g38_level == 12)
            {
                global.g38_magnets = false;
                
                with (o38_Mag)
                    on = false;
            }
            
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 45)
    {
        image_index = 2;
        state++;
    }
}
