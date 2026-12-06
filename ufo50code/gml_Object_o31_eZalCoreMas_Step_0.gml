if (state == 1)
{
    t = ++t % 90;
    
    if (t == 0)
    {
        for (var i = 0; i < 8; i++)
        {
            core[i] = instance_create(64 + (32 * i), 48, o31_eZalCore);
            core[i].dir = 0;
        }
        
        for (var i = 0; i < 4; i++)
        {
            core[8 + i] = instance_create(304, 64 + (32 * i), o31_eZalCore);
            core[8 + i].dir = 270;
        }
        
        for (var i = 0; i < 8; i++)
        {
            core[12 + i] = instance_create(288 - (32 * i), 176, o31_eZalCore);
            core[12 + i].dir = 180;
        }
        
        for (var i = 0; i < 3; i++)
        {
            core[20 + i] = instance_create(64, 144 - (32 * i), o31_eZalCore);
            core[20 + i].dir = 90;
        }
        
        state = 10;
    }
}
else if (state == 10)
{
    t += min(spd, 2.5);
    
    if (!shot)
    {
        if (t >= 90)
        {
            shot = true;
            
            with (o31_eZalCore)
            {
                if (type == 2)
                {
                    with (o31_Mas)
                        scrSfx(soundZalcoreShoot, 50, false, false);
                    
                    var bul = instance_create(x + 8, y + 8, o31_eBullet6);
                    bul.direction = dir - 90;
                }
            }
        }
    }
    
    if (t >= 180)
    {
        if (!bgmTrig)
        {
            scrBGM(bgm31_bossSpecial);
            bgmTrig = true;
        }
        
        t = 0;
        var coreCount = instance_number(o31_eZalCore);
        
        with (o31_eZalCore)
        {
            type = 0;
            state = 10;
            invincible = 2;
            dangerous = true;
            spd = other.spd;
            image_index = 0;
        }
        
        var n = 0;
        
        while (n < 6)
        {
            var rcore = instance_find(o31_eZalCore, scrIRandom(coreCount - 1));
            
            with (rcore)
            {
                if (type == 0)
                {
                    type = 1;
                    invincible = 0;
                    image_index = 1;
                    n++;
                }
            }
        }
        
        n = 0;
        
        while (n < 4)
        {
            var rcore = instance_find(o31_eZalCore, scrIRandom(coreCount - 1));
            
            with (rcore)
            {
                if (type == 0)
                {
                    type = 2;
                    tImg = 0;
                    image_index = 2;
                    n++;
                }
            }
        }
        
        state = 11;
    }
}
else if (state == 11)
{
    t += spd;
    
    if (t >= 120)
    {
        t = 0;
        
        with (o31_eZalCore)
            stopTrig = true;
        
        shot = false;
        state++;
    }
}
