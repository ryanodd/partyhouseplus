if (state == 0)
{
    if (speed < 0.5)
        speed += 0.005;
    
    var p = scr31_pFind(x, y, 0);
    
    if (p != -1)
    {
        if (point_distance(x, y, p.x, p.y - 8) < 40)
        {
            with (o31_Mas)
                scrSfx(soundBomboWarn, 40, false, false);
            
            image_speed = 1/3;
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (abs(speed) > 0.1)
    {
        speed *= 0.98;
        
        if (speed < 0.1)
            speed = 0;
    }
    
    if (t++ >= 45)
    {
        with (o31_Mas)
            scrSfx(soundBomboExplode, 50, false, false);
        
        for (var i = 0; i < 6; i++)
        {
            var bdir = 60 * i;
            var xb = x + lengthdir_x(8, bdir);
            var yb = y + lengthdir_y(8, bdir);
            var bul = instance_create(xb, yb, o31_eBullet4);
            bul.direction = bdir;
            bul.speed = 0.15;
        }
        
        event_user(EVENT_DEATH);
        instance_destroy();
        exit;
    }
}

if (!scr31_OnScreen())
    instance_destroy();
