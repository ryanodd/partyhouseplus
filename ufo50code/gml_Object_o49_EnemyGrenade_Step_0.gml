event_inherited();

if (rageCounter >= RAGE_WARNING && rageCounter < RAGE_ONSET && !moveTimer)
    stopMovement = true;

if (rageCounter >= RAGE_ONSET)
{
    with (o49_Game)
        scrSfx(soundPaintGrenade, 70);
    
    scrFX(sFX_Pow, 0.3, x, y);
    
    for (var i = 0; i < 360; i += 15)
    {
        shot = instance_create(x, y, o49_ProjectileGrenade);
        
        with (shot)
        {
            direction = i;
            speed = 5;
            image_index = other.myColor;
        }
    }
    
    instance_destroy();
}
