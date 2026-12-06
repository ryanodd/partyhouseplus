if (!instance_exists(o48_Game))
{
    instance_destroy();
    exit;
}

if (disabled)
    exit;

if (xPos != o48_Game.pX || yPos != o48_Game.pY)
    exit;

event_inherited();

if (pauseTimer)
    pauseTimer--;

baitOnScreen = -4;

with (o48_Bait)
    other.baitOnScreen = id;

if (baitOnScreen != baitOnScreenPrev && baitOnScreen != -4 && instance_number(o48_Bait) == 1)
    scrFX(s48_Alert, 0.1, x, y - 32);

baitOnScreenPrev = baitOnScreen;

if (eating)
{
    deltaX = 0;
    deltaY = 0;
    var baitEaten = instance_place(x, y, o48_Bait);
    
    if (instance_exists(baitEaten))
        baitEaten.timer++;
    else
        eating = false;
}
else if ((behavior == o48_Game.BEHAVIOR_PATROL || behavior == o48_Game.BEHAVIOR_PATROL_SHOOT) && !instance_exists(baitOnScreen))
{
    if (state == 0)
    {
        moveDirection = scrChoose(UP, RIGHT, DOWN, LEFT);
        
        repeat (4)
        {
            var pathBlocked = false;
            
            if (moveDirection == UP && instance_place(x, y - 16, oJTopDown_Wall))
                pathBlocked = true;
            
            if (moveDirection == DOWN && instance_place(x, y + 16, oJTopDown_Wall))
                pathBlocked = true;
            
            if (moveDirection == LEFT && instance_place(x - 16, y, oJTopDown_Wall))
                pathBlocked = true;
            
            if (moveDirection == RIGHT && instance_place(x + 16, y, oJTopDown_Wall))
                pathBlocked = true;
            
            if (pathBlocked)
            {
                moveDirection += 2;
                
                if (moveDirection > 8)
                    moveDirection -= 8;
            }
            else
            {
                break;
            }
        }
        
        state = 1;
    }
    
    if (state == 1)
    {
        if (!pauseTimer)
            scrJTopDown_Accelerate(id, moveDirection, 0.1, 0, moveSpeed);
        
        if (moveDirection == LEFT || moveDirection == RIGHT)
            deltaY = 0;
        
        if (moveDirection == UP || moveDirection == DOWN)
            deltaX = 0;
        
        timer++;
        var qX = x;
        var qY = y;
        var halfSize = ((bboxRight() - bbox_left) + 1) / 2;
        
        if (moveDirection == LEFT || moveDirection == RIGHT)
            qX = (true_round((x - halfSize) / 16) * 16) + halfSize;
        
        if (moveDirection == UP || moveDirection == DOWN)
            qY = (true_round((y - halfSize) / 16) * 16) + halfSize;
        
        if (timer >= 100 && abs(x - qX) <= moveSpeed && abs(y - qY) <= moveSpeed)
        {
            timer = 0;
            state = 2;
            x = qX;
            aX = x;
            y = qY;
            aY = y;
        }
        
        if (hitLeft && deltaX < 0)
            moveDirection = RIGHT;
        
        if (hitRight && deltaX > 0)
            moveDirection = LEFT;
        
        if (hitTop && deltaY < 0)
            moveDirection = DOWN;
        
        if (hitBottom && deltaY > 0)
            moveDirection = UP;
    }
    
    if (state >= 2)
    {
        if (timer == 0)
        {
            deltaX = 0;
            deltaY = 0;
        }
        
        timer++;
        
        if (timer >= 100)
        {
            timer = 0;
            state = 0;
        }
        
        if (behavior == o48_Game.BEHAVIOR_PATROL_SHOOT && !pauseTimer)
        {
            if (timer == 32)
            {
                scrSfx(o48_Game.soundEnemyShot, 10);
                
                if (instance_exists(o48_Spaceman))
                {
                    var targetX = o48_Spaceman.x;
                    var targetY = o48_Spaceman.y - 8;
                    moveDirection = scrJTopDown_AimAt(id, targetX, targetY, 1);
                }
                
                if (!shoot4Way)
                {
                    scr48_Shoot(moveDirection);
                }
                else
                {
                    scr48_Shoot(UP);
                    scr48_Shoot(LEFT);
                    scr48_Shoot(RIGHT);
                    scr48_Shoot(DOWN);
                }
            }
        }
    }
    
    faceDirection = moveDirection;
}
else if (behavior == o48_Game.BEHAVIOR_CHASE || behavior == o48_Game.BEHAVIOR_CHASE_SHOOT || instance_exists(baitOnScreen))
{
    if (collision_rectangle(bbox_left + 4, bbox_top + 4, bbox_right - 4, bbox_bottom - 4, baitOnScreen, 0, 1))
    {
        eating = true;
        exit;
    }
    
    if (state == 0 || state == 2 || state == 4)
    {
        if (timer == 0)
        {
            deltaX = 0;
            deltaY = 0;
        }
        
        var targetX, targetY;
        
        if (instance_exists(baitOnScreen))
        {
            targetX = baitOnScreen.x + 8;
            targetY = baitOnScreen.y + 8;
            moveDirection = scrJTopDown_AimAt(id, targetX, targetY, 1);
        }
        else if (instance_exists(o48_Spaceman))
        {
            targetX = o48_Spaceman.x;
            targetY = o48_Spaceman.y - 8;
            moveDirection = scrJTopDown_AimAt(id, targetX, targetY, 1);
        }
        else
        {
            targetX = scrIRandomRange(LEFT_BOUNDARY, RIGHT_BOUNDARY);
            targetY = scrIRandomRange(TOP_BOUNDARY, BOTTOM_BOUNDARY);
        }
        
        var oldDirection = moveDirection;
        
        if (moveDirection == UP && instance_place(x, y - 16, oJTopDown_Wall))
        {
            if (x < targetX)
                moveDirection = RIGHT;
            else
                moveDirection = LEFT;
        }
        else if (moveDirection == DOWN && instance_place(x, y + 16, oJTopDown_Wall))
        {
            if (x < targetX)
                moveDirection = RIGHT;
            else
                moveDirection = LEFT;
        }
        else if (moveDirection == LEFT && instance_place(x - 16, y, oJTopDown_Wall))
        {
            if (y < targetY)
                moveDirection = DOWN;
            else
                moveDirection = UP;
        }
        else if (moveDirection == RIGHT && instance_place(x + 16, y, oJTopDown_Wall))
        {
            if (y < targetY)
                moveDirection = DOWN;
            else
                moveDirection = UP;
        }
        
        if (moveDirection != oldDirection && scrIRandomRange(1, 2) == 1)
        {
            do
                moveDirection = scrChoose(UP, DOWN, LEFT, RIGHT);
            until (moveDirection != oldDirection);
        }
        
        state++;
    }
    
    if (state == 1 || state == 3 || state == 5)
    {
        if (!pauseTimer)
            scrJTopDown_Accelerate(id, moveDirection, 0.1, 0, moveSpeed);
        
        if (moveDirection == LEFT || moveDirection == RIGHT)
            deltaY = 0;
        
        if (moveDirection == UP || moveDirection == DOWN)
            deltaX = 0;
        
        timer++;
        var qX = x;
        var qY = y;
        var halfSize = ((bboxRight() - bbox_left) + 1) / 2;
        
        if (moveDirection == LEFT || moveDirection == RIGHT)
            qX = (true_round((x - halfSize) / 16) * 16) + halfSize;
        
        if (moveDirection == UP || moveDirection == DOWN)
            qY = (true_round((y - halfSize) / 16) * 16) + halfSize;
        
        if (timer >= 50 && abs(x - qX) <= moveSpeed && abs(y - qY) <= moveSpeed)
        {
            timer = 0;
            state++;
            x = qX;
            aX = x;
            y = qY;
            aY = y;
        }
        
        if (hitLeft && deltaX < 0)
        {
            timer = 0;
            state++;
        }
        
        if (hitRight && deltaX > 0)
        {
            timer = 0;
            state++;
        }
        
        if (hitTop && deltaY < 0)
        {
            timer = 0;
            state++;
        }
        
        if (hitBottom && deltaY > 0)
        {
            timer = 0;
            state++;
        }
    }
    
    if (state >= 6)
    {
        timer++;
        
        if (timer == 0)
        {
            deltaX = 0;
            deltaY = 0;
        }
        
        if (timer >= 40)
        {
            timer = 0;
            state = 0;
        }
        
        if (behavior == o48_Game.BEHAVIOR_CHASE_SHOOT && !instance_exists(baitOnScreen) && !pauseTimer)
        {
            if (timer == 32)
            {
                scrSfx(o48_Game.soundEnemyShot, 10);
                
                if (instance_exists(o48_Spaceman))
                {
                    var targetX = o48_Spaceman.x;
                    var targetY = o48_Spaceman.y - 8;
                    moveDirection = scrJTopDown_AimAt(id, targetX, targetY, 1);
                }
                
                if (!shoot4Way)
                {
                    scr48_Shoot(moveDirection);
                }
                else
                {
                    scr48_Shoot(UP);
                    scr48_Shoot(LEFT);
                    scr48_Shoot(RIGHT);
                    scr48_Shoot(DOWN);
                }
            }
        }
    }
    
    faceDirection = moveDirection;
}
else if ((behavior == o48_Game.BEHAVIOR_RUN || behavior == o48_Game.BEHAVIOR_RUN_SHOOT) && !instance_exists(baitOnScreen))
{
    if (state == 0)
    {
        var targetX, targetY;
        
        if (instance_exists(o48_Spaceman))
        {
            targetX = o48_Spaceman.x;
            targetY = o48_Spaceman.y - 8;
            faceDirection = scrJTopDown_AimAt(id, targetX, targetY, 1);
        }
        
        if (instance_exists(o48_Spaceman))
        {
            targetX = o48_Spaceman.x;
            targetY = o48_Spaceman.y - 8;
            targetX += scrChoose(-32, 0, 32);
            targetY += scrChoose(-32, 0, 32);
            moveDirection = scrJTopDown_AimAt(o48_Spaceman, x, y, 1);
        }
        else
        {
            targetX = x + scrChoose(-64, -32, 0, 32, 64);
            targetY = y + scrChoose(-64, -32, 0, 32, 64);
        }
        
        if (moveDirection == UP && instance_place(x, y - 16, oJTopDown_Wall))
        {
            if (x < targetX)
                moveDirection = LEFT;
            else
                moveDirection = RIGHT;
        }
        else if (moveDirection == DOWN && instance_place(x, y + 16, oJTopDown_Wall))
        {
            if (x < targetX)
                moveDirection = LEFT;
            else
                moveDirection = RIGHT;
        }
        else if (moveDirection == LEFT && instance_place(x - 16, y, oJTopDown_Wall))
        {
            if (y < targetY)
                moveDirection = UP;
            else
                moveDirection = DOWN;
        }
        else if (moveDirection == RIGHT && instance_place(x + 16, y, oJTopDown_Wall))
        {
            if (y < targetY)
                moveDirection = UP;
            else
                moveDirection = DOWN;
        }
        
        state++;
    }
    
    if (state == 1)
    {
        scrJTopDown_Accelerate(id, moveDirection, 0.1, 0, moveSpeed);
        
        if (moveDirection == LEFT || moveDirection == RIGHT)
            deltaY = 0;
        
        if (moveDirection == UP || moveDirection == DOWN)
            deltaX = 0;
        
        timer++;
        var qX = x;
        var qY = y;
        var halfSize = ((bboxRight() - bbox_left) + 1) / 2;
        
        if (moveDirection == LEFT || moveDirection == RIGHT)
            qX = (true_round((x - halfSize) / 16) * 16) + halfSize;
        
        if (moveDirection == UP || moveDirection == DOWN)
            qY = (true_round((y - halfSize) / 16) * 16) + halfSize;
        
        if (timer >= 50 && abs(x - qX) <= moveSpeed && abs(y - qY) <= moveSpeed)
        {
            timer = 0;
            state++;
            x = qX;
            aX = x;
            y = qY;
            aY = y;
        }
        
        if (hitLeft)
            moveDirection = RIGHT;
        
        if (hitRight)
            moveDirection = LEFT;
        
        if (hitTop)
            moveDirection = DOWN;
        
        if (hitBottom)
            moveDirection = UP;
    }
    
    if (state >= 2)
    {
        timer++;
        
        if (timer == 0)
        {
            deltaX = 0;
            deltaY = 0;
        }
        
        if (timer >= 40)
        {
            timer = 0;
            state = 0;
        }
        
        if (behavior == o48_Game.BEHAVIOR_RUN_SHOOT && !pauseTimer)
        {
            if (timer == 32)
            {
                scrSfx(o48_Game.soundEnemyShot, 10);
                
                if (instance_exists(o48_Spaceman))
                {
                    var targetX = o48_Spaceman.x;
                    var targetY = o48_Spaceman.y - 8;
                    faceDirection = scrJTopDown_AimAt(id, targetX, targetY, 1);
                }
                
                if (!shoot4Way)
                {
                    scr48_Shoot(faceDirection);
                }
                else
                {
                    scr48_Shoot(UP);
                    scr48_Shoot(LEFT);
                    scr48_Shoot(RIGHT);
                    scr48_Shoot(DOWN);
                }
            }
        }
    }
    
    if (behavior != o48_Game.BEHAVIOR_RUN_SHOOT)
        faceDirection = moveDirection;
}
else if ((behavior == o48_Game.BEHAVIOR_STAND || behavior == o48_Game.BEHAVIOR_STAND_SHOOT || behavior == o48_Game.BEHAVIOR_STAND_EXCITABLE) && !instance_exists(baitOnScreen))
{
    if (state == 0)
    {
        if (instance_exists(o48_Spaceman))
        {
            var targetX = o48_Spaceman.x;
            var targetY = o48_Spaceman.y - 8;
            faceDirection = scrJTopDown_AimAt(id, targetX, targetY, 1);
        }
        
        state++;
    }
    
    if (state >= 1)
    {
        timer++;
        
        if (timer >= 120)
        {
            timer = 0;
            state = 0;
        }
        
        if (behavior == o48_Game.BEHAVIOR_STAND_SHOOT && !pauseTimer)
        {
            if (timer == 32)
            {
                scrSfx(o48_Game.soundEnemyShot, 10);
                
                if (instance_exists(o48_Spaceman))
                {
                    var targetX = o48_Spaceman.x;
                    var targetY = o48_Spaceman.y - 8;
                    faceDirection = scrJTopDown_AimAt(id, targetX, targetY, 1);
                }
                
                if (!shoot4Way)
                {
                    scr48_Shoot(faceDirection);
                }
                else
                {
                    scr48_Shoot(UP);
                    scr48_Shoot(LEFT);
                    scr48_Shoot(RIGHT);
                    scr48_Shoot(DOWN);
                }
            }
        }
    }
}

var rang = instance_place(x, y, o48_Boomerang);

if (instance_exists(rang))
{
    if (!hurtTimer && !invincible)
    {
        hp--;
        hurtTimer = 24;
        
        if (hp > 0)
        {
            with (o48_Game)
                scrSfx(soundEnemyHit, 45);
        }
        
        if (!heavy)
        {
            var knockBackDirection;
            
            if (rang.xSpeed > 0)
                knockBackDirection = RIGHT;
            
            if (rang.xSpeed < 0)
                knockBackDirection = LEFT;
            
            if (rang.ySpeed > 0)
                knockBackDirection = DOWN;
            
            if (rang.ySpeed < 0)
                knockBackDirection = UP;
            
            if (rang.xSpeed != 0 || rang.ySpeed != 0)
                scrJTopDown_Accelerate(id, knockBackDirection, 1.6, 0, 1.6);
        }
    }
    else if (invincible)
    {
        with (o48_Game)
            scrSfx(soundDeflect, 65);
        
        invincibleTimer = 32;
    }
    
    with (rang)
    {
        canGrab = false;
        
        if (!returning)
        {
            scrFX(s48_EnemyDieSmall, 0.3, x, y);
            returning = true;
            xSpeed = 0;
            ySpeed = 0;
        }
    }
}

var nail = instance_place(x, y, o48_Nail);

if (instance_exists(nail))
{
    if (!hurtTimer && !invincible)
    {
        hp -= 2;
        hurtTimer = 24;
        
        if (hp > 0)
        {
            with (o48_Game)
                scrSfx(soundEnemyHit, 45);
        }
        
        if (!heavy)
        {
            var knockBackDirection;
            
            if (nail.xSpeed > 0)
                knockBackDirection = RIGHT;
            
            if (nail.xSpeed < 0)
                knockBackDirection = LEFT;
            
            if (nail.ySpeed > 0)
                knockBackDirection = DOWN;
            
            if (nail.ySpeed < 0)
                knockBackDirection = UP;
            
            scrJTopDown_Accelerate(id, knockBackDirection, 1.6, 0, 1.6);
        }
    }
    else if (invincible)
    {
        with (o48_Game)
            scrSfx(soundDeflect, 65);
        
        invincibleTimer = 32;
    }
    
    with (nail)
    {
        scrFX(s48_EnemyDieSmall, 0.3, x, y);
        instance_destroy();
    }
}

var explosion = instance_place(x, y, o48_Explosion);

if (instance_exists(explosion) && !hurtTimer)
{
    if (!invincible)
    {
        hp -= 5;
        hurtTimer = 24;
    }
    else if (invincible)
    {
        invincibleTimer = 32;
    }
}

var shards = instance_place(x, y, o48_CrystalShards);

if (instance_exists(shards) && !hurtTimer)
{
    hp -= shards.damage;
    hurtTimer = 24;
    
    with (shards)
        instance_destroy();
}

var haz = collision_rectangle(bbox_left, bbox_bottom - 16, bbox_right, bbox_bottom, o48_Hazard, 0, 1);

if (instance_exists(haz) && !hurtTimer && !invincible && !flying)
{
    hp--;
    hurtTimer = 24;
    
    if (hp > 0)
    {
        with (o48_Game)
            scrSfx(soundEnemyHit, 45);
    }
}

var beam = instance_place(x, y, o48_ShrinkBeam);

if (instance_exists(beam))
{
    if (!hurtTimer && !invincible && object_index != o48_EnemyShrunk)
    {
        hp--;
        hurtTimer = 24;
        
        if (hp > 0)
        {
            with (o48_Game)
                scrSfx(soundEnemyHit, 45);
        }
        
        if (!heavy)
        {
            var knockBackDirection;
            
            if (beam.xSpeed > 0)
                knockBackDirection = RIGHT;
            
            if (beam.xSpeed < 0)
                knockBackDirection = LEFT;
            
            if (beam.ySpeed > 0)
                knockBackDirection = DOWN;
            
            if (beam.ySpeed < 0)
                knockBackDirection = UP;
            
            scrJTopDown_Accelerate(id, knockBackDirection, 1, 0, 1.6);
        }
        
        with (beam)
        {
            scrFX(s48_EnemyDieSmall, 0.3, x, y);
            instance_destroy();
        }
        
        if (hp == 0)
        {
            shrunk = true;
            
            with (o48_Game)
                scrSfx(soundShrunkDown, 65);
            
            var qX = (round(x / 16) * 16) + scrChoose(-8, 8);
            var qY = (round(y / 16) * 16) + 8;
            var newEnemy = instance_create(qX, qY, o48_EnemyShrunk);
            
            with (newEnemy)
            {
                xPos = o48_Game.pX;
                yPos = o48_Game.pY;
                resource = o48_Game.rarityRes[o48_Game.RARE];
                
                if (other.object_index == o48_ArmoredEnemy)
                {
                    var faceAngle = 45 * (other.faceDirection - 1);
                    
                    while (instance_place(x, y, o48__Obstacle) || instance_place(x, y, o48_ArmoredEnemy))
                    {
                        x += dcos(faceAngle);
                        y -= dsin(faceAngle);
                        aX = x;
                        aY = y;
                    }
                }
                
                pSpriteIndex = other.sprite_index;
                pResource = other.resource;
                pBehavior = other.behavior;
                pDeathEvent = other.deathEvent;
                oHP = 3;
                pMoveSpeed = other.moveSpeed;
                pDamage = other.damage;
                pShootDistance = other.shootDistance;
                pShoot4Way = other.shoot4Way;
                pFlying = other.flying;
            }
            
            resource = -1;
            deathEvent = o48_Game.DEATH_NONE;
        }
    }
    else if (invincible)
    {
        with (o48_Game)
            scrSfx(soundDeflect, 65);
        
        beam.xSpeed *= -1;
        beam.ySpeed *= -1;
        beam.hasBounced = true;
        invincibleTimer = 32;
    }
}

if (hurtTimer && behavior == o48_Game.BEHAVIOR_STAND_EXCITABLE)
    behavior = o48_Game.BEHAVIOR_CHASE;

if (hp <= 0)
{
    scrSfx(o48_Game.soundEnemyDie, 65);
    scrFX(s48_EnemyDie, 0.3, x, y);
    var qX, qY;
    
    if (deathEvent == o48_Game.DEATH_HAZARD)
    {
        qX = scrQuantize(x, 16);
        qY = scrQuantize(y, 16);
        haz = instance_create(qX - 16, qY - 16, o48_Hazard);
        haz.temporary = true;
        haz.xPos = o48_Game.pX;
        haz.yPos = o48_Game.pY;
        haz.destroy_if_overlapping();
        haz = instance_create(qX - 16, qY, o48_Hazard);
        haz.temporary = true;
        haz.xPos = o48_Game.pX;
        haz.yPos = o48_Game.pY;
        haz.destroy_if_overlapping();
        haz = instance_create(qX, qY - 16, o48_Hazard);
        haz.temporary = true;
        haz.xPos = o48_Game.pX;
        haz.yPos = o48_Game.pY;
        haz.destroy_if_overlapping();
        haz = instance_create(qX, qY, o48_Hazard);
        haz.temporary = true;
        haz.xPos = o48_Game.pX;
        haz.yPos = o48_Game.pY;
        haz.destroy_if_overlapping();
    }
    
    if (deathEvent == o48_Game.DEATH_EXPLODE)
    {
        scrSfx(o48_Game.soundExplode, 70);
        qX = scrQuantize(x, 16);
        qY = scrQuantize(y, 16);
        var i = qX - 24;
        
        while (i <= (qX + 24))
        {
            var j = qY - 24;
            
            while (j <= (qY + 24))
            {
                instance_create(i, j, o48_Explosion);
                j += 16;
            }
            
            i += 16;
        }
    }
    
    var dropXShift;
    
    if (object_index != o48_EnemyShrunk)
    {
        qX = scrQuantize(x, 16);
        dropXShift = scrIRandomRange(-1, 0);
        qY = scrQuantize(y, 16);
    }
    else
    {
        qX = scrQuantize(x - 8, 16);
        dropXShift = 0;
        qY = scrQuantize(y - 8, 16);
    }
    
    if (resource != -1)
    {
        var res = instance_create(qX + (dropXShift * 16), qY, o48_Resource);
        res.image_index = resource;
        res.xPos = o48_Game.pX;
        res.yPos = o48_Game.pY;
        
        if (object_index == o48_Fly)
        {
            if (dropXShift == -1)
                dropXShift = 0;
            else
                dropXShift = -1;
            
            res = instance_create(qX + (dropXShift * 16), qY, o48_Resource);
            res.image_index = resource;
            res.xPos = o48_Game.pX;
            res.yPos = o48_Game.pY;
        }
    }
    else if (object_index != o48_EnemyShrunk && object_index != o48_ArmoredEnemy && !shrunk)
    {
        var bait = instance_create(qX + (dropXShift * 16) + 8, qY + 8, o48_Bait);
    }
    
    instance_destroy();
}
