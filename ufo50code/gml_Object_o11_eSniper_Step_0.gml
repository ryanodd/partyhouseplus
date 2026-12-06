if (passiveStomp)
{
    passiveStomp = false;
    
    if (state >= 2)
    {
        image_index = 3;
        t = 0;
        step = 0;
        state = 50;
    }
}

if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        var pCount = instance_number(oPlayer);
        
        for (var i = 0; i < pCount; i++)
        {
            var p = instance_find(oPlayer, i);
            
            if (abs(p.x - x) <= 112 && abs(p.y - (y + 8)) <= 32)
            {
                if (p.state == 0)
                {
                    image_index = 1;
                    state++;
                    break;
                }
            }
        }
    }
}
else if (state == 1)
{
    if (t++ >= 4)
    {
        t = 100;
        image_index = 2;
        dangerous = true;
        state++;
    }
}
else if (state == 2)
{
    if (t++ >= 120)
    {
        t = 0;
        state++;
        
        if (instance_exists(oPlayer))
        {
            var pCheck = 0;
            var pCount = instance_number(oPlayer);
            
            for (var i = 0; i < pCount; i++)
            {
                var p = instance_find(oPlayer, i);
                
                if (abs(p.x - x) > 112)
                    pCheck++;
            }
            
            if (pCheck == pCount)
            {
                dangerous = false;
                image_index = 1;
                state = 10;
            }
        }
        
        if (state == 3)
            scrSfx(sfx_charge03, 40, false, false);
    }
}
else if (state == 3)
{
    if (t++ >= 30)
    {
        scrSfx(sfx_laser01, 42, false, false);
        t = 0;
        var b = instance_create(x + (8 * face), y + 6, o11_Bullet01);
        b.t = 229;
        b.sprite_index = s11_Bullet04;
        b.direction = 90 - (90 * face);
        b.speed = 2;
        b.image_speed = 1/3;
        state = 2;
    }
}
else if (state == 10)
{
    if (t++ >= 4)
    {
        t = 0;
        image_index = 0;
        state = 0;
    }
}
else if (state == 50)
{
    if (t++ >= 4)
    {
        t = 0;
        
        if (image_index == 3)
            image_index = 4;
        else
            image_index = 3;
        
        if (step++ >= 6)
        {
            step = 0;
            image_index = 2;
            state = 2;
        }
    }
}
