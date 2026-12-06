hp -= 1;

if (hp < 1)
{
    if (suicideBullet)
    {
        shootType = SHOOT_PLAYER;
        event_user(9);
    }
    
    if (gameOverOnDeath)
    {
        with (o08_mg_Mas)
            event_user(1);
        
        instance_destroy();
    }
    else
    {
        if (o08_mg_Mas.scoreType == o08_mg_Mas.SCORE_BY_KILL)
        {
            with (o08_mg_Mas)
                event_user(2);
        }
        
        if (reincarnates)
        {
            x = origX;
            y = origY;
            image_index = origImageIndex;
            animToggle = false;
            animTimer = animTimerMax;
            hp = hpMax;
            
            if (shootTimerMax > 10)
                shootTimerMax -= 10;
            else
                shootTimerMax = 10;
            
            shootTimer = shootTimerMax;
        }
        else
        {
            instance_destroy();
        }
    }
}
else if (moveType == MOVE_BAT)
{
    if (hp == 1)
        image_index -= 2;
}
