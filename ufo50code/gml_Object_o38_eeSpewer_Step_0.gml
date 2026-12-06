event_inherited();

if (!active)
    exit;

if (tFlash++ >= 3)
    tFlash = 0;

if (state == 0)
{
    t--;
    
    if (t == 30)
    {
        if (instance_number(o38_Bullet13) < 6 && scrOnScreenEx(0))
            image_index = 1;
        else
            t = 60;
    }
    
    if (t <= 0)
    {
        with (o38_Mas)
            scrSfx(soundSpewerShoot, 50, false, false);
        
        t = 0;
        image_index = 2;
        
        if (scrIRandom(1) == 0)
        {
            for (var i = -1; i < 2; i++)
            {
                var b = instance_create(x, y - 8, o38_Bullet13);
                b.speed = 2;
                b.direction = 90 + (i * 25);
            }
        }
        else
        {
            for (var i = -3; i < 4; i += 2)
            {
                var b = instance_create(x, y - 8, o38_Bullet13);
                b.speed = 2;
                b.direction = 90 + (i * 15);
            }
        }
        
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ >= 45)
    {
        t = scrChoose(150, 210, 270);
        image_index = 0;
        state = 0;
    }
}
