function scr02_MoveExecute(arg0)
{
    with (o02__UnitRed)
    {
        if (moving)
            x += (other.moveSpeed * moveDirection);
    }
    
    with (o02__UnitBlue)
    {
        if (moving)
            x -= (other.moveSpeed * moveDirection);
    }
    
    stateCounter += moveSpeed;
    
    if (stateCounter == 16)
    {
        with (o02__UnitRed)
        {
            var enemy = scr02_GetUnit(x + 48, y + 16, o02__UnitBlue);
            
            if (verify(enemy) && moving)
            {
                if (moveDirection == enemy.moveDirection && enemy.moving)
                {
                    if (!arg0)
                    {
                        var oldDamage = damage;
                        
                        if (promoted)
                            damage *= 2;
                        
                        scr02_DoDamage(enemy, true);
                        damage = oldDamage;
                        
                        with (enemy)
                        {
                            oldDamage = damage;
                            
                            if (promoted)
                                damage *= 2;
                            
                            scr02_DoDamage(other.id, true);
                            damage = oldDamage;
                        }
                    }
                    
                    if (backup >= enemy.backup)
                    {
                        enemy.moveDirection = BACKWARD;
                        i = enemy.x + 48;
                        
                        while (i <= RIGHT_EDGE)
                        {
                            var pushedUnit = scr02_GetUnit(i, y + 16, o02__UnitBlue);
                            
                            if (verify(pushedUnit))
                                pushedUnit.moveDirection = BACKWARD;
                            else
                                break;
                            
                            i += 32;
                        }
                    }
                    
                    if (backup <= enemy.backup)
                    {
                        moveDirection = BACKWARD;
                        i = x - 16;
                        
                        while (i >= LEFT_EDGE)
                        {
                            var pushedUnit = scr02_GetUnit(i, y + 16, o02__UnitRed);
                            
                            if (verify(pushedUnit))
                                pushedUnit.moveDirection = BACKWARD;
                            else
                                break;
                            
                            i -= 32;
                        }
                    }
                }
            }
        }
    }
}
