event_inherited();

if (state == 0)
{
    if (y > stopY)
    {
        if (x < 192)
        {
            direction = 0;
            
            if (o17__Game.WAVE2_DARK)
                sprite_index = s17_SquitoDark;
            else
                sprite_index = s17_Squito;
            
            blinkSprite = s17_SquitoDamage;
            image_xscale = 1;
        }
        else
        {
            direction = 180;
            
            if (o17__Game.WAVE2_DARK)
                sprite_index = s17_SquitoDark;
            else
                sprite_index = s17_Squito;
            
            blinkSprite = s17_SquitoDamage;
            image_xscale = -1;
        }
        
        stopY += 32;
        state = 1;
    }
}
else if (state == 1)
{
    if (x < 32)
    {
        x = 32;
        direction = 270;
        
        if (o17__Game.WAVE2_DARK)
            sprite_index = s17_SquitoVDark;
        else
            sprite_index = s17_SquitoV;
        
        blinkSprite = s17_SquitoVDamage;
        image_xscale = 1;
        speed = currSpeed;
        
        if (stopY < 96)
            state = 0;
    }
    else if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 32))
    {
        x = (camera_get_view_x(view_get_camera(0)) + 384) - 32;
        direction = 270;
        
        if (o17__Game.WAVE2_DARK)
            sprite_index = s17_SquitoVDark;
        else
            sprite_index = s17_SquitoV;
        
        blinkSprite = s17_SquitoVDamage;
        image_xscale = 1;
        speed = currSpeed;
        
        if (stopY < 96)
            state = 0;
    }
}
