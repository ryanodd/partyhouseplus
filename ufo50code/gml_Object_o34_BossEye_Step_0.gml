if (state == 0)
{
    if (t++ == 600)
    {
        t = 0;
        state++;
    }
}
else if (state == 1)
{
    if (y > 96)
    {
        y -= 2;
    }
    else
    {
        y = 96;
        state = 10;
    }
}
else if (state == 10)
{
    if (phase == 0)
    {
        if (life < lifeHalf)
        {
            image_index++;
            tShotTot -= 60;
            phase++;
        }
    }
    
    if (tTendril-- == 0)
    {
        if (tendril == 0)
            tendril = 1;
        else
            tendril = 0;
        
        tTendril = scrIRandomRange(20, 240);
    }
    
    if (tShot++ == tShotTot)
    {
        if (shotCount < loopP)
        {
            shotCount++;
            tShot = tShotTot - 15;
        }
        else
        {
            shotCount = 0;
            tShot = 0;
        }
        
        tTendril += 2;
        var bullet = instance_create(x - 24, y + 40 + (32 * tendril), o34_eBullet2);
        bullet.direction = 135 + (scrIRandomRange(-1, 4) * 15);
        bullet.speed = 0.5;
        bullet.sprite_index = s34_eBullet7;
    }
    
    if (tFish++ == tFishTot)
    {
        tFish = 0;
        
        if (scrIRandomRange(0, fishRand) == 0)
        {
            fishRand = 3;
            instance_create(x + 32, y + 80, o34_eFishEgg);
        }
        else
        {
            fishRand--;
        }
    }
}
