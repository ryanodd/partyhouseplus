sprite_index = spriteAttack[attackCurr];

switch (attackCurr)
{
    case 1:
        if (animState == 0)
        {
            x = lerp(x, 192 + (50 * attackSide), min(animCount / 20, 0.5));
            y = lerp(yLast, 120, min(animCount / 20, 1));
            z = 152 - (16 * !inForeground) - y;
            
            if (attackSide == 1)
            {
                if (animCount < 5)
                    img = 0;
                else
                    img = 1;
            }
            else
            {
                img = 2;
            }
            
            if (animCount < 40)
            {
                animCount += 1;
            }
            else
            {
                animState += 1;
                animCount = 0;
                xLast = x;
                yLast = y;
            }
        }
        else if (animState == 1)
        {
            if (animCount == 0)
                scrSfx(soundAttack[1], soundAttackPri[1]);
            
            x = lerp(xLast, 192 - (80 * attackSide), animCount / 10);
            y = lerp(yLast, 152, animCount / 10);
            z = 152 - (16 * !inForeground) - y;
            
            if ((animCount % 3) == 0 && verify(target))
            {
                var _hit = instance_create(round(x), round(max(target.y - 32, y)), o35_eAttackWide);
                _hit.sprite_index = attackObjectSprite[attackCurr];
                _hit.image_xscale = attackSide * scrRandomRange(1, 1.5);
                _hit.image_yscale = 0.5;
                _hit.image_speed = scrRandomRange(0.2, 0.4);
                _hit.depth = depth - 1;
                _hit.attackPow = 15;
                scr35_EnemyGetAttackTraits(_hit);
            }
            
            if (attackSide == 1)
                img = 2;
            else
                img = 1;
            
            if (animCount < 10)
            {
                animCount += 1;
            }
            else
            {
                animState += 1;
                animCount = 0;
            }
        }
        else if (animState == 2)
        {
            if (animCount < 20)
            {
                animCount += 1;
            }
            else
            {
                animState = 0;
                
                if (hp < (hpMax * 0.25) && scrChoose(true, true, false))
                {
                    attackSide *= -1;
                    attackCount = 0;
                    yLast = y;
                    xLast = x;
                    sprite_index = spriteAttack[attackCurr];
                    img = 0;
                }
                else
                {
                    scr35_RetIdle();
                    attackCount = attackCountMax;
                    attackCurr = (attackCurr + 1) % attackTypes;
                }
            }
        }
        
        break;
    
    case 2:
        if (animState == 0)
        {
            if (animCount < 20)
            {
                y = lerp(yLast, -96, animCount / 20);
            }
            else if (animCount == 20)
            {
                yLast = y;
                x = room_width * 0.5;
            }
            else
            {
                y = lerp(yLast, 64, (animCount - 20) / 20);
            }
            
            z = (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground) - y;
            
            if (animCount < 40)
            {
                animCount += 1;
            }
            else
            {
                animState += 1;
                img += 1;
                animCount = 0;
                xLast = x;
                yLast = y;
                
                if (!canBlock)
                {
                    with (instance_create(x, y, oFX_TimedSprite))
                    {
                        sprite_index = s35_ePhantomKnight_Shield;
                        alarm[0] = 10;
                        flicker = true;
                        depth = other.depth - 1;
                    }
                }
            }
        }
        else if (animState == 1)
        {
            if (!canBlock)
            {
                var _d = 24 + scrIRandom(16);
                
                with (instance_create(x + 32 + lengthdir_x(_d, animCount * 36 * 1.5), y + 10 + lengthdir_y(_d, animCount * 36 * 1.5), oFX_TimedSprite))
                {
                    sprite_index = sFX_StarRotate;
                    alarm[0] = 10;
                    depth = other.depth - 2;
                    flicker = true;
                    hspeed = lengthdir_x(1, (other.animCount * 36 * 1.5) - 180);
                    vspeed = lengthdir_y(1, (other.animCount * 36 * 1.5) - 180);
                }
            }
            
            if (animCount < 10)
            {
                animCount += 1;
            }
            else
            {
                if (canBlock)
                {
                    var _hit = instance_create(x + 30, y + 15, o35_eProjectile);
                    _hit.moveType = 2;
                    _hit.sprite_index = s35_ePhantomKnight_Shield;
                    _hit.image_index = 1;
                    _hit.image_speed = 0;
                    _hit.image_speed_set = 0;
                    _hit.depth = depth - 1;
                    _hit.isHoming = true;
                    _hit.doDestroy = false;
                    canBlock = false;
                    spriteAttack[0] = s35_ePhantomKnightHorzSlash;
                    attackObject[0] = o35_eAttackWide;
                    attackObjectSprite[0] = s35_fxSkelSlash;
                }
                else
                {
                    canBlock = true;
                    spriteAttack[0] = s35_ePhantomKnightVertSlash;
                    attackObject[0] = o35_eAttackVert;
                    attackObjectSprite[0] = s35_eStrikeVert;
                }
                
                animState += 1;
                img += 1;
                animCount = 0;
            }
        }
        else if (animState == 2)
        {
            if (animCount > 0)
            {
                animCount -= 1;
            }
            else
            {
                scr35_RetIdle();
                attackCount = attackCountMax;
                attackCurr = (attackCurr + 1) % attackTypes;
            }
        }
        
        break;
    
    default:
        var _hit = script_execute(attackKind[attackCurr], attackWindup[attackCurr], attackRecovery[attackCurr], attackObject[attackCurr]);
        
        if (_hit != -4)
        {
            _hit.attackPow = attackPow;
            _hit.attackStam = attackStam;
            scr35_EnemyGetAttackTraits(_hit);
            
            if (attackObjectSprite[attackCurr] == s35_eStrikeVert)
            {
                _hit.image_yscale = 2;
                _hit.y += 32;
            }
        }
        
        break;
}
