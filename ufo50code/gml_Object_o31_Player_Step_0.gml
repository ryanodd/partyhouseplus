if (!instance_exists(o31_Mas))
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (control)
    scrGetInput(nPlayer);

var xPre = x;
var yPre = y;
depth = -(y - _yview);

if (tSpreadShot > 0)
    tSpreadShot--;

if (tOptionShot > 0)
    tOptionShot--;

if (tRollCharge > 0)
    tRollCharge--;

if (place_meeting(x, y, oBlockPar))
    event_user(EVENT_DIE);

if (state == STATE_NORMAL)
{
    if (tPit < 5)
    {
        var pit = instance_position(x, y - 2, o31_Pit);
        
        if (instance_exists(pit))
        {
            tPit++;
            pitType = pit.type;
            pitRef = pit.y;
        }
        else
        {
            tPit = 0;
        }
    }
    else
    {
        with (o31_Mas)
            scrSfx(soundPlayerDrop, 50, false, false);
        
        tPit = 0;
        sprite_index = sDrop;
        image_index = 0;
        firing = false;
        damaged = 2;
        var _player = nPlayer;
        
        with (o31_Mas)
        {
            if (global.g31_life[_player] > 0)
            {
                cameraFreeze[_player] = true;
                cameraMode = UnknownEnum.Value_0;
            }
        }
        
        state = STATE_FALLING;
        exit;
    }
    
    if (fire1)
    {
        firing = true;
        var _fireRate = 7;
        tFire = ++tFire % (_fireRate * 4);
        var _shoot = false;
        var _burstNum = tFire / _fireRate;
        var _bulletLimit = 6;
        
        if (instance_number(playerBullet[nPlayer]) < _bulletLimit)
        {
            if (_burstNum == 0)
                _shoot = true;
            else if (_burstNum == 1)
                _shoot = true;
            else if (_burstNum == 2)
                _shoot = true;
        }
        
        if (tFire == 0)
            iTop = 0;
        
        if (tFire == 16)
            iTop = 1;
        
        if (tFire == 24)
            iTop = 2;
        
        if (_shoot)
        {
            with (o31_Mas)
                scrSfx(soundPlayerShoot, 30);
            
            global.g31_shotcount = ++global.g31_shotcount % 5;
            var xFire = x + lengthdir_x(18, dirAim);
            var yFire = y + yAim + lengthdir_y(18, dirAim);
            var fx = scrFX(s31_Flare, 1, xFire, yFire);
            fx.depth = depth - 1;
            var bullet = instance_create(xFire, yFire, playerBullet[nPlayer]);
            bullet.direction = dirAim;
            bullet.rngSeed = global.g31_shotcount;
            
            if (spreadState < 2)
            {
                bullet.sprite_index = sShot1;
            }
            else
            {
                bullet.t = -3;
                bullet.sprite_index = sShot2;
            }
            
            bullet.sSpark = sSpark;
            var _spreadShoot = spreadState > 0 && _burstNum == 0 && tSpreadShot == 0;
            
            if (_spreadShoot)
            {
                tSpreadShot = _fireRate * 4;
                
                for (var i = 0; i < 2; i++)
                {
                    bullet = instance_create(xFire, yFire, playerBullet[nPlayer]);
                    bullet.direction = (dirAim - 30) + (60 * i);
                    bullet.rngSeed = global.g31_shotcount;
                    
                    if (spreadState == 1)
                    {
                        bullet.t = 12;
                        bullet.sprite_index = sShot1;
                    }
                    else
                    {
                        bullet.t = 6;
                        bullet.sprite_index = sShot2;
                    }
                    
                    bullet.sSpark = sSpark;
                }
            }
            
            var _optionShoot = false;
            
            if (tOptionShot == 0)
            {
                if (optionState == 1 && _burstNum == 0)
                    _optionShoot = true;
                else if (optionState == 2 && (_burstNum % 2) == 0)
                    _optionShoot = true;
            }
            
            if (_optionShoot)
            {
                tOptionShot = _fireRate * 2;
                xFire = option.x + lengthdir_x(18, dirAim);
                yFire = option.y + yAim + lengthdir_y(18, dirAim);
                fx = scrFX(s31_Flare, 1, xFire, yFire);
                fx.depth = depth - 1;
                bullet = instance_create(xFire, yFire, playerBullet[nPlayer]);
                bullet.rngSeed = global.g31_shotcount;
                bullet.direction = dirAim;
                bullet.sprite_index = sOptionShot;
                bullet.damage = 0.5;
                bullet.sSpark = sSpark;
            }
        }
    }
    else
    {
        firing = false;
        iTop = 0;
        tFire = -1;
    }
    
    dirTest = scr8dir(holdLeft, holdRight, holdUp, holdDown);
    
    if (dirTest != -1)
    {
        dir = dirTest;
        var _spdMax;
        
        if (!firing)
            _spdMax = spdMaxNormal;
        else
            _spdMax = spdMaxFiring;
        
        if (!collision_rectangle(x - 2, y - 4, x + 2, y - 2, o31_Ice, 0, 0))
        {
            xsp = lengthdir_x(_spdMax, dir);
            ysp = lengthdir_y(_spdMax, dir);
        }
        else
        {
            if (holdLeft || holdRight)
            {
                xsp += lengthdir_x(0.03, dir);
            }
            else
            {
                xsp *= 0.95;
                
                if (abs(xsp) < 0.05)
                    xsp = 0;
            }
            
            if (holdUp || holdDown)
            {
                ysp += lengthdir_y(0.03, dir);
            }
            else
            {
                ysp *= 0.95;
                
                if (abs(ysp) < 0.05)
                    ysp = 0;
            }
            
            xsp = clamp(xsp, -_spdMax, _spdMax);
            ysp = clamp(ysp, -_spdMax, _spdMax);
            
            if (scrIRandom(7) == 0)
            {
                var fx = scrFX(s31_FxSpark, 1/3, x + scrIRandomRange(-6, 6), y + scrIRandomRange(-4, 2));
                fx.depth = depth - 1;
            }
        }
        
        if (!firing)
        {
            dirAim = dir;
            
            if (dirAim == 0)
            {
                sDir = 2;
                sFace = 1;
            }
            else if (dirAim == 45)
            {
                sDir = 1;
                sFace = 1;
            }
            else if (dirAim == 90)
            {
                sDir = 0;
                sFace = 1;
            }
            else if (dirAim == 135)
            {
                sDir = 1;
                sFace = -1;
            }
            else if (dirAim == 180)
            {
                sDir = 2;
                sFace = -1;
            }
            else if (dirAim == 225)
            {
                sDir = 3;
                sFace = -1;
            }
            else if (dirAim == 270)
            {
                sDir = 4;
                sFace = 1;
            }
            else if (dirAim == 315)
            {
                sDir = 3;
                sFace = 1;
            }
        }
        
        var _walkAnimationSpeed = 4;
        
        if (firing)
            _walkAnimationSpeed = 7;
        
        tSBtm = ++tSBtm % _walkAnimationSpeed;
        
        if (tSBtm == 0)
            iBtm++;
    }
    else
    {
        if (!collision_rectangle(x - 2, y - 4, x + 2, y - 2, o31_Ice, 0, 0))
        {
            xsp = 0;
            ysp = 0;
            xx = x;
            yy = y;
        }
        else
        {
            xsp *= 0.95;
            ysp *= 0.95;
            
            if (abs(xsp) < 0.05)
                xsp = 0;
            
            if (abs(ysp) < 0.05)
                ysp = 0;
            
            xsp = clamp(xsp, -spdMaxNormal, spdMaxNormal);
            ysp = clamp(ysp, -spdMaxNormal, spdMaxNormal);
        }
        
        tSBtm = 0;
        iBtm = 0;
    }
    
    if (fire2pressed)
    {
        if (tRollCharge == 0)
        {
            with (o31_Mas)
                scrSfx(soundPlayerDash, 50, false, false);
            
            tRollCharge = 40;
            tPit = 0;
            firing = false;
            tFire = -1;
            sprite_index = sRoll;
            image_index = 0;
            image_speed = 0.5;
            
            if (dir == 135 || dir == 180 || dir == 225)
                rFace = -1;
            else
                rFace = 1;
            
            state = STATE_TORNADO;
        }
    }
    
    scr31_pMove(xsp, ysp);
}
else if (state == STATE_TORNADO)
{
    if (tRoll < 15)
    {
        if ((tRoll % 7) == 0)
        {
            var fx = scrFX(sPuff, 0.5, x + scrIRandomRange(-1, 1), y + scrIRandomRange(-1, 1));
            fx.depth = depth + 20;
        }
        
        if ((tornadoState == 1 && tRoll == 8) || (tornadoState == 2 && (tRoll % 5) == 0))
        {
            var bomb = instance_create(x, y - 12, o31_pBomb);
            bomb.num = nPlayer;
            bomb.dir = scrIRandom(11) * 30;
            bomb.mSpeed = 0.3 + scrRandomRange(-0.2, 0.2);
            bomb.sprite_index = sBomb;
        }
        
        var enemy = instance_place(x, y, oEnemy);
        
        with (enemy)
        {
            if (invincible == 0 && stunnable)
                tStun = 75;
        }
        
        tRoll++;
        xsp = lengthdir_x(spdMaxNormal, dir);
        ysp = lengthdir_y(spdMaxNormal, dir);
        
        repeat (2)
            scr31_pMove(xsp, ysp);
    }
    else
    {
        tRoll = 0;
        tInv = 10;
        
        if (fire1)
        {
            tFire = 15;
            iTop = 1;
            firing = true;
        }
        
        state = STATE_NORMAL;
    }
}
else if (state == STATE_DAMAGE_KNOCKBACK)
{
    var _knockbackDirection = scrWrap(dir + 180, 360);
    xsp = lengthdir_x(spd, _knockbackDirection);
    ysp = lengthdir_y(spd, _knockbackDirection);
    scr31_pMove(xsp, ysp);
    spd *= 0.85;
    
    if (spd < 0.25)
    {
        if (o31_Mas.playerLife[nPlayer] > 0)
        {
            state = STATE_NORMAL;
        }
        else
        {
            t = 0;
            o31_Mas.pic[nPlayer] = 2;
            sprite_index = sDefeat;
            state = STATE_DEFEAT;
        }
    }
}
else if (state == STATE_DEFEAT)
{
    t = ++t % 60;
    
    if (t == 0)
        event_user(EVENT_DIE);
}
else if (state == STATE_FALLING)
{
    tPit++;
    
    if (pitType == 0)
    {
        if ((y + yPit) > (pitRef + 32))
            depth = 150;
        
        if ((y + yPit) >= (pitRef + 48))
            visible = false;
    }
    
    dropSpeed += 0.3;
    yPit += dropSpeed;
    
    if (tPit == 60)
        o31_Mas.pic[nPlayer] = 2;
    
    if (tPit >= 90)
    {
        damaged = 0;
        event_user(EVENT_DIE);
    }
}
else if (state == STATE_DEAD)
{
    if (tDead < 30)
    {
        tDead++;
    }
    else
    {
        global.g31_life[nPlayer]--;
        
        if (global.g31_life[nPlayer] >= 0)
        {
            var bubble = instance_create(x, y, o31_PlayerBubble);
            bubble.nPlayer = nPlayer;
            
            with (bubble)
                scr31_pSprite(nPlayer);
            
            if (global.g31_level == 1 || instance_exists(o31_ePlo))
            {
                bubble.x = _xview + 192;
                bubble.xx = bubble.x;
                bubble.y = _yview + 132;
                bubble.yy = bubble.y;
            }
            
            with (o31_Mas)
            {
                player[other.nPlayer] = bubble;
                playerLifeMax[other.nPlayer] = 3;
                playerLife[other.nPlayer] = playerLifeMax[other.nPlayer];
                pic[other.nPlayer] = 0;
            }
        }
        else if (instance_number(oPlayer) == 1)
        {
            with (o31_Mas)
                scr31_StateSet(STATE_GAME_OVER, false);
        }
        
        instance_destroy();
    }
}

if (state < 8 && control)
{
    x = clamp(x, _xview + 48 + 8, (_xview + 384) - 48 - 8);
    xx = clamp(xx, _xview + 48 + 8, (_xview + 384) - 48 - 8);
    y = clamp(y, _yview + 24, _yview + 216);
    yy = clamp(yy, _yview + 24, _yview + 216);
}

var xB1 = x - 4;
var xB2 = x + 4;
var yB1 = y - 4;
var yB2 = y + 2;

if (state == STATE_NORMAL)
{
    var ticket = instance_place(x, y, o31_Ticket);
    
    if (instance_exists(ticket))
    {
        if (ticket.state == 1)
        {
            with (o31_Mas)
            {
                scrSfx(soundTicketCollect, 60);
                tTicket = 60;
                global.g31_ticketsFound += 1;
            }
            
            global.g31_ticket++;
            
            with (ticket)
            {
                for (var i = 0; i < 6; i++)
                {
                    var _x = x + 16 + lengthdir_x(24, i * 60);
                    var _y = y + 16 + lengthdir_y(24, i * 60);
                    var _fx = scrFX(s31_FxSpark, 1/3, _x, _y);
                    _fx.direction = i * 45;
                    _fx.speed = 0.5;
                }
                
                instance_destroy();
            }
        }
    }
    
    var card = collision_rectangle(xB1, yB1, xB2, yB2, o31_Card, 0, 0);
    
    if (instance_exists(card))
    {
        var _player = nPlayer;
        
        with (o31_Mas)
        {
            if (cardCount[_player] == 3)
                break;
            
            var _fxCardFlip = instance_create(x, y, o31_HudCardFlip);
            
            if (_player == 0)
                _fxCardFlip.xx = 12;
            else
                _fxCardFlip.xx = 348;
            
            _fxCardFlip.yy = 80 + (32 * cardCount[_player]);
            _fxCardFlip.depth = depth - 1;
            cardSlot[_player][cardCount[_player]] = card.type;
            cardCount[_player]++;
            var _fullDeck = cardCount[_player] == 3;
            var _sameCardCount;
            
            if (_fullDeck)
            {
                cardPower[_player] = UnknownEnum.Value_5;
                
                for (var i = 0; i < 5; i++)
                {
                    _sameCardCount = 0;
                    
                    for (var j = 0; j < 3; j++)
                    {
                        if (cardSlot[_player][j] == i)
                            _sameCardCount++;
                    }
                    
                    if (_sameCardCount > 1)
                    {
                        cardPower[_player] = i;
                        cardLv[_player] = _sameCardCount - 2;
                        break;
                    }
                }
                
                if (cardSlot[_player][0] == UnknownEnum.Value_0 && cardSlot[_player][1] == UnknownEnum.Value_3 && cardSlot[_player][2] == UnknownEnum.Value_1)
                    metaTrigger = 192;
            }
            
            if (_fullDeck && _sameCardCount > 1)
                scrSfx(soundFullDeck, 50, false, false);
            else
                scrSfx(soundCardCollect, 50, false, false);
            
            with (card)
                instance_destroy();
        }
    }
    
    if (tInv == 0 && damaged == 0)
    {
        var takeDamage = false;
        var enemyFull = instance_place(x, y, oEnemy);
        var bullet = instance_place(x, y, oHarm);
        var hazard = collision_rectangle(xB1, yB1, xB2, yB2, o31__FloorHazard, 0, 0);
        var enemy = collision_rectangle(xB1, yB1, xB2, yB2, oEnemy, 0, 0);
        
        if (instance_exists(enemyFull))
        {
            if (enemyFull.hitFull && enemyFull.dangerous && enemyFull.tStun == 0)
            {
                takeDamage = true;
                
                with (enemyFull)
                {
                    if (destroyOnTouch)
                        instance_destroy();
                }
            }
        }
        
        if (instance_exists(enemy))
        {
            if (enemy.dangerous && enemy.tStun == 0)
            {
                takeDamage = true;
                
                with (enemy)
                {
                    if (destroyOnTouch)
                        instance_destroy();
                }
                
                if (instance_exists(enemy))
                {
                    if (enemy.object_index == o31_eZalfadorTongue)
                    {
                        with (o31_eZalfadorTongue)
                        {
                            if (state == 0)
                                state = 1;
                        }
                    }
                }
            }
        }
        
        if (instance_exists(bullet))
        {
            takeDamage = true;
            
            with (bullet)
            {
                if (destroyOnTouch)
                    instance_destroy();
            }
        }
        
        if (instance_exists(hazard))
            takeDamage = true;
        
        if (takeDamage)
        {
            with (o31_Mas)
            {
                scrSfx(soundPlayerDamage, 60);
                playerLife[other.nPlayer] -= 1;
            }
            
            scrFFrame(10);
            firing = false;
            damaged = 1;
            tDamaged = 0;
            spd = 3;
            state = STATE_DAMAGE_KNOCKBACK;
        }
    }
}

if (state < 5 && damaged == 1)
{
    if (tDamaged++ >= 60)
    {
        tDamaged = 0;
        damaged = 0;
    }
}

if (tInv > 0)
    tInv--;

if (optionState > 0)
{
    if (x != xPre || y != yPre)
    {
        for (var i = 20; i > 0; i--)
        {
            xOption[i] = xOption[i - 1];
            yOption[i] = yOption[i - 1];
        }
        
        xOption[0] = x;
        yOption[0] = y;
        
        if (instance_exists(option))
        {
            option.x = xOption[20];
            option.y = yOption[20];
        }
    }
}

if (shieldCount > 0)
{
    shieldRot = scrWrap(shieldRot - 2, 360);
    
    for (var i = 0; i < 5; i++)
    {
        var _dir = shieldRot + (72 * i);
        var _x = round(x + lengthdir_x(24, _dir));
        var _y = round((y - 12) + lengthdir_y(24, _dir));
        
        with (shield[i])
        {
            x = _x;
            y = _y;
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_3 = 3,
    Value_5 = 5
}
