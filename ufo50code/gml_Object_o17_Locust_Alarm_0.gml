if (instance_exists(oPlayer))
{
    switch (fireTimer)
    {
        case 9:
        case 6:
        case 3:
        case 0:
            scrCreateBullet(o17__EnemyShot, x - 16, y + 6, 270, -1, -1, 2);
            scrCreateBullet(o17__EnemyShot, x + 16, y + 6, 270, -1, -1, 2);
            break;
    }
    
    if (fireTimer > 0)
    {
        fireTimer -= 1;
        alarm[0] = 3;
    }
    else
    {
        fireTimer = fireTimerMax;
        targetX = -1;
        targetY = -1;
        alarm[0] = 100;
    }
}
