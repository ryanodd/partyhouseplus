depth = -((y + 24) - camera_get_view_y(view_get_camera(0)));

if (state == 0)
{
    if (auto)
    {
        if (t++ == 210)
        {
            t = 0;
            state++;
        }
    }
}
else if (state == 1)
{
    t++;
    image_index = floor(t / 5) % 2;
    
    if (t >= 60)
    {
        t = 0;
        image_index = 2;
        invincible = 0;
        dangerous = true;
        state++;
    }
}

if (state == 2)
{
    var b = collision_rectangle(x + 4, y + 4, x + 12, y + 28, o31_pBullet, 0, 0);
    
    if (b)
    {
        scr31_eDamage(1);
        
        with (b)
        {
            var fx = scrFX(s31_Flare, 1, x, y);
            fx.depth = -1;
            fx = scrFX(sSpark, 1/3, x + scrChoose(-6, -4, -2, 2, 4, 6), y + scrChoose(-6, -4, -2, 2, 4, 6));
            fx.depth = -2;
            instance_destroy();
        }
    }
    
    if (life <= 100)
    {
        life = 103;
        image_index = 0;
        invincible = 2;
        dangerous = false;
        state = 0;
    }
}
