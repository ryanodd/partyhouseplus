if (!verify(o26__Game))
    exit;

if (invincibility > 0)
    invincibility--;

if (slideCount > 0)
{
    scrGetInput(player);
    hspd = approach(hspd, 0, 0.25);
    slideCount--;
    
    if (slideCount == 0)
        sprite_index = sprStand;
    else
        sprite_index = sprSlide;
    
    exit;
}

if (state == 99)
{
    scrGetInput(player);
    exit;
}

if (sprite_index == sprDie)
{
    if (verify(ball))
        event_user(9);
    
    if (moveCount > 0)
    {
        moveCount--;
    }
    else
    {
        myLives--;
        o26__Game.highscoreEntry[player] = myScore;
        var _respawn = false;
        var _gameOver = false;
        
        if (o26__Game.numPlayers == 1)
        {
            if (myLives > 0)
                _respawn = true;
            else
                _gameOver = true;
        }
        else if (myLives > 0)
        {
            _respawn = true;
        }
        else if (otherPlayer.myLives == 0)
        {
            _gameOver = true;
        }
        
        if (_respawn)
        {
            event_user(5);
        }
        else
        {
            myGhost = instance_create(x, y, o26_pGhost);
            
            if (type == CHAR_GIRL)
                myGhost.sprite_index = s26_pGirlGhost;
            
            sprite_index = s26_pBoyGhost;
            visible = false;
        }
        
        if (_gameOver)
        {
            with (o26__Game)
            {
                scrBGM(bgm26_stingLose, false);
                stateBGM = 9;
                scrSaveGame(0);
                miscCount = 0;
                state = -99;
            }
        }
    }
    
    scrGetInput(player);
    exit;
}

if (dead)
{
    scrGetInput(player);
    
    if (otherPlayer != -4)
    {
        if (fire2pressed && otherPlayer.myLives > 1)
        {
            with (o26__Game)
                scrSfx(soundPlayerLifeLeech, 65);
            
            otherPlayer.myLives--;
            myLives++;
            
            if (verify(myGhost))
            {
                with (myGhost)
                    instance_destroy();
            }
            
            event_user(5);
        }
    }
    
    exit;
}

if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 32))
    y = camera_get_view_y(view_get_camera(0)) - 16;

var fric, accel;

if (on_ground)
{
    accel = S_RUN_ACCEL;
    fric = S_RUN_FRIC;
    max_hspd = S_MAX_H;
}
else
{
    accel = S_AIR_ACCEL;
    fric = S_AIR_FRIC;
    max_hspd = S_MAX_H_AIR;
}

scrGetInput(player);

if (chargeCount <= 0)
{
    var _max_hspd_alt = max_hspd;
    
    if (holdRight)
    {
        if (on_ground && sprite_index != sprKick)
            faceLeft = false;
        
        if (hspd < 0)
            hspd = approach(hspd, 0, fric);
        
        if (!on_ground && faceLeft)
            _max_hspd_alt *= 0.75;
        
        hspd = approach(hspd, _max_hspd_alt, accel);
    }
    else if (holdLeft)
    {
        if (on_ground && sprite_index != sprKick)
            faceLeft = true;
        
        if (hspd > 0)
            hspd = approach(hspd, 0, fric);
        
        if (!on_ground && !faceLeft)
            _max_hspd_alt *= 0.75;
        
        hspd = approach(hspd, -_max_hspd_alt, accel);
    }
    else
    {
        hspd = approach(hspd, 0, fric);
    }
}

if (on_ground)
{
    vspd = 0;
    varJumpCount = 0;
    
    if (chargeCount <= 0)
    {
        if (holdDown)
        {
            hspd = 0;
            
            if (!crouching && (pressDown || !kicking))
            {
                crouching = true;
                kicking = false;
                sprite_index = sprCrouch;
                image_index = 0;
                image_speed = 0;
            }
        }
        else
        {
            crouching = false;
            
            if (sprite_index != sprKick)
            {
                if (hspd == 0 && sprite_index != sprStand)
                {
                    sprite_index = sprStand;
                    image_index = 0;
                    image_speed = 0;
                }
                else if (hspd != 0 && sprite_index != sprRun)
                {
                    sprite_index = sprRun;
                    image_index = 0;
                    image_speed = 0.2;
                }
            }
        }
        
        if (fire2pressed)
        {
            crouching = false;
            kicking = false;
            on_ground = false;
            var _plat = instance_place(x, y + 8, o26_Plat);
            var _wall = instance_place(x, y + 8, o26__Wall);
            
            if (holdDown && verify(_plat) && !verify(_wall))
            {
                y += 4;
                sprite_index = sprFall;
                image_index = 0;
                image_speed = 0.2;
            }
            else
            {
                sprite_index = sprJump;
                image_index = 0;
                image_speed = 0;
                vspd = S_JUMP_SPEED;
            }
        }
    }
}
else
{
    if (vspd > 0)
    {
        if (sprite_index != sprFall && sprite_index != sprHeader && sprite_index != sprKick)
        {
            sprite_index = sprFall;
            image_index = 0;
            image_speed = 0.2;
        }
    }
    
    if (!fire2)
    {
        if (varJumpCount < varJumpThresh)
            varJumpCount++;
        else if (vspd < 0)
            vspd = 0;
    }
    
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (on_ground)
{
    if (verify(ball))
    {
        if (fire1pressed)
        {
            hspd = 0;
            crouching = false;
            chargeCount = 0;
            image_speed = 0;
            image_index = 0;
            chargeBlinkTime = 99;
            chargeBlinkTot = 0;
        }
        
        if (fire1 && chargeCount >= 0)
        {
            if (chargeCount < chargeCountMax)
            {
                chargeCount++;
            }
            else if (chargeBlinkTot < 6 && chargeBlinkTime++ >= 3)
            {
                if (chargeBlinkTot == 0)
                {
                    with (o26__Game)
                        scrSfx(soundPlayerChargeMax, 45);
                }
                
                image_index++;
                chargeBlinkTime = 0;
                chargeBlinkTot++;
            }
            
            if (holdUp)
                sprite_index = sprKickBackU;
            else if (holdDown)
                sprite_index = sprKickBackD;
            else
                sprite_index = sprKickBack;
        }
        else if (chargeCount > 0)
        {
            kicking = true;
            sprite_index = sprKick;
            image_index = 0;
            image_speed = 0.2;
            
            if (holdUp)
                ball.vspeed = -10;
            else if (holdDown)
                ball.vspeed = -2;
            else
                ball.vspeed = -5;
            
            var pow = chargeCount / chargeCountMax;
            
            if (pow < 0.5)
            {
                with (o26__Game)
                    scrSfx(soundBallHitSoft, 50);
            }
            else if (pow < 1)
            {
                with (o26__Game)
                    scrSfx(soundBallHitMed, 50);
            }
            else
            {
                with (o26__Game)
                    scrSfx(soundBallHitHard, 60);
            }
            
            if (pow == 1)
            {
                with (ball)
                {
                    charged = true;
                    sprite_index = s26_SoccerBallCharged;
                    alarm[0] = 1;
                }
            }
            
            if (faceLeft)
            {
                ball.hspeed = -2 - floor(8 * pow);
                scrFX(s26_FxPow, 1/3, x - 8, y + 8);
            }
            else
            {
                ball.hspeed = 2 + floor(8 * pow);
                scrFX(s26_FxPow, 1/3, x + 8, y + 8);
            }
            
            chargeCount = -1;
            event_user(9);
        }
    }
    else if (fire1pressed)
    {
        with (o26__Game)
            scrSfx(soundPlayerSlide, 40);
        
        sprite_index = sprSlide;
        image_index = 0;
        image_speed = 0;
        slideCount = slideCountMax;
        var _hit;
        
        if (faceLeft)
        {
            _hit = instance_create(x - 18, y + 10, o26_zPlayerHit);
            _hit.xoff = -18;
            _hit.yoff = 10;
            _hit.life = 10;
            hspd = -5;
        }
        else
        {
            _hit = instance_create(x + 18, y + 10, o26_zPlayerHit);
            _hit.xoff = 18;
            _hit.yoff = 10;
            _hit.life = 10;
            hspd = 5;
        }
        
        _hit.owner = id;
    }
}
else if (verify(ball))
{
    if (fire1pressed)
    {
        with (o26__Game)
            scrSfx(soundBallHitMed, 50);
        
        kicking = true;
        sprite_index = sprKick;
        image_index = 0;
        image_speed = 0.2;
        
        if (holdUp)
            ball.vspeed = -10;
        else if (holdDown)
            ball.vspeed = -2;
        else
            ball.vspeed = -5;
        
        if (faceLeft)
        {
            ball.hspeed = hspd - 3;
            scrFX(s26_FxPow, 1/3, x - 8, y + 8);
        }
        else
        {
            ball.hspeed = hspd + 3;
            scrFX(s26_FxPow, 1/3, x + 8, y + 8);
        }
        
        event_user(9);
    }
}
else if (sprite_index == sprJump || sprite_index == sprFall)
{
    if (fire1pressed)
    {
        with (o26__Game)
            scrSfx(soundPlayerHead, 40);
        
        sprite_index = sprHeader;
        image_index = 0;
        image_speed = 0;
        var _hit;
        
        if (faceLeft)
        {
            _hit = instance_create(x - 8, y - 8, o26_zPlayerHit);
            _hit.xoff = -8;
            _hit.yoff = -8;
            _hit.life = 16;
            _hit = instance_create(x - 8, y - 24, o26_zPlayerHit);
            _hit.xoff = -8;
            _hit.yoff = -24;
            _hit.life = 16;
        }
        else
        {
            _hit = instance_create(x + 8, y - 8, o26_zPlayerHit);
            _hit.xoff = 8;
            _hit.yoff = -8;
            _hit.life = 16;
            _hit = instance_create(x + 8, y - 24, o26_zPlayerHit);
            _hit.xoff = 8;
            _hit.yoff = -24;
            _hit.life = 16;
        }
        
        _hit.owner = id;
    }
}

if (comboCount > 0)
    comboCount--;
else
    combo = 0;
