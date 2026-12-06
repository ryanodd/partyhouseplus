function scr29_EnemyHit(arg0, arg1)
{
    if (arg1)
    {
        with (o29_Game)
            scrSfx(soundDamage, 50);
    }
    
    hp -= arg0;
    hurtTimer = 32;
    
    if (hp <= 0)
    {
        if (object_index != o29_EnemyRammer)
        {
            scr29_Explode(s29_EnemyPart);
        }
        else
        {
            scr29_Shrapnel(s29_EnemyPart, x + 8, y, 3, -2, 1, -4);
            scr29_Shrapnel(s29_EnemyPart, x - 8, y, 3, -2, 1, -4);
        }
        
        if (arg1 && global.cheatID != 2)
        {
            if (object_index == o29_EnemyFlyer || object_index == o29_EnemyRoller)
            {
                with (origin)
                    bonusCount--;
            }
            
            scrFFrame(12);
            instance_create(x, y, o29_PointScore);
        }
        
        instance_destroy();
        return true;
    }
    else
    {
        return false;
    }
}
