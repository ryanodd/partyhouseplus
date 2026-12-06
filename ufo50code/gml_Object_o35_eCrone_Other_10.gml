var _hitObj = script_execute(attackKind[attackCurr], attackWindup[attackCurr], attackRecovery[attackCurr], attackObject[attackCurr]);

if (attackKind[attackCurr] == scr35_EnemyAttackProjectile && _hitObj != -4)
{
    if (scrChoose(true, false || !instance_exists(target)))
    {
        with (_hitObj)
        {
            moveType = 1;
            y -= 32;
            yAcc = 0;
            xAcc = 0;
            sprite_index = s35_AbyssLordFireball;
            var _k = 20;
            
            repeat (4)
            {
                with (instance_copy(false))
                {
                    alarm[0] += _k;
                    alarm[1] += _k;
                }
                
                _k += 20;
            }
        }
    }
    else if (instance_exists(target))
    {
        with (_hitObj)
        {
            with (o35_Game)
                scrSfx(soundSpell[UnknownEnum.Value_13], 70);
            
            visible = false;
            moveType = 0;
            x = mean(x, other.target.x);
            y = other.target.y + 32;
            doDestroy = false;
            alarm[0] = 5;
            alarm[1] = 40;
            xVel = 0;
            xAcc = 0;
            xForce = 0;
            yVel = 0;
            yAcc = 0;
            yForce = 0;
            sprite_index = s35_Lightning;
            
            with (instance_copy(false))
            {
                alarm[0] += 10;
                alarm[1] += 10;
                x -= 96;
                
                if (x < 112)
                    x += 160;
            }
            
            with (instance_copy(false))
            {
                alarm[0] += 20;
                alarm[1] += 20;
                x += 96;
                
                if (x > 272)
                    x -= 160;
            }
        }
    }
}

enum UnknownEnum
{
    Value_13 = 13
}
