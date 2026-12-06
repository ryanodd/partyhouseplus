function scr02_SpearmenStab(arg0)
{
    with (o02__UnitRed)
    {
        if (hasSpear)
        {
            if (!arg0 || promoted)
            {
                var farEnemy = scr02_GetUnit(x + 32 + 32 + 16, y + 16, o02__UnitBlue);
                var friendBlocking = scr02_GetUnit(x + 32 + 16, y + 16, o02__UnitRed);
                friendBlocking = -4;
                
                if (verify(farEnemy) && !verify(friendBlocking))
                {
                    stabbing = true;
                    extraEnemy = farEnemy;
                    moving = false;
                }
            }
        }
    }
    
    with (o02__UnitBlue)
    {
        if (hasSpear)
        {
            if (!arg0 || promoted)
            {
                var farEnemy = scr02_GetUnit((x - 32 - 32) + 16, y + 16, o02__UnitRed);
                var friendBlocking = scr02_GetUnit((x - 32) + 16, y + 16, o02__UnitBlue);
                friendBlocking = -4;
                
                if (verify(farEnemy) && !verify(friendBlocking))
                {
                    stabbing = true;
                    extraEnemy = farEnemy;
                    moving = false;
                }
            }
        }
    }
}
