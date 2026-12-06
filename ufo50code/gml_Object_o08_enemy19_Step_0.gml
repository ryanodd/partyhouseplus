if (state == 0)
{
    if (y > yStop)
    {
        ysp *= 0.955;
        y += ysp;
    }
    else
    {
        y = yStop;
        ysp = 0;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ == 30)
    {
        t = 0;
        
        if (instance_exists(oPlayer))
        {
            chun = instance_create(x, y, o08_enemy15chunk);
            chun.direction = 45 * scrIRandomRange(0, 7);
            chun.z = z - 1;
            
            with (chun)
            {
                scr08_perspective();
                scr08_spriteSel();
            }
            
            step++;
            
            if (step == 4)
            {
                step = 0;
                state++;
            }
        }
    }
}
else if (state == 2)
{
    if (t++ == 45)
    {
        t = 0;
        state++;
    }
}
else if (state == 3)
{
    ysp -= 0.04;
    y += ysp;
    
    if (y < -256)
    {
        instance_destroy();
        exit;
    }
}

img += 0.1;
img = scrWrap(img, 2);
event_inherited();
image_index = img;
