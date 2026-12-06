t++;

if (t == 10)
    image_index = 0;

if (t >= 120)
{
    t = 0;
    
    if (scr31_OnScreen(8, x + 8, y + 8))
    {
        image_index = 1;
        var b = instance_create(x + 8, y + 12, o31_eBullet1);
        b.direction = 270;
        b.speed = 1.5;
    }
}
