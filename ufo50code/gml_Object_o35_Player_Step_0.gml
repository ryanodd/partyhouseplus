if (o35_Game.gameState == UnknownEnum.Value_2 || o35_Game.gameState == UnknownEnum.Value_m1 || o35_Game.gameState == UnknownEnum.Value_m99 || instance_exists(oTextBox))
{
    skipFrame = 2;
    exit;
}

if (skipFrame > 0)
{
    skipFrame--;
    exit;
}

if (stamCount > 0)
{
    alarm[10] = -1;
    stamCount -= 1;
}
else
{
    alarm[10] = 1;
}

if (state >= 0 && mainBody)
{
    with (o35_Game)
    {
        if (isShielded > 0)
            isShielded = max(0, isShielded - 0.05);
        
        if (isHasted > 0)
            isHasted = max(0, isHasted - 0.05);
        
        if (isPowerful > 0)
            isPowerful = max(0, isPowerful - 0.05);
        
        if (isPoisoned > 0)
        {
            if ((isPoisoned % 1) > ((isPoisoned + 0.05) % 1))
            {
                if (scrIRandom(10) <= 2)
                    hp = max(hp - 1, 1);
            }
            
            isPoisoned = max(0, isPoisoned - 0.05);
            
            if (isPoisoned == 0 && map[pX][pY] == "6")
                isPoisoned = 5;
        }
        
        if (isBurning > 0)
        {
            var _inboat = false;
            
            with (o35_iLavaBoat)
            {
                if (ox == other.pX && oy == other.pY)
                    _inboat = true;
            }
            
            if ((isBurning % 2) > ((isBurning + 0.03) % 2))
                hp = max(hp - clamp(round(isBurning), 1, 4), 0);
            
            isBurning = max(0, isBurning - 0.03);
            
            if (isBurning == 0 && map[pX][pY] == "7" && !_inboat)
                isBurning = 2;
        }
        
        if (isInvisible > 0)
        {
            isInvisible = max(0, isInvisible - 0.01);
            
            if (isInvisible == 0)
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "status_invis_end");
        }
        
        if (isSlimed > 0)
            isSlimed = max(0, isSlimed - 0.05);
        
        if (hp <= 0)
        {
            other.state = UnknownEnum.Value_m99;
            other.animState = 0;
            other.animCount = 0;
            exit;
        }
    }
}

if (hopCount != 0)
{
    if (hopCount < 0)
    {
        hopCount += 1;
        x -= hopSpeed;
    }
    else if (hopCount > 0)
    {
        hopCount -= 1;
        x += hopSpeed;
    }
    
    if (hopSpeed > 0)
        hopSpeed -= 0.1;
    
    if (mainBody)
        x = clamp(x, 112, 272);
    
    if (hopCount != 0)
        exit;
}

if (tiredCount > 0)
{
    hopCount = 0;
    hopSpeed = 0;
    hop = false;
    tiredCount -= 1;
    
    if (tiredCount == 0)
        blinkToggle = true;
}

var _fightOver = true;

switch (state)
{
    case UnknownEnum.Value_m99:
        var _isBug = false;
        
        with (o35_Player)
        {
            if (mainReplacer)
                _isBug = true;
        }
        
        if (!_isBug)
            muteBGM();
        
        walkToggle = false;
        alarm[0] = -1;
        
        if (!instance_exists(oTextBox))
        {
            if (y < (camera_get_view_y(view_get_camera(0)) + 216 + 48) && !(_isBug && !mainReplacer))
            {
                y += 4;
            }
            else
            {
                if (mainBody && !_isBug)
                {
                    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "death_combat");
                    o35_Game.gameState = UnknownEnum.Value_m99;
                    instance_destroy();
                }
                else if (_isBug && mainReplacer)
                {
                    if (o35_Game.hp <= 0)
                    {
                        scr35_PlayerHasItem(UnknownEnum.Value_53, -1, 1);
                    }
                    else
                    {
                        with (o35_Player)
                            doItems = false;
                    }
                    
                    o35_Game.hp = o35_Game.combatStartHp;
                    
                    with (o35_Player)
                    {
                        if (!mainReplacer)
                        {
                            state = UnknownEnum.Value_m1;
                            moveCount = 48;
                            alarm[2] = 1;
                        }
                    }
                    
                    instance_destroy();
                }
                
                exit;
            }
        }
        
        break;
    
    case UnknownEnum.Value_m3:
        if (!instance_exists(oTextBox))
        {
            y = approach(y, 168, 1);
            x = approach(x, 288, 2);
            img = 17;
        }
        
        state = UnknownEnum.Value_m1;
        moveCount = 48;
        
        with (o35_Player)
        {
            if (id != other.id)
            {
                if (mainReplacer)
                    other.state = UnknownEnum.Value_m3;
                
                break;
            }
        }
        
        alarm[10] = 30;
        break;
    
    case UnknownEnum.Value_m2:
        tiredCount = 0;
        walkToggle = false;
        alarm[0] = -1;
        
        if (!instance_exists(oTextBox))
        {
            if (y < 264)
            {
                y += 4;
            }
            else
            {
                if (sprite_index == s35_CombatBug)
                {
                    o35_Game.bugLife = o35_Game.hp;
                    o35_Game.hp = o35_Game.combatStartHp;
                }
                
                instance_destroy();
                o35_Game.shieldUnbreakable = false;
                exit;
            }
        }
        
        break;
    
    case UnknownEnum.Value_m1:
        if (moveCount > 0)
        {
            if (x != 192)
                x = approach(x, 192, 2);
            else
                moveCount -= 1;
            
            y = min(y, 168 + moveCount);
        }
        else
        {
            if (doItems)
                event_user(0);
            
            if (!instance_exists(oTextBox))
            {
                if (o35_Game.hasInitiative)
                {
                    with (o35__Enemy)
                    {
                        state = UnknownEnum.Value_5;
                        sprite_index = spriteHurt;
                        animState = 0;
                        animCount = 240;
                        stunCount = 240;
                        moveCount = 240;
                    }
                    
                    o35_Game.hasInitiative = false;
                    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_potion_yellow_combat");
                }
                
                state = UnknownEnum.Value_0;
            }
        }
        
        break;
    
    case UnknownEnum.Value_0:
        scrGetInput(0);
        _fightOver = true;
        
        if (!instance_exists(o35__Enemy))
        {
            state = UnknownEnum.Value_m2;
            break;
        }
        else
        {
            with (o35__Enemy)
            {
                if (hp > 0)
                {
                    _fightOver = false;
                    break;
                }
            }
        }
        
        if (tiredBuffer)
        {
            with (o35_Game)
                scrSfx(soundPlayerTired, 50);
            
            tiredCount = 100;
            blink = 30;
            alarm[11] = 1;
            tiredBuffer = false;
        }
        
        if (tiredCount > 0)
            walkSpeed = max(baseWalkSpeed div 2, 1);
        else
            walkSpeed = baseWalkSpeed + ((o35_Game.isHasted > 0) * 2);
        
        if (comboCount > 0)
            comboCount -= 1;
        else
            combo = 0;
        
        if (holdDown && tiredCount == 0 && hopCount == 0)
        {
            if (img != 3)
            {
                with (o35_Game)
                    scrSfx(soundPlayerGuardRaise, 25);
            }
            
            alarm[0] = -1;
            walkToggle = false;
            img = 3;
        }
        else
        {
            img = 0;
            
            if (tiredCount > 0)
                img = 7;
        }
        
        if (fire1pressed && tiredCount == 0)
        {
            if (mainBody && !mainReplacer && state >= 0)
            {
                rightCount = 0;
                leftCount = 0;
                o35_Game.spellPosCount = 1;
                o35_Game.spellTime = -5;
                o35_Game.spellPreTime = 60;
                o35_Game.gameState = UnknownEnum.Value_2;
                
                with (o35_Game)
                    scr35_ModeSpell();
                
                exit;
            }
            else if (mainReplacer && fire1pressed)
            {
                o35_Game.bugLife = o35_Game.hp;
                state = UnknownEnum.Value_m99;
            }
        }
        
        if (fire2pressed && tiredCount == 0)
        {
            state = UnknownEnum.Value_1;
            animState = 0;
            animCount = 5;
            img = 4;
            
            if (combo == 0)
                img = 4;
            else if (combo == 1)
                img = 8;
            else
                img = 11;
            
            if (!_fightOver)
                stamCount = stamCountMax;
            
            exit;
        }
        
        if (fire1pressed && !movePressedFirst)
            firePressedFirst = true;
        
        if (!fire1)
            firePressedFirst = false;
        
        if (holdLeft || holdRight)
        {
            if (!firePressedFirst)
                movePressedFirst = true;
        }
        
        if (!holdLeft && !holdRight)
            movePressedFirst = false;
        
        if (pressDown && downCount >= 0)
            downCount = 15;
        else
            downCount = approach(downCount, 0, 1);
        
        if (img == 3)
        {
            leftCount = max(leftCount - 1, 0);
            rightCount = max(rightCount - 1, 0);
            
            if (downCount > 0 && (holdLeft && !holdRight) && (o35_Game.dodgeInputMode == 2 && pressLeft))
            {
                leftCount = 20;
                rightCount = 0;
            }
            
            if (downCount > 0 && (holdRight && !holdLeft) && (o35_Game.dodgeInputMode == 2 && pressRight))
            {
                rightCount = 20;
                leftCount = 0;
            }
            
            exit;
        }
        else if (!hasShield)
        {
            hopCountMax = max(hopCountMax, 8);
        }
        
        dodge = false;
        
        if ((o35_Game.dodgeInputMode == 1 && ((holdRight && holdUp && rightCount > 0) || (holdLeft && holdUp && leftCount > 0))) || ((o35_Game.dodgeInputMode == 0 && (pressLeft && leftCount > 0)) || (pressRight && rightCount > 0)) || ((o35_Game.dodgeInputMode == 2 && (downCount > 0 && holdLeft && leftCount > 0)) || (downCount > 0 && holdRight && rightCount > 0)))
        {
            dodge = true;
            rightCount = -5;
            leftCount = -5;
            downCount = -10;
        }
        
        if (tiredCount > 0)
            dodge = false;
        
        if (dodge)
        {
            hop = false;
            
            if (holdLeft)
            {
                hopCount = -hopCountMax;
                hopSpeed = hopSpeedMax;
                hop = true;
            }
            else if (holdRight)
            {
                hopCount = hopCountMax;
                hopSpeed = hopSpeedMax;
                hop = true;
            }
            
            if (hop)
            {
                with (o35_Game)
                    scrSfx(soundPlayerDodge, 25);
                
                if (!_fightOver)
                {
                    stamCount = stamCountMax;
                    o35_Game.stam -= stamCostHop;
                }
            }
            
            alarm[0] = -1;
            walkToggle = false;
        }
        else
        {
            if (holdLeft && !holdRight)
            {
                x -= walkSpeed;
                
                if (o35_Game.dodgeInputMode == 2)
                    leftCount = 0;
                else if (o35_Game.dodgeInputMode == 1 && holdUp)
                    leftCount += 1;
                else if (o35_Game.dodgeInputMode == 0)
                    leftCount = 10;
                
                rightCount = min(rightCount + 1, 0);
                
                if (alarm[0] == -1)
                    alarm[0] = 1;
            }
            else
            {
                leftCount = approach(leftCount, 0, 1);
            }
            
            if (holdRight && !holdLeft)
            {
                x += walkSpeed;
                
                if (o35_Game.dodgeInputMode == 2)
                    rightCount = 0;
                else if (o35_Game.dodgeInputMode == 1 && holdUp)
                    rightCount += 1;
                else if (o35_Game.dodgeInputMode == 0)
                    rightCount = 10;
                
                leftCount = min(leftCount + 1, 0);
                
                if (alarm[0] == -1)
                    alarm[0] = 1;
            }
            else
            {
                rightCount = approach(rightCount, 0, 1);
            }
            
            if (!holdLeft && !holdRight)
            {
                alarm[0] = -1;
                walkToggle = false;
            }
            
            if (!mainBody)
            {
                var _trueBody = instance_place(x - 16, y, o35_Player);
                
                if (_trueBody == -4)
                    _trueBody = instance_place(x + 16, y, o35_Player);
                
                if (_trueBody != -4)
                {
                    if (_trueBody.x > x)
                        x -= 5;
                    else
                        x += 5;
                }
                
                if (x < 48)
                    x = 320;
                else if (x > 336)
                    x = 64;
            }
        }
        
        break;
    
    case UnknownEnum.Value_1:
        scrGetInput(0);
        _fightOver = true;
        
        with (o35__Enemy)
        {
            if (hp > 0)
            {
                _fightOver = false;
                break;
            }
        }
        
        if (animState == 0)
        {
            if (fire2released && animCount < 20)
                animCount = min(animCount, 5);
            
            if ((fire2 && attackCharge && animCount >= 5) || animCount > 20)
                animCount++;
            else
                animCount -= myAttackSpeed;
            
            if (animCount < 0 || animCount > 50)
            {
                with (o35_Game)
                    scrSfx(soundPlayerAttack, 25);
                
                animState += 1;
                img += 1;
                var obj = instance_create(x, y - 32, o35_pSlashHigh);
                
                if (combo == 1)
                    obj.sprite_index = s35_pStrike2;
                else if (combo == 2)
                    obj.sprite_index = s35_pStrike3;
                
                if (attackHighCrit)
                    obj.critIncrement = scrChoose(4, 5);
                
                if (o35_Game.isInvisible)
                    obj.canBeBlocked = false;
                
                obj.isPoisoned = attackPoison;
                obj.canPierce = attackHasReach;
                obj.ignoreDef = attackIgnoreDef;
                obj.image_xscale = attackHasWidth + 1;
                
                if (attackDamageVsArmor == 1)
                    bonusVsArmor = -ceil(o35_Game.statSTR * 0.5);
                
                if (attackDamageVsArmor == 2)
                    bonusVsArmor = ceil(o35_Game.statSTR * 0.5);
                
                if (attackCritVsArmor == 1)
                    critVsArmor = -1;
                
                if (attackCritVsArmor == 2)
                    critVsArmor = 1;
                
                if (scrIRandom(100) < critChance)
                {
                    obj.isCritical = true;
                    obj.canStun = attackCritStun;
                    obj.attackPow = o35_Game.attackPowCrit;
                }
                
                if (attackCharge && animCount > 50 && !_fightOver)
                {
                    o35_Game.stam -= round(stamCostAttack * 0.5);
                    obj.attackPow *= 2;
                    obj.canBeBlocked = false;
                }
                
                if (!_fightOver)
                {
                    o35_Game.stam -= stamCostAttack;
                    
                    if (attackProjectile != 0 && o35_Game.hp > attackProjectile && !place_meeting(x, y, o35__Enemy))
                    {
                        with (instance_create(x, y, o35_pProjectile))
                        {
                            vspeed = -6;
                            sprite_index = s35_StarSwordShot;
                        }
                        
                        o35_Game.mp -= attackCostsMP;
                    }
                }
                
                obj.attackPow += ceil(max(o35_Game.isPowerful, 10)) * sign(o35_Game.isPowerful);
                animCount = 2;
            }
        }
        else if (animState == 1)
        {
            if (animCount > 0)
            {
                animCount -= myAttackSpeed;
            }
            else
            {
                animState += 1;
                img += 1;
                animCount = 4;
            }
        }
        else if (animState == 2)
        {
            if (animCount > 0)
            {
                animCount -= myAttackSpeed;
            }
            else
            {
                animState += 1;
                animCount = 2;
            }
        }
        else if (animState == 3)
        {
            img = 7;
            
            if (animCount > 0)
            {
                animCount -= myAttackSpeed;
            }
            else
            {
                animState = 0;
                img = 0;
                animCount = 0;
                state = UnknownEnum.Value_0;
                combo += 1;
                
                if (combo > 2)
                    combo = rand(0, 1);
                
                comboCount = comboCountMax;
            }
        }
        
        break;
    
    case UnknownEnum.Value_2:
        alarm[0] = -1;
        walkToggle = false;
        
        if (animState == 0)
        {
            if (animCount > 0)
            {
                animCount -= 1;
            }
            else
            {
                if (hurtGainMP)
                    o35_Game.mp = min(o35_Game.mp + 1, o35_Game.mpMax);
                
                animState += 1;
                img += 1;
                animCount = 20;
            }
        }
        else if (animState == 1)
        {
            if (o35_Game.hp <= 0)
            {
                state = UnknownEnum.Value_m99;
                animState = 0;
                animCount = 0;
                exit;
            }
            else if (animCount > 0)
            {
                animCount -= 1;
            }
            else
            {
                animState += 1;
                img -= 1;
                animCount = 4;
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
                animState = 0;
                img = 0;
                animCount = 0;
                state = UnknownEnum.Value_0;
            }
        }
        
        break;
    
    case UnknownEnum.Value_3:
        alarm[0] = -1;
        walkToggle = false;
        img = 3;
        
        if (animCount > 0)
        {
            animCount -= 1;
        }
        else
        {
            animState = 0;
            animCount = 0;
            state = UnknownEnum.Value_0;
        }
        
        break;
}

if (mainBody && state >= 0)
    x = clamp(x, 112, 272);

enum UnknownEnum
{
    Value_m99 = -99,
    Value_m3 = -3,
    Value_m2,
    Value_m1,
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_5 = 5,
    Value_53 = 53
}
