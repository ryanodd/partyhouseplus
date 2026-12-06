if (!verify(oGame) || !verify(o37_Game))
    exit;

if (verify(oTextBox))
{
    speed = 0;
    exit;
}

if (!verify(oPlayer))
{
    speed = 0;
    exit;
}

if (o37_Game.state == 1)
{
    speed = 0;
    visible = false;
    exit;
}

if (x < o37_Game.areaX || y < o37_Game.areaY || x > (o37_Game.areaX + o37_Game.areaWidth) || y > (o37_Game.areaY + o37_Game.areaHeight))
{
    speed = 0;
    exit;
}

if (oGame.fadeOut || oGame.fadeIn)
{
    speed = 0;
    exit;
}

visible = true;

if (blink > 0)
    blink -= 1;

if (invincibility > 0)
{
    invincibility -= 1;
    
    if (!planted && !poise)
    {
        if (invincibility == 0)
            speed = 0;
        else if (speed > 0)
            speed -= 0.2;
        else
            speed = 0;
        
        if (!hopper)
        {
            state = 0;
            moveCount = 0;
        }
    }
}

if (invincibility > 0 && !planted)
{
}
else if (state == -1)
{
    speed = 0;
    charging = false;
    
    if (moveCount > 0)
        moveCount -= 1;
    else
        state = 0;
}
else if (state == 0 && type == 2)
{
    speed = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        n = rand(1, 4);
        
        if (n == 1)
            direction = 45;
        else if (n == 2)
            direction = 135;
        else if (n == 3)
            direction = 225;
        else if (n == 4)
            direction = 315;
        
        state = 1;
        moveCount = moveTime;
    }
}
else if (state == 0 && type == 3)
{
}
else if (state == 0 && hopper)
{
    if (speed > 0)
        speed -= 0.2;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        n = rand(2, hopSpeedMax);
        
        if (verify(o37_Game) && scrOnScreenEx(0) && n > 2)
        {
            if (object_index == o37_eDrip)
                scrSfx(o37_Game.soundDripJump, 20);
            else if (object_index == o37_eSpider)
                scrSfx(o37_Game.soundSpiderJump, 20);
            else if (object_index == o37_eSpider2)
                scrSfx(o37_Game.soundSpiderJump, 20);
        }
        
        if (rand(1, 2) == 1 || !instance_exists(o37_Player))
        {
            direction = rand(1, 360);
        }
        else
        {
            direction = point_direction(x, y, o37_Player.x, o37_Player.y);
            direction += randSpace(20);
        }
        
        z = 0.1;
        zVel = n;
        speed = n;
        state = 1;
        moveCount = 60;
    }
}
else if (state == 0)
{
    if (speed > 0)
        speed -= 0.2;
    
    charging = false;
    
    if (charges && canCharge && point_distance(x, y, oPlayer.x, oPlayer.y) < 128)
    {
        if (abs(y - oPlayer.y) < 32)
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundBeetleDash, 45);
            
            if (oPlayer.x < x)
            {
                direction = 180;
                dir = 2;
            }
            else
            {
                direction = 0;
                dir = 3;
            }
            
            state = 1;
            moveCount = chargeTime;
            canCharge = false;
            charging = true;
            alarm[1] = 1;
            image_speed = 0.5;
            exit;
        }
        else if (abs(x - oPlayer.x) < 32)
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundBeetleDash, 45);
            
            if (oPlayer.y < y)
            {
                direction = 90;
                dir = 0;
            }
            else
            {
                direction = 270;
                dir = 1;
            }
            
            state = 1;
            moveCount = chargeTime;
            canCharge = false;
            charging = true;
            alarm[1] = 1;
            image_speed = 0.5;
            exit;
        }
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
        
        if (moveCount == 10)
            canCharge = true;
    }
    else if (planted)
    {
        state = shootType;
        
        if (shootMax > -1)
        {
            if (shootNum >= shootMax)
            {
                disappear = true;
                instance_create(x, y, o37_eFishDisappear);
                instance_destroy();
                exit;
            }
            
            shootNum += 1;
        }
    }
    else if (speed == 0)
    {
        if (crabWalk)
            n = rand(1, 4);
        else
            n = rand(1, 2);
        
        if (n == 1)
        {
            var ty = moveSpeed;
            
            if (oPlayer.y < y)
            {
                direction = 90;
                dir = 0;
                ty = ty * -1;
            }
            else
            {
                direction = 270;
                dir = 1;
            }
            
            if (instance_place(x, y + ty, obj_floor) || instance_place(x, y + ty, o37__Water) || instance_place(x, y + ty, o37__Slope))
            {
                if (rand(1, 2) == 1)
                {
                    if (direction == 270)
                    {
                        direction = 90;
                        dir = 0;
                    }
                    else
                    {
                        direction = 270;
                        dir = 1;
                    }
                }
                else if (oPlayer.x < x)
                {
                    direction = 180;
                    dir = 2;
                }
                else
                {
                    direction = 0;
                    dir = 3;
                }
            }
        }
        
        if (n > 1)
        {
            var tx = moveSpeed;
            
            if (oPlayer.x < x)
            {
                direction = 180;
                dir = 2;
                tx = tx * -1;
            }
            else
            {
                direction = 0;
                dir = 3;
            }
            
            if (instance_place(x + tx, y, obj_floor) || instance_place(x + tx, y, o37__Water) || instance_place(x + tx, y, o37__Slope))
            {
                if (rand(1, 2) == 1)
                {
                    if (direction == 0)
                    {
                        direction = 180;
                        dir = 2;
                    }
                    else
                    {
                        direction = 0;
                        dir = 3;
                    }
                }
                else if (oPlayer.y < y)
                {
                    direction = 90;
                    dir = 0;
                }
                else
                {
                    direction = 270;
                    dir = 1;
                }
            }
        }
        
        state = 1;
        moveCount = moveTime;
        
        if (crabWalk)
        {
            if (type == 1)
            {
                if (sprite_index == s37_eCrabSpit || sprite_index == s37_eCrab)
                    sprite_index = s37_eCrab;
                else
                    sprite_index = s37_eCrab2;
            }
            
            if (direction == 90 || direction == 270)
                moveCount = 20;
        }
    }
}
else if (state == 1 && hopper)
{
    if (speed > 0)
    {
        speed -= 0.1;
    }
    else if (z == 0)
    {
        if (shootType == 12)
        {
            var obj = instance_create(x, y, o37_eWebBall);
            obj.direction = point_direction(x, y, o37_Player.x, o37_Player.y);
            obj.direction += randSpace(30);
            obj.speed = rand(3, 6);
            obj.zVel = -4;
        }
        
        speed = 0;
        state = 0;
        moveCount = rand(40, 80);
    }
}
else if (state == 1)
{
    if (charging)
        speed = chargeSpeed;
    else
        speed = moveSpeed;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (type == 666)
    {
        speed = 1;
        
        if (turnCount < 4)
        {
            speed = 0;
            state = 0;
            turnCount += 1;
        }
        else
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundTickPeek, 20);
            
            speed = 0;
            turnCount = 0;
            state = 666;
            moveCount = 60;
            sprite_index = s37_eTickOpen;
        }
    }
    else
    {
        speed = 0;
        
        if (shootType > 1 && scrDistanceToObject(oPlayer) < shootDist && rand(1, shootChance) == 1)
        {
            state = shootType;
        }
        else if (charging)
        {
            state = -1;
            moveCount = waitTime;
            image_speed = 0.1;
        }
        else
        {
            state = 0;
            moveCount = waitTime;
        }
    }
}
else if (state == 2)
{
    if (direction == 0)
        scrCreateBullet(o37__EnemyShot, x + 16, y, direction, -1, -1, 2);
    else if (direction == 90)
        scrCreateBullet(o37__EnemyShot, x, y - 16, direction, -1, -1, 2);
    else if (direction == 180)
        scrCreateBullet(o37__EnemyShot, x - 16, y, direction, -1, -1, 2);
    else if (direction == 270)
        scrCreateBullet(o37__EnemyShot, x, y + 16, direction, -1, -1, 2);
    
    state = 21;
    moveCount = 20;
}
else if (state == 21)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        if (direction == 0)
            scrCreateBullet(o37__EnemyShot, x + 16, y, direction, -1, -1, 2);
        else if (direction == 90)
            scrCreateBullet(o37__EnemyShot, x, y - 16, direction, -1, -1, 2);
        else if (direction == 180)
            scrCreateBullet(o37__EnemyShot, x - 16, y, direction, -1, -1, 2);
        else if (direction == 270)
            scrCreateBullet(o37__EnemyShot, x, y + 16, direction, -1, -1, 2);
        
        state = 22;
        moveCount = 20;
    }
}
else if (state == 22)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        if (direction == 0)
            scrCreateBullet(o37__EnemyShot, x + 16, y, direction, -1, -1, 2);
        else if (direction == 90)
            scrCreateBullet(o37__EnemyShot, x, y - 16, direction, -1, -1, 2);
        else if (direction == 180)
            scrCreateBullet(o37__EnemyShot, x - 16, y, direction, -1, -1, 2);
        else if (direction == 270)
            scrCreateBullet(o37__EnemyShot, x, y + 16, direction, -1, -1, 2);
        
        state = 0;
        moveCount = rand(waitTime, waitTime * 2);
    }
}
else if (state == 3)
{
    scrCreateBullet(o37_eShotPuff, x + 16, y, 0, -1, -1, 3);
    scrCreateBullet(o37_eShotPuff, x, y - 16, 90, -1, -1, 3);
    scrCreateBullet(o37_eShotPuff, x - 16, y, 180, -1, -1, 3);
    scrCreateBullet(o37_eShotPuff, x, y + 16, 270, -1, -1, 3);
    state = 0;
    moveCount = rand(waitTime, waitTime * 2);
}
else if (state == 4)
{
    if (verify(o37_Game))
        scrSfx(o37_Game.soundCrabShoot, 45);
    
    if (sprite_index == s37_eCrab || sprite_index == s37_eCrabSpit)
        sprite_index = s37_eCrabSpit;
    else
        sprite_index = s37_eCrab2Spit;
    
    scrCreateBullet(o37_eShotBub, x, y + 16, 270, -1, -1, 3);
    state = 0;
    moveCount = rand(waitTime, waitTime * 2);
}
else if (state == 5)
{
    if (verify(o37_Game))
        scrSfx(o37_Game.soundBossBorlgShoot, 45);
    
    scrCreateBullet(o37_eShotElec, x - 16, y, 270, -1, -1, 2);
    scrCreateBullet(o37_eShotElec, x + 16, y, 270, -1, -1, 2);
    state = 51;
    moveCount = 20;
}
else if (state == 51)
{
    scrCreateBullet(o37_eShotElec, x - 16, y, 270, -1, -1, 2);
    scrCreateBullet(o37_eShotElec, x + 16, y, 270, -1, -1, 2);
    state = 52;
    moveCount = 20;
}
else if (state == 52)
{
    if (rand(1, 2) == 1 || !verify(o37_Player))
    {
        scrCreateBullet(o37_eShotElec, x - 16, y, 270, -1, -1, 2);
    }
    else
    {
        var obj = instance_create(x, y, o37_Bomb);
        obj.direction = point_direction(x, y, o37_Player.x, o37_Player.y);
        obj.direction += randSpace(20);
        obj.speed = rand(2, 6);
        obj.zVel = -4;
        obj.playSound = true;
    }
    
    if (rand(1, 2) == 1 || !verify(o37_Player))
    {
        scrCreateBullet(o37_eShotElec, x + 16, y, 270, -1, -1, 2);
    }
    else
    {
        var obj = instance_create(x, y, o37_Bomb);
        obj.direction = point_direction(x, y, o37_Player.x, o37_Player.y);
        obj.direction += randSpace(20);
        obj.speed = rand(2, 6);
        obj.zVel = -4;
        obj.playSound = true;
    }
    
    state = 0;
    moveCount = rand(waitTime, waitTime * 2);
}
else if (state == 6)
{
    if (verify(o37_Game))
        scrSfx(o37_Game.soundBomberToss, 40);
    
    for (var i = 0; i < 3; i++)
    {
        var obj = instance_create(x, y, o37_Bomb);
        obj.direction = point_direction(x, y, o37_Player.x, o37_Player.y);
        obj.direction += randSpace(20);
        obj.speed = rand(2, 4);
        obj.zVel = -4;
        obj.playSound = true;
    }
    
    state = 0;
    moveCount = rand(waitTime, waitTime * 2);
}
else if (state == 7)
{
    if (verify(o37_Game))
        scrSfx(o37_Game.soundBossBorlgShoot, 45);
    
    scrCreateBullet(o37_eShotElec, x, y, 0, -1, -1, 3);
    state = 0;
    moveCount = rand(waitTime, waitTime * 2);
}
else if (state == 8)
{
    if (instance_number(o37_eWorm) < 16)
    {
        instance_create(x, y, o37_eWorm);
        instance_create(x, y, o37_eWorm);
        instance_create(x, y, o37_eWorm);
    }
    
    state = 0;
    moveCount = rand(waitTime, waitTime * 2);
}
else if (state == 9)
{
    if (scrOnScreenEx(0))
    {
        if (verify(o37_Game))
            scrSfx(o37_Game.soundFishShoot[scrChoose(0, 1, 2, 3)], 45);
        
        scrCreateBullet(o37_eShotBub2, x, y, -1, oPlayer.x, oPlayer.y, 2);
    }
    
    sprite_index = s37_eFishSpit;
    alarm[10] = 60;
    state = 91;
    moveCount = 20;
}
else if (state == 91)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        if (scrOnScreenEx(0))
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundFishShoot[scrChoose(0, 1, 2, 3)], 45);
            
            scrCreateBullet(o37_eShotBub2, x, y, -1, oPlayer.x, oPlayer.y, 2);
        }
        
        state = 92;
        moveCount = 20;
    }
}
else if (state == 92)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        if (scrOnScreenEx(0))
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundFishShoot[scrChoose(0, 1, 2, 3)], 45);
            
            scrCreateBullet(o37_eShotBub2, x, y, -1, oPlayer.x, oPlayer.y, 2);
        }
        
        state = 93;
        moveCount = 20;
    }
}
else if (state == 93)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        if (scrOnScreenEx(0))
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundFishShoot[scrChoose(0, 1, 2, 3)], 45);
            
            scrCreateBullet(o37_eShotBub2, x, y, -1, oPlayer.x, oPlayer.y, 2);
        }
        
        state = 0;
        moveCount = rand(waitTime, waitTime * 2);
    }
}
else if (state == 10)
{
    if (verify(o37_Game))
        scrSfx(o37_Game.soundPlantSeed, 40);
    
    for (var i = 0; i < 3; i++)
    {
        var obj = instance_create(x, y, o37_eSeed);
        obj.direction = point_direction(x, y, o37_Player.x, o37_Player.y);
        obj.direction += randSpace(30);
        obj.speed = rand(3, 6);
        obj.zVel = -4;
    }
    
    state = 11;
    moveCount = 60;
}
else if (state == 11)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        for (var i = 0; i < 3; i++)
        {
            var obj = instance_create(x, y, o37_eSeed);
            obj.direction = point_direction(x, y, o37_Player.x, o37_Player.y);
            obj.direction += randSpace(30);
            obj.speed = rand(3, 6);
            obj.zVel = -4;
        }
    }
    
    state = 0;
    moveCount = rand(waitTime, waitTime * 2);
}
else if (state == 12)
{
    var obj = instance_create(x, y, o37_eWebBall);
    obj.direction = point_direction(x, y, o37_Player.x, o37_Player.y);
    obj.direction += randSpace(30);
    obj.speed = rand(3, 6);
    obj.zVel = -4;
    state = 0;
    moveCount = rand(waitTime, waitTime * 2);
}
else if (state == 13)
{
    n = rand(1, 10);
    
    if (n == 1)
    {
        if (verify(o37_Game))
            scrSfx(o37_Game.soundFishShoot[rand(0, 3)], 45);
        
        scrCreateBullet(o37_eShotBub2, x, y, -1, oPlayer.x, oPlayer.y, 2);
        state = 14;
        moveCount = 60;
    }
    else if (n == 2)
    {
        if (verify(o37_Game))
            scrSfx(o37_Game.soundBossBorlgShoot, 45);
        
        scrCreateBullet(o37_eShotElec, x, y, 0, -1, -1, 3);
        state = 14;
        moveCount = 60;
    }
    else if (n == 3)
    {
        if (verify(o37_Game))
            scrSfx(o37_Game.soundEnemyExplode, 45);
        
        scrCreateBullet(o37__EnemyShot, x + 16, y, direction, -1, -1, 2);
        scrCreateBullet(o37__EnemyShot, x, y - 16, direction, -1, -1, 2);
        scrCreateBullet(o37__EnemyShot, x - 16, y, direction, -1, -1, 2);
        scrCreateBullet(o37__EnemyShot, x, y + 16, direction, -1, -1, 2);
        state = 0;
        moveCount = rand(waitTime, waitTime * 2);
    }
    else if (n == 4)
    {
        for (var i = 0; i < 4; i++)
        {
            var obj = instance_create(x, y, o37_Bomb);
            obj.direction = point_direction(x, y, o37_Player.x, o37_Player.y);
            obj.direction += randSpace(20);
            obj.speed = rand(2, 5);
            obj.zVel = -4;
        }
        
        state = 0;
        moveCount = rand(waitTime, waitTime * 2);
    }
    else if (n == 5)
    {
        if (instance_number(o37_eWorm) < 16)
        {
            instance_create(x, y, o37_eWorm);
            instance_create(x, y, o37_eWorm);
            instance_create(x, y, o37_eWorm);
        }
        
        state = 0;
        moveCount = rand(waitTime, waitTime * 2);
    }
}
else if (state == 14)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (n == 1)
    {
        if (verify(o37_Game))
            scrSfx(o37_Game.soundFishShoot[rand(0, 3)], 45);
        
        scrCreateBullet(o37_eShotBub2, x, y, -1, oPlayer.x, oPlayer.y, 2);
        state = 15;
        moveCount = 60;
    }
    else if (n == 2)
    {
        scrCreateBullet(o37_eShotElec, x, y, 0, -1, -1, 3);
        state = 15;
        moveCount = 60;
    }
}
else if (state == 15)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (n == 1)
    {
        if (verify(o37_Game))
            scrSfx(o37_Game.soundFishShoot[rand(0, 3)], 45);
        
        scrCreateBullet(o37_eShotBub2, x, y, -1, oPlayer.x, oPlayer.y, 2);
    }
    else if (n == 2)
    {
        scrCreateBullet(o37_eShotElec, x, y, 0, -1, -1, 3);
    }
    
    state = 0;
    moveCount = rand(waitTime, waitTime * 2);
}
else if (state == 666)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        sprite_index = s37_eTick;
        state = 0;
    }
}

if (hopper)
{
    z += zVel;
    
    if (z <= 0)
        z = 0;
    
    if (z > 0 && zVel > -4)
        zVel -= 0.25;
}

if (!flying)
{
    if (instance_place(x + hspeed, y, obj_floor) || instance_place(x + hspeed, y, o37__Water) || instance_place(x + hspeed, y, o37__Slope))
    {
        speed = 0;
        
        if (charging)
        {
            state = -1;
            charging = false;
            moveCount = waitTime;
            image_speed = 0.1;
        }
        else if (!hopper)
        {
            state = 0;
            moveCount = 20;
        }
    }
    
    if (instance_place(x, y + vspeed, obj_floor) || instance_place(x, y + vspeed, o37__Water) || instance_place(x, y + vspeed, o37__Slope))
    {
        speed = 0;
        
        if (charging)
        {
            state = -1;
            charging = false;
            moveCount = waitTime;
            image_speed = 0.1;
        }
        else if (!hopper)
        {
            state = 0;
            moveCount = 20;
        }
    }
}

if ((x + hspeed) < (o37_Game.areaX + (sprite_width / 2)) || (x + hspeed) > ((o37_Game.areaX + o37_Game.areaWidth) - (sprite_width / 2)) || (y + vspeed) < (o37_Game.areaY + (sprite_height / 2)) || (y + vspeed) > ((o37_Game.areaY + o37_Game.areaHeight) - (sprite_height / 2)))
{
    speed = 0;
    state = 0;
    charging = false;
    moveCount = 20;
}
