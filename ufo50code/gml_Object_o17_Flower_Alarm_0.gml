if (instance_exists(oPlayer))
{
    switch (fireTimer)
    {
        case 9:
            targetX = oPlayer.x;
            targetY = oPlayer.y;
            scrCreateBulletSpread(o17_eShotSpin, x, y, -1, oPlayer.x, oPlayer.y, 1, 12, 1);
            break;
        
        case 6:
            scrCreateBulletSpread(o17_eShotSpin, x, y, -1, oPlayer.x, oPlayer.y, 1, 12, 2);
            break;
        
        case 3:
            scrCreateBulletSpread(o17_eShotSpin, x, y, -1, oPlayer.x, oPlayer.y, 1, 12, 3);
            break;
        
        case 0:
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
