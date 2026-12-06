event_inherited();

if (rageCounter >= RAGE_WARNING && rageCounter < RAGE_ONSET && !moveTimer)
{
    stopMovement = true;
}
else if (rageCounter >= RAGE_ONSET && rageCounter <= RAGE_EXPIRE)
{
    stopMovement = true;
    
    if ((rageCounter % 12) == 0)
    {
        with (o49_Game)
            scrSfx(soundPaintGun, 5);
        
        for (var i = 0; i <= 270; i += 90)
        {
            var shot = instance_create(x, y, o49_Projectile);
            
            with (shot)
            {
                direction = i;
                speed = 5;
                image_index = other.myColor;
            }
        }
    }
}
else if (rageCounter >= RAGE_EXPIRE)
{
    instance_destroy();
}
