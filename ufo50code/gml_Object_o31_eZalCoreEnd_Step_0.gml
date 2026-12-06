depth = -((y + 28) - camera_get_view_y(view_get_camera(0)));

if (state == 0)
{
    t = ++t % 180;
    
    if (t == 0)
    {
        instance_create(0, 0, o31_BackgroundDimmer);
        dangerous = true;
        invincible = 0;
        state = 1;
    }
}
else if (state == 1)
{
    t = ++t % 8;
    
    if (t == 0)
    {
        t = 0;
        var bdir = scrIRandomRange(0, 23) * 15;
        var xb = x + round(lengthdir_x(16, bdir));
        var yb = y + round(lengthdir_y(16, bdir));
        var bul = instance_create(xb, yb, o31_eBullet2);
        bul.direction = bdir;
        bul.speed = scrChoose(1, 2, 2);
    }
}
