if (!active)
    exit;

if (state == 0)
{
    if (t++ == 120)
    {
        if (scrOnScreenEx(0))
        {
            with (o38_Mas)
                scrSfx(soundBlockHotBFlame, 50, false, false);
        }
        
        t = 0;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ == 2)
    {
        t = 0;
        step++;
        var xOff;
        
        if ((step % 2) == 0)
            xOff = 4;
        else
            xOff = 12;
        
        var bul = instance_create(x + xOff, y - 2, o38_Bullet04);
        bul.direction = 90;
        bul.speed = 2.4;
    }
    
    if (step > 30)
    {
        step = 0;
        state = 0;
    }
}
