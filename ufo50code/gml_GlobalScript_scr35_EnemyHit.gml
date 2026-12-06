function scr35_EnemyHit(arg0, arg1, arg2)
{
    if (object_index == o35_eAbyssLord && fightMode == 3 && hp == 1)
        return false;
    
    var _enemy = arg0;
    var _hit = arg1;
    var _damage = arg2;
    
    with (_enemy)
    {
        if (hp <= 0 || state == UnknownEnum.Value_7 || state == UnknownEnum.Value_8)
            exit;
        
        if (moveKind == 7 && ((state == UnknownEnum.Value_1 || state == UnknownEnum.Value_2) && (moveCount < 30 || moveCount > 230)))
            exit;
        
        var stateprev = state;
        var hprev = hp;
        attackCount = attackCountMax;
        var _xFx = x + scrIRandomRange(-8, 8);
        var _yFx = y + scrIRandomRange(-4, 4);
        
        if ((state == UnknownEnum.Value_3 || state == UnknownEnum.Value_5) || (!canBlock && !timeToReact) || !_hit.canBeBlocked)
        {
            if (scr35_CurrAttackHasTrait("unstoppable") && animState <= 1)
            {
                with (o35_Game)
                    scrSfx(soundEnemyBlock, 40);
                
                var _fx = scrFX(sFX_StarRotate, 0.5, _xFx, _yFx);
                _fx.direction = scrIRandomRange(0, 14) * 24;
                _fx.speed = 1;
                _fx.flickerMode = true;
                return false;
            }
            
            if (state == UnknownEnum.Value_3 && stunCount == 0)
            {
                if (animState <= 1)
                    stunCount = stunCountLong;
                else
                    stunCount = stunCountShort;
            }
            else if (stunCount == 0)
            {
                stunCount = stunCountShort / 2;
            }
            
            state = UnknownEnum.Value_4;
            sprite_index = spriteHurt;
            animState = 0;
            animCount = 10;
            hp = clamp(hp - _damage, 0, hp - 1);
            scrFX(sFX_Pow, 1, _xFx, _yFx);
            
            if (hp > 0)
            {
                with (o35_Game)
                    scrSfx(soundEnemyDamage[scrIRandomRange(0, 2)], 50);
            }
            
            o35_Game.stam -= 2;
            
            if (canCounter && o35_Game.stam <= 0)
            {
                state = UnknownEnum.Value_3;
                sprite_index = spriteAttack[attackCurr];
                img = 0;
                animState = 1;
                animCount = 15;
            }
        }
        else if (canBlock)
        {
            with (o35_Game)
                scrSfx(soundEnemyBlock, 40);
            
            var _fx = scrFX(sFX_StarRotate, 0.5, _xFx, _yFx);
            _fx.direction = scrIRandomRange(0, 14) * 24;
            _fx.speed = 1;
            _fx.flickerMode = true;
            o35_Game.stam -= 4;
            
            if (canCounter && o35_Game.stam <= 0)
            {
                state = UnknownEnum.Value_3;
                sprite_index = spriteAttack[attackCurr];
                img = 0;
                animState = 1;
                animCount = 15;
            }
            else
            {
                state = UnknownEnum.Value_6;
                img = 0;
                animCount = 30;
            }
        }
        else if (inForeground && canJumpBack && jumpInTime == 0)
        {
            var _jumpOut = true;
            
            with (o35__Enemy)
            {
                if (!inForeground && place_meeting(x, y + 16, other.id))
                    _jumpOut = false;
            }
            
            if (_jumpOut)
            {
                state = UnknownEnum.Value_8;
                img = 0;
                animCount = 30;
                jumpInTime = 60;
            }
        }
        else if (timeToReact)
        {
            if (canDodge)
            {
                state = UnknownEnum.Value_9;
                animCount = 10;
                dodgeDir = sign(x - (room_width * 0.5));
            }
            else
            {
                state = UnknownEnum.Value_4;
                sprite_index = spriteHurt;
                animState = 0;
                animCount = 10;
                hp = clamp(hp - _damage, 0, hp - 1);
                scrFX(sFX_Pow, 1, _xFx, _yFx);
                
                if (hp > 0)
                {
                    with (o35_Game)
                        scrSfx(soundEnemyDamage[scrIRandomRange(0, 2)], 50);
                }
                
                o35_Game.stam -= 2;
                
                if (object_index == o35_eAbyssLord && !isFrozen)
                    spriteHurt = (spriteHurt == s35_eAbyssLordRubyHurt) ? scrChoose(s35_eAbyssLordEmeraldHurt, s35_eAbyssLordSapphireHurt) : ((spriteHurt == s35_eAbyssLordEmeraldHurt) ? scrChoose(s35_eAbyssLordRubyHurt, s35_eAbyssLordSapphireHurt) : scrChoose(s35_eAbyssLordRubyHurt, s35_eAbyssLordEmeraldHurt));
            }
        }
        
        if (_hit != -4)
        {
            if (hp < hprev && o35_Game.isInvisible > 1)
                o35_Game.isInvisible = max(o35_Game.isInvisible - 5, 0.1);
            
            if (hp < hprev && _hit.isPoisoned)
            {
                if (!isPoisoned && !poisonImmune)
                    scrTextPopup(x, y, scrStringFormat("{}!", scrString("status_poison")), 60);
                
                isPoisoned = min(isPoisoned + _hit.isPoisoned, 10);
            }
            
            if (hp < hprev && _hit.isBurning)
            {
                if (!isBurning && !burningImmune)
                    scrTextPopup(x, y, scrStringFormat("{}!", scrString("status_burn")), 60);
                
                isBurning = min(isBurning + _hit.isBurning, 10);
            }
            
            if (hp < hprev && _hit.isSlowed)
            {
                if (!isSlowed)
                    scrTextPopup(x, y, scrStringFormat("{}!", scrString("status_slow")), 60);
                
                isSlowed = min(isSlowed + _hit.isSlowed, 10);
            }
            
            if (state == UnknownEnum.Value_4)
            {
                img = _hit.strikeDir % 3;
                
                if (stateprev == 3)
                    attackCurr = (attackCurr + 1) % attackTypes;
            }
        }
        
        if (hp < hprev)
            return true;
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9
}
