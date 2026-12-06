if (instance_exists(oPlayer))
{
    switch (fireTimer)
    {
        case 9:
            targetX = oPlayer.x;
            targetY = oPlayer.y;
            
            if (instance_number(o17__EnemyShot) < 24)
            {
                with (scrCreateBullet(o17_eShotSpin, x, y + 8, -1, targetX, targetY, 1))
                    hasLife = true;
            }
            
            break;
        
        case 6:
            if (instance_number(o17__EnemyShot) < 24)
            {
                with (scrCreateBullet(o17_eShotSpin, x, y + 8, -1, targetX, targetY, 2))
                    hasLife = true;
            }
            
            break;
        
        case 3:
            if (instance_number(o17__EnemyShot) < 24)
            {
                with (scrCreateBullet(o17_eShotSpin, x, y + 8, -1, targetX, targetY, 3))
                    hasLife = true;
            }
            
            break;
    }
    
    if (fireTimer > 0)
    {
        fireTimer -= 1;
        alarm[0] = 2;
    }
    else
    {
        fireTimer = fireTimerMax;
        targetX = -1;
        targetY = -1;
        alarm[0] = 100;
    }
}
