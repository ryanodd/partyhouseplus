if (!verify(oGame))
    exit;

if (!verify(o17__Game))
    exit;

if (soundBuffer0 > 0)
    soundBuffer0--;

if (soundBuffer1 > 0)
    soundBuffer1--;

if (state == -1)
{
    if (y < (camera_get_view_y(view_get_camera(0)) + 168))
    {
        if (vspeed < 3)
        {
            vspeed += 0.5;
        }
        else
        {
            state += 1;
            speed = 0;
        }
    }
    
    if (state == -1)
        exit;
}

if (blink > 0)
    blink--;
else
    blinkToggle = false;

if (o17__Game.state == -1 || o17__Game.state == -2 || o17__Game.state == -3)
    exit;

if (o17__Game.state == 3)
{
    if (state == 100)
    {
        if (!oGame.fadeOut && oGame.sprite_index == sFadeBlack)
        {
            set_xview(384);
            o17__Game.state = 1000;
            
            with (o17_Option)
                instance_destroy();
            
            instance_destroy();
        }
        
        speed = 0;
    }
    else
    {
        if (vspeed > -6)
            vspeed -= 0.1;
        
        if (y < -32)
        {
            if (!oGame.fadeOut && state != 100)
            {
                oGame.fadeOut = true;
                state = 100;
            }
        }
    }
    
    exit;
}

if (!visible)
    exit;

if (z < 20)
    z++;

if (specialShotCount > 0)
    specialShotCount--;

scrGetInput(0);

if (fire1)
{
    if (focusCount < focusCountMax)
        focusCount++;
    else if (speedMax > speedFocus)
        speedMax -= 0.2;
    else
        speedMax = speedFocus;
}
else
{
    if (option0 != -1)
        option0.mode = 0;
    
    if (option1 != -1)
        option1.mode = 0;
    
    if (type == 2)
    {
        if (option0 != -1)
        {
            option0.offX = -16;
            option0.offY = -24;
        }
        
        if (option1 != -1)
        {
            option1.offX = 16;
            option1.offY = -24;
        }
    }
    else
    {
        if (option0 != -1)
        {
            option0.offX = -32;
            option0.offY = 8;
        }
        
        if (option1 != -1)
        {
            option1.offX = 32;
            option1.offY = 8;
        }
    }
    
    speedMax = speedActive;
    focusCount = 0;
}

xVel = 0;
yVel = 0;
accelerate = false;

if (holdUp)
{
    currSpeed = approach(currSpeed, speedMax, acc);
    yVel -= currSpeed;
    accelerate = true;
}

if (holdDown)
{
    currSpeed = approach(currSpeed, speedMax, acc);
    yVel += currSpeed;
    accelerate = true;
}

if (holdLeft)
{
    if (sprite_index != sprLeft)
        sprite_index = sprBankLeft;
    
    currSpeed = approach(currSpeed, speedMax, acc);
    xVel -= currSpeed;
    accelerate = true;
}
else if (holdRight)
{
    if (sprite_index != sprRight)
        sprite_index = sprBankRight;
    
    currSpeed = approach(currSpeed, speedMax, acc);
    xVel += currSpeed;
    accelerate = true;
}
else
{
    if (sprite_index == sprRight)
        sprite_index = sprRtC;
    
    if (sprite_index == sprLeft)
        sprite_index = sprLtC;
}

if (!accelerate)
    currSpeed = 0;

if (currSpeed > speedFocus && (sqr(xVel) + sqr(yVel)) > sqr(currSpeed))
{
    xVel *= sqrt(0.5);
    yVel *= sqrt(0.5);
}

x += xVel;
y += yVel;

if (x < (camera_get_view_x(view_get_camera(0)) + 12))
    x = camera_get_view_x(view_get_camera(0)) + 12;
else if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 12))
    x = (camera_get_view_x(view_get_camera(0)) + 384) - 12;

if (y < (camera_get_view_y(view_get_camera(0)) + 11))
    y = camera_get_view_y(view_get_camera(0)) + 11;
else if (y > ((camera_get_view_y(view_get_camera(0)) + 216) - 9))
    y = (camera_get_view_y(view_get_camera(0)) + 216) - 9;

if (type == 2)
{
    for (var i = 10; i > 0; i--)
    {
        xTrail[i] = xTrail[i - 1];
        yTrail[i] = yTrail[i - 1];
    }
    
    xTrail[0] = x;
    yTrail[0] = y;
    bsin = scrWrap(bsin - 5, 360);
}

if (type == 0 && activeCount == 0 && !fire1 && !fire2)
{
    if (passiveCharge < (passiveChargeMax + 2))
        passiveCharge++;
    else
        passiveCharge = passiveChargeMax;
}

if (fire1pressed)
{
    activeCount = 20;
    
    if (type == 0 && passiveCharge > 20)
    {
        if (passiveCharge < 240)
            scrSfx(sfx_shot18aq, 26);
        else
            scrSfx(sfx_shot18b, 27);
        
        var shot = instance_create(x, y - 16, o17_MainShot);
        shot.sprite_index = s17_p2charge;
        shot.damage = passiveCharge;
        shot.alarm[0] = 2;
        
        if (passiveCharge <= 64)
        {
            shot.image_index = 0;
        }
        else if (passiveCharge <= 108)
        {
            shot.image_index = 1;
        }
        else if (passiveCharge <= 152)
        {
            shot.image_index = 2;
        }
        else if (passiveCharge <= 196)
        {
            shot.image_index = 3;
        }
        else if (passiveCharge < 240)
        {
            shot.image_index = 4;
        }
        else if (passiveCharge >= 240)
        {
            shot.image_index = 5;
            shot.destroyOnImpact = false;
        }
        
        shot.moveCount = 1;
    }
    
    passiveCharge = 0;
}
else if (fire2pressed)
{
    if (p3bombs > 0)
    {
        p3bombs--;
        instance_create(x, y, o17_p3bombThrow);
    }
}

if (activeCount > 0)
{
    activeCount--;
    
    if (firingDelay-- <= 0)
    {
        shotNum = 0;
        
        if (type == 0)
        {
            scrSfx(sfx_shot17q, 20);
            firingDelay = firingDelayMax;
            var shot = instance_create(x - 6, (y + 8) - 12, o17_MainShot);
            shot.sprite_index = s17_p2shot;
            shot.damage = p2shotDamage;
            shot.moveCount = shotWaveCount;
            shot = instance_create(x + 6, (y + 8) - 12, o17_MainShot);
            shot.sprite_index = s17_p2shot;
            shot.damage = p2shotDamage;
            shot.moveCount = shotWaveCount;
            shotWaveCount -= 1;
            
            if (option0 != -1)
            {
                shot = instance_create(option0.x, option0.y, o17_MainShot);
                shot.sprite_index = s17_p2shot;
                shot.damage = p2shotDamage;
                shot.moveCount = 1;
            }
            
            if (option1 != -1)
            {
                shot = instance_create(option1.x, option1.y, o17_MainShot);
                shot.sprite_index = s17_p2shot;
                shot.damage = p2shotDamage;
                shot.moveCount = 1;
            }
        }
        else if (type == 1)
        {
            if (specialShotCount > 0)
                scrSfx(sfx_shot16q, 35);
            else
                scrSfx(sfx_shot14q, 19);
            
            firingDelay = firingDelayMax + 1;
            var shot = instance_create(x - 6, (y + 14) - 12, o17_MainShot);
            shot.direction = 120;
            shot.image_index = 0;
            shot.timeOut = 20;
            shot = instance_create(x - 4, (y + 11) - 12, o17_MainShot);
            shot.direction = 110;
            shot.image_index = 1;
            shot.timeOut = 20;
            shot = instance_create(x - 2, (y + 9) - 12, o17_MainShot);
            shot.direction = 100;
            shot.image_index = 1;
            shot.timeOut = 20;
            shot = instance_create(x, (y + 8) - 12, o17_MainShot);
            shot.image_index = 2;
            shot.timeOut = 20;
            shot = instance_create(x + 2, (y + 9) - 12, o17_MainShot);
            shot.direction = 80;
            shot.image_index = 3;
            shot.timeOut = 20;
            shot = instance_create(x + 4, (y + 11) - 12, o17_MainShot);
            shot.direction = 70;
            shot.image_index = 3;
            shot.timeOut = 20;
            shot = instance_create(x + 6, (y + 14) - 12, o17_MainShot);
            shot.direction = 60;
            shot.image_index = 4;
            shot.timeOut = 20;
            
            if (option0 != -1)
            {
                shot = instance_create(option0.x, option0.y, o17_MainShot);
                shot.direction = 120;
                shot.image_index = 0;
                shot.timeOut = 20;
            }
            
            if (option1 != -1)
            {
                shot = instance_create(option1.x, option1.y, o17_MainShot);
                shot.direction = 60;
                shot.image_index = 4;
                shot.timeOut = 20;
            }
        }
        else if (type == 2)
        {
            scrSfx(sfx_laser02q, 20);
            firingDelay = firingDelayMax;
            var shot = instance_create(x, (y + 8) - 12, o17_MainShot);
            shot.direction = 90;
            shot.sprite_index = s17_p3shot;
            shot.damage = p3shotDamage;
            shot.moveCount = 2;
            shot.timeOut = 20;
            shot = instance_create(x - 6, (y + 8) - 12, o17_MainShot);
            shot.direction = 135;
            shot.sprite_index = s17_p3shot;
            shot.damage = p3shotDamage;
            shot.moveCount = 8;
            shot.timeOut = 20;
            shot = instance_create(x + 6, (y + 8) - 12, o17_MainShot);
            shot.direction = 45;
            shot.sprite_index = s17_p3shot;
            shot.damage = p3shotDamage;
            shot.moveCount = 8;
            shot.timeOut = 20;
        }
    }
}
else if (focusCount == focusCountMax)
{
    if (type == 2)
    {
        if (p3missileCount > 0)
        {
            p3missileCount--;
        }
        else
        {
            if (option0 != -1)
            {
                var shot = instance_create(option0.x, option0.y, o17_p3missile);
                shot.damage = p3missileDamage;
            }
            
            if (option1 != -1)
            {
                var shot = instance_create(option1.x, option1.y, o17_p3missile);
                shot.damage = p3missileDamage;
            }
            
            p3missileCount = p3missileCountMax;
        }
    }
    
    if (firingDelay-- <= 0)
    {
        if (type == 0)
        {
            firingDelay = firingDelayMax - 3;
            
            if (option0 != -1)
            {
                option0.offX = -16;
                option0.offY = -32;
                option0.mode = 1;
            }
            
            if (option1 != -1)
            {
                option1.offX = 16;
                option1.offY = -32;
                option1.mode = 1;
            }
            
            if (shotNum++ > 2)
            {
                shotNum = 0;
            }
            else
            {
                scrSfx(sfx_shot17q, 25);
                var shot = instance_create(x - 6, (y + 8) - 12, o17_MainShot);
                shot.sprite_index = s17_p2shot;
                shot.damage = p2shotDamage;
                shot.moveCount = 1;
                shot = instance_create(x + 6, (y + 8) - 12, o17_MainShot);
                shot.sprite_index = s17_p2shot;
                shot.damage = p2shotDamage;
                shot.moveCount = 1;
                
                if (option0 != -1)
                {
                    shot = instance_create(option0.x, option0.y, o17_MainShot);
                    shot.sprite_index = s17_p2shot;
                    shot.damage = p2shotDamage;
                    shot.moveCount = 1;
                }
                
                if (option1 != -1)
                {
                    shot = instance_create(option1.x, option1.y, o17_MainShot);
                    shot.sprite_index = s17_p2shot;
                    shot.damage = p2shotDamage;
                    shot.moveCount = 1;
                }
            }
        }
        else if (type == 1)
        {
            firingDelay = firingDelayMax - 2;
            
            if (shotNum++ > 5)
            {
                shotNum = 0;
            }
            else
            {
                if (specialShotCount > 0)
                    scrSfx(sfx_shot16q, 35);
                else
                    scrSfx(sfx_shot15q, 24);
                
                if (option0 != -1)
                {
                    option0.offX = -8;
                    option0.offY = -16;
                }
                
                if (option1 != -1)
                {
                    option1.offX = 8;
                    option1.offY = -16;
                }
                
                var shot = instance_create(x - 9, (y + 14) - 12, o17_MainShot);
                shot.timeOut = 23;
                shot = instance_create(x - 6, (y + 11) - 12, o17_MainShot);
                shot.timeOut = 23;
                shot = instance_create(x - 3, (y + 9) - 12, o17_MainShot);
                shot.timeOut = 23;
                shot = instance_create(x, (y + 8) - 12, o17_MainShot);
                shot.timeOut = 23;
                shot = instance_create(x + 3, (y + 9) - 12, o17_MainShot);
                shot.timeOut = 23;
                shot = instance_create(x + 6, (y + 11) - 12, o17_MainShot);
                shot.timeOut = 23;
                shot = instance_create(x + 9, (y + 14) - 12, o17_MainShot);
                shot.timeOut = 23;
                
                if (option0 != -1)
                {
                    shot = instance_create(option0.x, option0.y, o17_MainShot);
                    shot.timeOut = 23;
                }
                
                if (option1 != -1)
                {
                    shot = instance_create(option1.x, option1.y, o17_MainShot);
                    shot.timeOut = 23;
                }
            }
        }
        else if (type == 2)
        {
            firingDelay = firingDelayMax;
            
            if (option0 != -1)
            {
                option0.offX = -32;
                option0.offY = 8;
            }
            
            if (option1 != -1)
            {
                option1.offX = 32;
                option1.offY = 8;
            }
            
            if (instance_number(o17_MainShot) < 3)
            {
                if (soundBuffer1 == 0)
                {
                    scrSfx(sfx_laser01q, 25);
                    soundBuffer1 = 20;
                }
                
                var shot = instance_create(x, y - 18, o17_MainShot);
                shot.sprite_index = s17_p3laser;
                shot.damage = p3laserDamage;
                shot.extraDamage = 20;
            }
        }
    }
}
else
{
    firingDelay = 0;
    focusState = 0;
}

var egger = instance_place(x, y, o17_EGG);

if (egger)
{
    o17__Game.egg[o17__Game.eggIndex] = egger.val;
    
    with (o17__Game)
    {
        eggIndex++;
        
        if (eggIndex < 3)
        {
            scrSfx(sfx_collect06, 35);
        }
        else
        {
            var validCombo = false;
            
            if (egg[0] == 1 && egg[1] == 2 && egg[2] == 2)
            {
                scrSfx(sfx_special06, 40);
                multiplier += 1;
                
                if (multiplier > highestMultiplier)
                    highestMultiplier = multiplier;
                
                var str;
                
                if (multiplier == 2)
                    str = scrStringVal("score_x", multiplier);
                else
                    str = "X" + string(multiplier);
                
                scrTextPopup(other.x, other.y - 24, str, 60);
                
                if (multiplier == 10)
                    scrWin(global.GARDEN_WIN);
                
                validCombo = true;
            }
            else if (egg[0] == 1 && egg[1] == 1 && egg[2] == 1)
            {
                scrSfx(sfx_powerup03, 42);
                
                with (o17_Player)
                {
                    if (type == 0)
                    {
                        with (o17_p2orb)
                            instance_destroy();
                        
                        var obj = instance_create(x, y, o17_p2orb);
                        obj.angle = 1.5707963267948966;
                        obj = instance_create(x, y, o17_p2orb);
                        obj.angle = 4.71238898038469;
                    }
                    else if (type == 1)
                    {
                        specialShotCount = 500;
                    }
                    else if (type == 2)
                    {
                        if (p3bombs < 3)
                            p3bombs++;
                    }
                }
                
                validCombo = true;
            }
            else if (egg[0] == 2 && egg[1] == 2 && egg[2] == 2)
            {
                with (o17_Player)
                {
                    if (option0 == -1)
                    {
                        scrSfx(sfx_special05, 42);
                        option0 = instance_create(x - 4, y, o17_Option);
                        option0.pos = -1;
                        
                        if (type == 0)
                        {
                            option0.hp = 12;
                            option0.sprite_index = s17_p2option;
                        }
                        else if (type == 1)
                        {
                            option0.hp = 9;
                        }
                        else if (type == 2)
                        {
                            option0.hp = 6;
                            option0.sprite_index = s17_p3option;
                        }
                    }
                    else if (option1 == -1)
                    {
                        scrSfx(sfx_special05, 42);
                        option1 = instance_create(x + 4, y, o17_Option);
                        option1.pos = 1;
                        
                        if (type == 0)
                        {
                            option1.hp = 12;
                            option1.sprite_index = s17_p2option;
                        }
                        else if (type == 1)
                        {
                            option1.hp = 9;
                        }
                        else if (type == 2)
                        {
                            option1.hp = 6;
                            option1.sprite_index = s17_p3option;
                        }
                    }
                    else
                    {
                        scrSfx(sfx_special05, 41);
                        other.myScore += (100 * other.multiplier);
                    }
                }
                
                validCombo = true;
            }
            else if (egg[0] == 2 && egg[1] == 1 && egg[2] == 1)
            {
                if (oPlayer.type == 0)
                {
                    scrSfx(sfx_saw01, 40, false, false);
                    
                    if (instance_exists(o17_geeCannon))
                    {
                        with (o17_geeCannon)
                        {
                            sfxTrig = false;
                            
                            if (state == 2 && y > ((camera_get_view_y(view_get_camera(0)) + 216) - 32))
                            {
                                state = 0;
                                vspeed = -2;
                            }
                            
                            miscCount = 180;
                        }
                    }
                    else
                    {
                        var enemyNearest = instance_nearest(oPlayer.x, oPlayer.y + 128, o17__Enemy);
                        var tx = oPlayer.x;
                        
                        if (instance_exists(enemyNearest))
                        {
                            if (enemyNearest.y > (camera_get_view_y(view_get_camera(0)) + 16))
                                tx = enemyNearest.x;
                        }
                        
                        if (tx < 64)
                            tx = 64;
                        
                        if (tx > ((camera_get_view_x(view_get_camera(0)) + 384) - 64))
                            tx = (camera_get_view_x(view_get_camera(0)) + 384) - 64;
                        
                        instance_create(tx, camera_get_view_y(view_get_camera(0)) + 216, o17_geeCannon);
                    }
                }
                else if (oPlayer.type == 1)
                {
                    scrSfx(sfx_shatter00, 60, false, false);
                    instance_create(184, 0, o17_geeSweepStart);
                }
                else if (oPlayer.type == 2)
                {
                    scrSfx(sfx_weird00b, 60, false, false);
                    
                    with (oPlayer)
                    {
                        if (x < (camera_get_view_x(view_get_camera(0)) + 184))
                            instance_create(camera_get_view_x(view_get_camera(0)) - 16, (camera_get_view_y(view_get_camera(0)) + 216) - 96, o17_geeUfo);
                        else
                            instance_create(camera_get_view_x(view_get_camera(0)) + 384 + 16, (camera_get_view_y(view_get_camera(0)) + 216) - 96, o17_geeUfo);
                    }
                }
                
                validCombo = true;
            }
            else
            {
                scrSfx(sfx_collect07, 41);
                multiplier = 1;
                egg[0] = 0;
                egg[1] = 0;
                egg[2] = 0;
                eggIndex = 0;
            }
            
            if (validCombo)
            {
                eggCollect[0] = egg[0];
                eggCollect[1] = egg[1];
                eggCollect[2] = egg[2];
                egg[0] = 0;
                egg[1] = 0;
                egg[2] = 0;
                eggIndex = 0;
                alarm[1] = 1;
                eggCollectCount = 10;
            }
        }
    }
    
    with (egger)
        instance_destroy();
}

var death = false;
var enemy = instance_place(x, y, o17__Enemy);

if (verify(enemy))
{
    if (blink == 0 && enemy.visible)
    {
        if (visible && !invincible)
            death = true;
        else if (visible && invincible)
            hits++;
        
        with (enemy)
        {
            nullDeath = true;
            instance_destroy();
        }
    }
}

var obstacle = instance_place(x, y, o17__Obstacle);

if (obstacle)
{
    if (blink == 0 && obstacle.visible)
    {
        if (visible && !invincible)
            death = true;
        else if (visible && invincible)
            hits++;
    }
}

var eshot = instance_place(x, y, o17__EnemyShot);

if (eshot)
{
    if (blink == 0)
    {
        if (visible && !invincible)
            death = true;
        else if (visible && invincible)
            hits++;
        
        with (eshot)
            instance_destroy();
    }
}

if (death)
{
    scrSfx(sfx_explosion06, 80);
    
    for (var i = 0; i < 15; i++)
    {
        var rdir = i * 24;
        var xfx = round(x + lengthdir_x(16, rdir));
        var yfx = round(y + lengthdir_y(16, rdir));
        var fx = scrFX(sFX_ExplosionSmall, 0.2, xfx, yfx);
        fx.direction = rdir;
        fx.speed = 3;
        fx.flickerMode = true;
        fx.flicker = i % 3;
    }
    
    visible = false;
    option0 = -1;
    option1 = -1;
    
    with (o17_Option)
    {
        var d = instance_create(x, y, o17_Debris);
        d.sprite_index = sprite_index;
        instance_destroy();
    }
    
    if (o17__Game.pLives > 0)
    {
        event_user(0);
        
        with (o17__Game)
        {
            if (global.cheatID != 1)
                pLives--;
            
            multiplier = 1;
            egg[0] = 0;
            egg[1] = 0;
            egg[2] = 0;
            eggCollect[0] = 0;
            eggCollect[1] = 0;
            eggCollect[2] = 0;
            eggIndex = 0;
            currEgg = 0;
            eggCollectCount = 0;
        }
    }
    else
    {
        if (instance_exists(o17_BG))
            o17_BG.scrollSpeedAim = 0;
        
        with (o17_EnemyGen)
            instance_destroy();
        
        with (o17_bgGen)
            instance_destroy();
        
        o17__Game.state = -99;
        o17__Game.substate = 0;
        o17__Game.buttonDelay = 120;
        scrSaveGame(0);
    }
}
