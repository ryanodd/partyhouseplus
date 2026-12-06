if (instance_number(o17__EnemyShot) < 24)
{
    if (instance_exists(oPlayer))
    {
        switch (fireTimer)
        {
            case 3:
                scrSfx(sfx_shot11, 40);
                
                if (aimOffset != 60)
                    aimOffset = 60;
                else
                    aimOffset = 0;
                
                scrCreateBulletSpread(o17__EnemyShot, x - 16, y + 5, -1, oPlayer.x, oPlayer.y - aimOffset, 1, 12, 1);
            
            case 0:
                scrSfx(sfx_shot11, 40);
                
                if (aimOffset != 60)
                    aimOffset = 60;
                else
                    aimOffset = 0;
                
                scrCreateBulletSpread(o17__EnemyShot, x + 16, y + 5, -1, oPlayer.x, oPlayer.y - aimOffset, 1, 12, 2);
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
}
else
{
    alarm[0] = 10;
}
