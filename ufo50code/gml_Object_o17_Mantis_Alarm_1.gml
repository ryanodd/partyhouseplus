if (instance_exists(oPlayer))
{
    switch (fireTimer)
    {
        case 6:
        case 4:
        case 2:
        case 0:
            if (aimOffset != 60)
                aimOffset = 60;
            else
                aimOffset = 0;
            
            scrCreateBullet(o17__EnemyShot, x - 8, y + 8, 270, -1, -1, 2);
            
            if (aimOffset != 60)
                aimOffset = 60;
            else
                aimOffset = 0;
            
            scrCreateBullet(o17__EnemyShot, x + 8, y + 8, 270, -1, -1, 2);
            break;
    }
    
    if (fireTimer > 0)
    {
        fireTimer -= 1;
        alarm[1] = 2;
    }
    else
    {
        fireTimer = fireTimerMax;
        targetX = -1;
        targetY = -1;
        alarm[1] = 100;
    }
}
