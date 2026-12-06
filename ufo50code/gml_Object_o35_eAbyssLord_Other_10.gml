inForeground = true;
var _attFinish = false;

if (animState == 2)
{
    if (animCount == 1)
    {
        attackStyle = (attackStyle + 1) % 3;
        _attFinish = true;
    }
}

if (fightMode == 3)
{
    if (attackCurr == 0)
    {
        spriteAttack[0] = ((generalTimer % 4) < 2) ? s35_eAbyssLordSapphireBite : s35_eAbyssLordEmeraldBite;
        sprite_index = spriteAttack[attackCurr];
    }
}

switch (attackCurr)
{
    case 0:
        script_execute(attackKind[attackCurr], attackWindup[attackCurr], attackRecovery[attackCurr], attackObject[attackCurr]);
        
        if (_attFinish)
        {
            moveKind = 8;
            isFlying = false;
        }
        
        break;
    
    case 1:
        var _hitObj = script_execute(attackKind[attackCurr], attackWindup[attackCurr], attackRecovery[attackCurr], attackObject[attackCurr]);
        
        if (_hitObj != -4)
        {
            switch (attackStyle)
            {
                case 0:
                case 2:
                    with (_hitObj)
                    {
                        scrSfx(sfx_swell00, 70);
                        moveType = 0;
                        x = 192 + (scrIRandom(96) * scrChoose(-1, 1));
                        y = 108;
                        doDestroy = false;
                        alarm[0] = 30;
                        alarm[1] = 300;
                        xVel = 0;
                        xAcc = 0;
                        xForce = -sign(x - 192) * 0.2;
                        yVel = 0;
                        yAcc = 0;
                        yForce = 0;
                        visible = false;
                        sprite_index = s35_AbyssLordFireColumnWider;
                        
                        with (instance_create(x, y, oFX_TimedSprite))
                        {
                            attackPow = 10;
                            flicker = true;
                            sprite_index = s35_AbyssLordFireColumn;
                            alarm[0] = 30;
                        }
                    }
                    
                    break;
                
                case 1:
                    instance_destroy(_hitObj);
                    var _shots = clamp(o35_Game.stam div 5, 2, 5);
                    
                    for (var i = 0; i < _shots; i++)
                    {
                        with (instance_create(x + lengthdir_x(32, (i * 180) / (_shots - 1)), (y - (80 * (spriteIdle == s35_eAbyssLordRuby))) + lengthdir_y(32, (i * 180) / (_shots - 1)), o35_eProjectile))
                        {
                            moveType = 1;
                            doDestroy = true;
                            alarm[0] = 45 + (i * 15);
                            alarm[1] = 300;
                            xVel = 0;
                            xAcc = 1;
                            xForce = 3;
                            yVel = 0;
                            yAcc = 1;
                            yForce = 4;
                            hspeed = lengthdir_x(3, (i * 180) / (_shots - 1));
                            vspeed = lengthdir_y(3, (i * 180) / (_shots - 1));
                            friction = 0.1;
                            sprite_index = s35_AbyssLordFireball;
                            attackPow = 10;
                        }
                    }
                    
                    break;
            }
        }
        
        break;
    
    case 2:
        script_execute(attackKind[attackCurr], attackWindup[attackCurr], attackRecovery[attackCurr], attackObject[attackCurr]);
        break;
    
    case 3:
        if (instance_exists(o35_eAbyssLordHand))
        {
            state = UnknownEnum.Value_0;
            biteCount = 0;
            attackCount = attackCountMax;
            attackCurr = scrChoose(1, 3, 4);
            break;
        }
        
        with (instance_create(x, y, o35_eProjectile))
        {
            moveType = 0;
            x = clamp(other.target.x + ((scrIRandomRange(40, 80) / (other.biteCount + 1)) * scrChoose(-1, 1)), 108, 276);
            y = other.target.y;
            doDestroy = false;
            alarm[0] = 30;
            alarm[1] = 60;
            xVel = 0;
            xAcc = 0;
            xForce = 0;
            yVel = 0;
            yAcc = 0;
            yForce = 0;
            visible = false;
            sprite_index = s35_eAbyssLordMouth;
            image_speed = 0.06;
            animLoop = false;
            
            with (instance_create(x, y, oFX_TimedSprite))
            {
                flicker = true;
                sprite_index = s35_eAbyssLordMouth;
                alarm[0] = 30;
            }
        }
        
        state = UnknownEnum.Value_0;
        attackCount = attackCountMax;
        attackCurr = 4;
        
        if (scrIRandom(biteCount) <= 1)
        {
            attackCount = 50;
            attackCurr = 3;
            biteCount++;
        }
        else
        {
            biteCount = 0;
        }
        
        break;
    
    case 4:
        script_execute(attackKind[attackCurr], attackWindup[attackCurr], attackRecovery[attackCurr], attackObject[attackCurr]);
        break;
}

enum UnknownEnum
{
    Value_0
}
