if (life <= 94)
{
    with (o31_Mas)
        scrSfx(soundZalfadorArmDie, 50, false, false);
    
    life = 100;
    invincible = 2;
    t = 0;
    image_index = IMAGE_CLOSED;
    
    with (fx)
        instance_destroy();
    
    state = 10;
}

if (state == 0)
{
    t--;
    
    if (t <= 0)
    {
        if (scrIRandom(7) != 0)
        {
            t = scrChoose(10, 30, 60);
            image_index = scrChoose(IMAGE_LOOK_225, IMAGE_LOOK_270, IMAGE_LOOK_315);
        }
        else
        {
            t = 0;
            fx = instance_create(x, y, o31_FxCharge);
            image_index = IMAGE_CHARGE;
            state++;
        }
    }
}
else if (state == 1)
{
    t++;
    
    if (instance_exists(fx))
    {
        fx.x = x;
        fx.y = y;
    }
    
    if ((t % 5) == 0)
    {
        image_index++;
        image_index = scrWrapRange(image_index, IMAGE_CHARGE, IMAGE_CHARGE + 1);
    }
    
    if (t >= 40)
    {
        t = 0;
        
        with (fx)
            instance_destroy();
        
        if (instance_number(o31_eBullet2) < 10)
        {
            var dir = 270;
            var p = scr31_pFind(x, y, 0);
            
            if (p != -1)
            {
                dir = point_direction(x, y, p.x, p.y - 8);
                dir = scrQuantize(dir, 15);
                dir = scrWrap(dir, 360);
            }
            
            with (o31_Mas)
                scrSfx(soundZalfadorShoot, 50, false, false);
            
            if (scrIRandom(1) == 0)
            {
                for (var i = 0; i < 2; i++)
                {
                    var b = instance_create(x, y, o31_eBullet2);
                    b.direction = (dir - 10) + (i * 20);
                    b.speed = 1;
                    b.t = -120;
                    b.depth = -10;
                }
            }
            else
            {
                for (var i = 0; i < 3; i++)
                {
                    var b = instance_create(x, y, o31_eBullet2);
                    b.direction = (dir - 30) + (i * 30);
                    b.speed = 1;
                    b.t = -120;
                    b.depth = -10;
                }
            }
        }
        
        state++;
    }
}
else if (state == 2)
{
    if (t++ >= 20)
    {
        t = scrChoose(10, 30, 60);
        image_index = IMAGE_LOOK_270;
        state = 0;
    }
}
else if (state == 10)
{
    if (!dead)
    {
        if (t++ >= 600)
        {
            t = 30;
            invincible = 0;
            image_index = IMAGE_LOOK_270;
            state = 0;
        }
    }
}
