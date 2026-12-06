if (state == 0)
{
    t++;
    
    if (t == 2)
    {
        image_index = 0;
    }
    else if (t == 60)
    {
        t = 0;
        image_index = 1;
    }
    
    var trig = false;
    
    if (instance_exists(oPlayer))
    {
        var ddir = scrWrap(dir + 90, 360);
        
        if (oPlayer.dir == ddir)
        {
            if ((dir % 180) == 0)
            {
                if (oPlayer.y == y && abs(x - oPlayer.x) <= 48)
                    trig = true;
            }
            else if (oPlayer.x == x && abs(y - oPlayer.y) <= 48)
            {
                trig = true;
            }
        }
    }
    
    if (trig)
    {
        with (o16_Mas)
            scrSfx(soundMineTrigger, 30);
        
        image_index = 0;
        image_speed = 0.5;
        t = 0;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ >= 30)
    {
        scrSfx(myDeathSound, 40);
        instance_destroy();
    }
}
