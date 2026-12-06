event_inherited();

if (state == 10)
{
    if ((t % 5) == 0)
    {
        if (image_index == 1)
            image_index = 2;
        else
            image_index = 1;
    }
    
    if (t++ >= 40)
    {
        if (verify(o46_Mas))
            scrSfx(o46_Mas.soundDinolordShotA, 44);
        
        t = 0;
        var bul = instance_create(x, y, o46_eBullet4);
        bul.direction = dir - 90;
        bul.speed = 2;
        step++;
        
        if (step >= 2)
        {
            step = 0;
            image_index = 1;
            state = 0;
        }
    }
}
