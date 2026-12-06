if (state == 0)
{
    if (t++ == 60)
    {
        t = 0;
        
        if (scrIRandomRange(0, 1) == 0)
        {
            if (pos == 1)
            {
                if (scrIRandomRange(0, 1) == 0)
                    dir = -1;
                else
                    dir = 1;
            }
            else if (pos == 0)
            {
                dir = 1;
            }
            else
            {
                dir = -1;
            }
            
            pos += dir;
            x += (8 * dir);
            image_index = 1;
            state = 10;
        }
        else
        {
            image_index = 2;
            state = 20;
        }
    }
}
else if (state == 10)
{
    if (t++ == 10)
    {
        t = 0;
        x += (8 * dir);
        image_index = 0;
        state = 0;
    }
}
else if (state == 20)
{
    if (t++ == 5)
    {
        t = 0;
        image_index = 0;
        state++;
    }
}
else if (state == 21)
{
    if (t++ == 30)
    {
        t = 0;
        image_index = 2;
        
        with (o03_Mas)
            scrSfx(soundBunShot, 45);
        
        if (aType == 0)
        {
            firee[0] = instance_create(x - 16, y, o03_eBullet5);
            firee[1] = instance_create(x, y + 16, o03_eBullet5);
            firee[2] = instance_create(x + 16, y, o03_eBullet5);
            
            for (i = 0; i < 3; i++)
                firee[i].dad = id;
        }
        else
        {
            bNum = 0;
            var tTest = x;
            
            while (!place_meeting(tTest - 16, y, oBlockPar))
                tTest -= 16;
            
            while (!place_meeting(tTest, y, oBlockPar))
            {
                if (tTest != x)
                {
                    firee[bNum] = instance_create(tTest, y, o03_eBullet5);
                    bNum++;
                }
                
                tTest += 16;
            }
            
            tTest = y + 16;
            
            while (!place_meeting(x, tTest, oBlockPar))
            {
                firee[bNum] = instance_create(x, tTest, o03_eBullet5);
                bNum++;
                tTest += 16;
            }
            
            for (i = 0; i < bNum; i++)
            {
                firee[i].dad = id;
                firee[i].sprite_index = s03_eBullet5b;
            }
        }
        
        state++;
    }
}
else if (state == 22)
{
    if (t++ == 60)
    {
        t = 0;
        image_index = 0;
        
        for (i = 0; i < bNum; i++)
        {
            with (firee[i])
                instance_destroy();
        }
        
        state = 0;
    }
}
