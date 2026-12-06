if (!instance_exists(o09__Game))
{
    speed = 0;
    exit;
}

var _xv = camera_get_view_x(view_get_camera(0));
var _yv = -999;

if (yLandOffset > 0)
    yLandOffset--;

if (x > (_xv - 16) && x < (_xv + 384 + 16))
{
    if (_yv == -999)
        _yv = camera_get_view_y(view_get_camera(0));
    
    if (y > _yv && y < (_yv + 216))
        o09__Game.killCountBackup = 0;
}

if (state >= 0)
{
    if (_yv == -999)
        _yv = camera_get_view_y(view_get_camera(0));
    
    var _sprWidHalf = sprite_width / 2;
    
    if (x > (_xv - _sprWidHalf) && x < (_xv + 384 + _sprWidHalf) && y > _yv && y < (_yv + 216))
    {
        offscreenKillCount = offscreenKillCountMax;
    }
    else if (type != ENEMY_SMECK)
    {
        if (offscreenKillCount > 0)
            offscreenKillCount -= 1;
        else
            instance_destroy();
    }
}

if (faceLeftCount > 0)
    faceLeftCount -= 1;

if (approaching && state != 1)
{
    o09__Game.numEnemyApproach -= 1;
    
    if (o09__Game.numEnemyApproach < 0)
        o09__Game.numEnemyApproach = 0;
    
    approaching = false;
}

if (state == ESTATE_ELEVATOR_FALL)
{
    vspeed = 4;
    
    if (y > 284)
    {
        speed = 0;
        y = 284;
        scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
        moveCount = 120;
        state += 1;
    }
    
    exit;
}
else if (state == ESTATE_ELEVATOR_LANDED)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 299;
        speed = 2;
        ignoreCollisionUntilLanded = true;
    }
    
    exit;
}

dist = 99999;
playerNearest = instance_nearest(x, y, o09__Player);

if (!instance_exists(player) || state == -1)
    player = playerNearest;

if (instance_exists(player))
{
    var _switchPlayers = false;
    
    if (o09__Game.numPlayers == 2)
    {
        if (switchPlayerTimer > 0)
            switchPlayerTimer -= 1;
        
        if (player.hp < 1)
            _switchPlayers = true;
    }
    
    if (player != playerNearest && abs(x - playerNearest.x) <= 48 && abs(y - playerNearest.y) <= 32 && switchPlayerTimer == 0)
        _switchPlayers = true;
    
    if (_switchPlayers)
    {
        switchPlayerTimer = switchPlayerTimerMax;
        
        if (player == o09__Game.p1)
            player = o09__Game.p2;
        else
            player = o09__Game.p1;
    }
    
    if (instance_exists(player))
        dist = point_distance(x, y, player.x, player.y);
}

dogDist = 99999;
dog = false;
dogNearest = instance_nearest(x, y, o09__npcDog);

if (instance_exists(dogNearest))
{
    dogDist = point_distance(x, y, dogNearest.x, dogNearest.y);
    dog = true;
}

if (deathDrop)
{
    zVel = 0;
    
    if (vspeed < 6)
        vspeed += grav;
    
    if (_yv == -999)
        _yv = camera_get_view_y(view_get_camera(0));
    
    if (y > (_yv + 216 + 32))
        instance_destroy();
    
    exit;
}

if (chargeCount > 0)
    chargeCount -= 1;

if (grabbed)
{
    speed = 0;
    
    if (instance_exists(grabber))
    {
        if (grabber.grabbee != id)
        {
            grabbee = -4;
            grabbed = false;
        }
        else
        {
            exit;
        }
    }
    else
    {
        grabbee = -4;
        grabbed = false;
    }
}
else
{
    image_yscale = 1;
}

if (animState != UnknownEnum.Value_13 && stunCount > 0)
{
    speed = 0;
    scr09_SetAnim(UnknownEnum.Value_14, 15, 15, -1);
    stunCount -= 1;
    
    if (stunCount == 0)
        event_user(2);
    else
        exit;
}

if (animState == UnknownEnum.Value_13 || animState == UnknownEnum.Value_14)
{
    speed = 0;
    exit;
}

if (hp < 1 && (animState == UnknownEnum.Value_0 || animState == UnknownEnum.Value_2) && z == 0)
{
    speed = 0;
    state = ESTATE_IDLE;
    scr09_SetAnim(UnknownEnum.Value_16, 18, 18, -1);
}

if (type != ENEMY_SCARED && dog && dogDist < 48 && state < ESTATE_ATTACKING && state != ESTATE_WAIT_FOR_PLAYER_UNIQUE && animState != UnknownEnum.Value_15 && animState != UnknownEnum.Value_13 && animState != UnknownEnum.Value_14)
    state = ESTATE_IDLE;

if (type == ENEMY_CLOWN && state >= 0 && state < 100 && instance_exists(player))
{
    if (player.speed > 0 && dist < 32)
    {
        if (player.y > y)
            direction = 90;
        else
            direction = 270;
        
        speed = 1;
        zVel = 4;
        z = 1;
        state = 301;
        scr09_SetAnim(UnknownEnum.Value_17, 30, 33, 10);
    }
}

if (state == ESTATE_WAIT_FOR_PLAYER_UNIQUE)
{
    speed = 0;
    exit;
}
else if (animState == UnknownEnum.Value_15)
{
    chargeBlink = false;
    alarm[2] = -1;
}
else if (animState == UnknownEnum.Value_16)
{
    if (z == 0 && zVel == 0)
    {
        speed = 0;
        
        if (canBlock)
            blockCount = blockCountMax;
        
        if (floorCount > 0)
        {
            floorCount -= 1;
        }
        else if (hp <= 0)
        {
            instance_destroy();
        }
        else if (type == ENEMY_KARATE || type == ENEMY_CLOWN)
        {
            if (faceLeft)
                direction = 180;
            else
                direction = 0;
            
            speed = 1;
            zVel = 6;
            z = 1;
            state = 301;
            scr09_SetAnim(UnknownEnum.Value_17, 30, 33, 10);
        }
        else if (type == ENEMY_ALIEN)
        {
            scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
            state = 5;
            moveCount = 20;
            image_index = 0;
            scr09_SetAnim(UnknownEnum.Value_20, 30, 33, 5);
            moveCount = 30;
            state = 500;
        }
        else
        {
            scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
            state = 5;
            moveCount = 20;
        }
    }
}
else if (state == ESTATE_WALK_IN_FROM_OFFSCREEN)
{
    if (type == ENEMY_SHOTTY)
    {
        speed = walkSpeed;
        direction = 0;
        
        if (x > (_xv + 64))
        {
            state = 0;
            speed = 0;
            moveCount = 60;
        }
    }
    else if (type == ENEMY_SCARED)
    {
        speed = walkSpeed;
        direction = 180;
        
        if (x < (_xv - 32) || instance_place(x + hspeed, y, obj_floor))
            instance_destroy();
    }
    else if (player == -4 || !instance_exists(player) || type == ENEMY_UFO)
    {
        speed = 0;
    }
    else if (x < player.x)
    {
        if (faceLeft && faceLeftCount == 0)
        {
            faceLeft = false;
            faceLeftCount = faceLeftCountMax;
        }
        
        speed = walkSpeed;
        direction = 0;
        
        if (x > (_xv + 16) && point_distance(x, y, player.x, player.y) < 192)
        {
            speed = 0;
            state = ESTATE_IDLE;
            miscCount = 0;
        }
    }
    else
    {
        if (!faceLeft && faceLeftCount == 0)
        {
            faceLeft = true;
            faceLeftCount = faceLeftCountMax;
        }
        
        speed = walkSpeed;
        direction = 180;
        
        if (x < ((_xv + 384) - 16) && point_distance(x, y, player.x, player.y) < 192)
        {
            speed = 0;
            state = ESTATE_IDLE;
            miscCount = 0;
        }
    }
}
else if (state == ESTATE_WAIT_FOR_PLAYER)
{
    if (player == -4 || !instance_exists(player))
    {
        speed = 0;
    }
    else if (dist < 192)
    {
        state = 0;
        
        if (type == ENEMY_KNIFER)
            moveCount = 40;
    }
}
else if (state == ESTATE_IDLE)
{
    speed = 0;
    
    if (type == ENEMY_ALIEN)
        moveCount = 0;
    
    if (type == ENEMY_SHOTTY)
    {
        if (moveCount == 30)
        {
            with (o09__Game)
                scrSfx(soundThrowKnife, 50);
        }
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            obj = instance_create(_xv - 32, y, o09_iKnife);
            obj.spinning = true;
            obj.thrower = player;
            obj.throwerCount = 20;
            obj.grav = 0;
            obj.hspeed = 4;
            obj.faceLeft = false;
            obj.z = 24;
            moveCount = 99999;
        }
        
        exit;
    }
    
    if (instance_exists(player))
    {
        if (player.visible)
        {
            if (type == ENEMY_UFO)
            {
                if (x > (_xv + 384))
                    state = ESTATE_UFO_ENTER_SCREEN;
                else if (rand(1, 3) > 1)
                    state = ESTATE_UFO_MOVE_RANDOM;
                else
                    state = ESTATE_UFO_PAUSE;
            }
            else if (dist < 64 && player.z != 0 && walkSpeed > 0)
            {
                if (type == ENEMY_ALIEN)
                {
                    image_index = 0;
                    scr09_SetAnim(UnknownEnum.Value_20, 31, 34, 5);
                    moveCount = 30;
                    state = ESTATE_TELEPORT;
                }
                else
                {
                    state = ESTATE_BACK_AWAY;
                }
            }
            else if (type == ENEMY_KARATE && dist < 128 && player.z != 0 && walkSpeed > 0)
            {
                state = ESTATE_BACK_AWAY;
            }
            else if (type != ENEMY_BOMBER && type != ENEMY_SCARED && state != -3 && dog && dogDist < 36)
            {
                image_index = 0;
                
                if (combo < 3)
                {
                    scr09_SetAnim(UnknownEnum.Value_4, 5, 6, 10);
                }
                else if (combo == 3)
                {
                    scr09_SetAnim(UnknownEnum.Value_5, 7, 9, 10);
                }
                else
                {
                    scr09_SetAnim(UnknownEnum.Value_6, 10, 12, 10);
                    combo = 0;
                }
                
                state = ESTATE_ATTACKING;
            }
            else if (type != ENEMY_BOMBER && abs(player.x - x) < 28 && abs((player.y + 1) - y) < 9 && player.z == 0)
            {
                image_index = 0;
                
                if (player.x < x)
                    faceLeft = true;
                else
                    faceLeft = false;
                
                if (combo < 3)
                {
                    scr09_SetAnim(UnknownEnum.Value_4, 5, 6, 10);
                }
                else if (combo == 3)
                {
                    scr09_SetAnim(UnknownEnum.Value_5, 7, 9, 10);
                }
                else
                {
                    scr09_SetAnim(UnknownEnum.Value_6, 10, 12, 10);
                    combo = 0;
                }
                
                attackDelayCount = attackDelayCountMax;
                state = ESTATE_ATTACKING;
            }
            else if (walkSpeed == 0)
            {
                if (player.x > x)
                {
                    if (faceLeft && faceLeftCount == 0)
                    {
                        faceLeft = false;
                        faceLeftCount = faceLeftCountMax;
                    }
                }
                else if (!faceLeft && faceLeftCount == 0)
                {
                    faceLeft = true;
                    faceLeftCount = faceLeftCountMax;
                }
            }
            else if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else if (type == ENEMY_BOMBER && chargeCount == 0 && dist > 48 && x > (_xv + 8) && x < ((_xv + 384) - 8))
            {
                scr09_SetAnim(UnknownEnum.Value_12, 22, 24, 10);
                state = ESTATE_ATTACKING;
            }
            else if (type == ENEMY_ALIEN && chargeCount == 0 && dist > 64 && abs(y - player.y) < 32 && x > (_xv + 8) && x < ((_xv + 384) - 8))
            {
                if (player.x < x)
                    faceLeft = true;
                else
                    faceLeft = false;
                
                scr09_SetAnim(UnknownEnum.Value_12, 22, 24, 10);
                state = ESTATE_ATTACKING;
            }
            else if (type == ENEMY_KNIFER && chargeCount == 0 && dist > 64 && abs(y - player.y) < 32 && x > (_xv + 8) && x < ((_xv + 384) - 8))
            {
                if (player.x < x)
                    faceLeft = true;
                else
                    faceLeft = false;
                
                scr09_SetAnim(UnknownEnum.Value_12, 22, 24, 10);
                state = ESTATE_ATTACKING;
            }
            else if (type == ENEMY_KARATE && dist < 96 && player.z == 0 && !place_meeting(x - 16, y, obj_floor) && !place_meeting(x + 16, y, obj_floor) && !collision_line(x, y, player.x, player.y, o09___Hole, false, true) && !place_meeting(x, y + 48, o09___Hole))
            {
                image_speed = 0.1;
                image_index = 0;
                scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
                moveCount = 50;
                direction = point_direction(x, y, player.x, player.y);
                
                if (direction > 90 && direction < 270)
                    faceLeft = true;
                else
                    faceLeft = false;
                
                state = ESTATE_JUMP_ATTACK;
            }
            else if (type == ENEMY_OGRE && (dist < 128 || blockCount > 0))
            {
                image_speed = 0.1;
                image_index = 0;
                scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
                moveCount = 50;
                
                if (player.x < x)
                    faceLeft = true;
                else
                    faceLeft = false;
                
                state = ESTATE_LEAP_ATTACK;
            }
            else if (type == ENEMY_SNAIL && chargeCount == 0 && dist > 48 && x > (_xv + 8) && x < ((_xv + 384) - 8))
            {
                scr09_SetAnim(UnknownEnum.Value_12, 22, 24, 10);
                state = ESTATE_ATTACKING;
            }
            else if (type == ENEMY_MEGA && chargeCount == 0 && dist > 48 && x > (_xv + 8) && x < ((_xv + 384) - 8))
            {
                scr09_SetAnim(UnknownEnum.Value_12, 22, 24, 10);
                state = ESTATE_ATTACKING;
            }
            else if (type == ENEMY_SMECK && dist < 128)
            {
                image_speed = 0.1;
                image_index = 0;
                scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
                moveCount = 50;
                
                if (player.x < x)
                    faceLeft = true;
                else
                    faceLeft = false;
                
                state = ESTATE_LEAP_ATTACK;
            }
            else if (type == ENEMY_SMECK && chargeCount == 0 && dist > 48 && x > (_xv + 8) && x < ((_xv + 384) - 8))
            {
                scr09_SetAnim(UnknownEnum.Value_12, 22, 24, 10);
                state = ESTATE_ATTACKING;
            }
            else
            {
                if (type == ENEMY_BOMBER)
                {
                    state = rand(2, 3);
                    
                    if (state == ESTATE_WALK_TO_OTHER_SIDE && abs(player.y - y) < 24)
                        state = ESTATE_MOVE_VERTICALLY;
                }
                else if (type == ENEMY_COOL && dist > 128 && x > (_xv + 16) && x < ((_xv + 384) - 16) && !collision_line(x, y, player.x, player.y, o09___Hole, false, true) && !place_meeting(x, y + 96, o09___Hole))
                {
                    with (o09__Game)
                        scrSfx(soundEnemyCharge, 50, false, false);
                    
                    if (x > player.x)
                    {
                        if (!faceLeft && faceLeftCount == 0)
                        {
                            faceLeft = true;
                            faceLeftCount = faceLeftCountMax;
                        }
                    }
                    else if (faceLeft && faceLeftCount == 0)
                    {
                        faceLeft = false;
                        faceLeftCount = faceLeftCountMax;
                    }
                    
                    image_index = 0;
                    scr09_SetAnim(UnknownEnum.Value_19, 25, 28, 5);
                    moveCount = 30;
                    state = ESTATE_RUNNING_ATTACK_CHARGE_UP;
                }
                else if (type == ENEMY_COOL && dist > 64 && rand(1, 2) == 1 && x > (_xv + 16) && x < ((_xv + 384) - 16) && !collision_line(x, y, player.x, player.y, o09___Hole, false, true))
                {
                    with (o09__Game)
                        scrSfx(soundEnemyCharge, 50, false, false);
                    
                    if (x > player.x)
                    {
                        if (!faceLeft && faceLeftCount == 0)
                        {
                            faceLeft = true;
                            faceLeftCount = faceLeftCountMax;
                        }
                    }
                    else if (faceLeft && faceLeftCount == 0)
                    {
                        faceLeft = false;
                        faceLeftCount = faceLeftCountMax;
                    }
                    
                    image_index = 0;
                    scr09_SetAnim(UnknownEnum.Value_19, 25, 28, 5);
                    moveCount = 30;
                    state = ESTATE_RUNNING_ATTACK_CHARGE_UP;
                }
                else if (type == ENEMY_SMECK && dist > 128 && x > (_xv + 16) && x < ((_xv + 384) - 16))
                {
                    with (o09__Game)
                        scrSfx(soundEnemyCharge, 50, false, false);
                    
                    if (x > player.x)
                    {
                        if (!faceLeft && faceLeftCount == 0)
                        {
                            faceLeft = true;
                            faceLeftCount = faceLeftCountMax;
                        }
                    }
                    else if (faceLeft && faceLeftCount == 0)
                    {
                        faceLeft = false;
                        faceLeftCount = faceLeftCountMax;
                    }
                    
                    image_index = 0;
                    scr09_SetAnim(UnknownEnum.Value_19, 25, 28, 5);
                    moveCount = 30;
                    state = ESTATE_RUNNING_ATTACK_CHARGE_UP;
                }
                else if (type == ENEMY_ALIEN && dist > 64 && rand(1, 2) == 1)
                {
                    with (o09__Game)
                        scrSfx(soundAlienWarp, 50, false, false);
                    
                    image_index = 0;
                    scr09_SetAnim(UnknownEnum.Value_20, 31, 34, 5);
                    moveCount = 30;
                    state = ESTATE_TELEPORT;
                }
                else if (type == ENEMY_FISHMAN)
                {
                    state = rand(1, 2);
                    
                    if (state == ESTATE_WALK_TOWARD_PLAYER)
                    {
                        o09__Game.numEnemyApproach += 1;
                        approaching = true;
                    }
                    else if (state == ESTATE_WALK_TO_OTHER_SIDE && abs(player.y - y) < 24)
                    {
                        state = ESTATE_MOVE_VERTICALLY;
                    }
                }
                else if (o09__Game.numEnemyApproach > 0 && type == ENEMY_KARATE)
                {
                    state = rand(2, 4);
                    
                    if (state == ESTATE_WALK_TO_OTHER_SIDE && abs(player.y - y) < 24)
                        state = ESTATE_MOVE_VERTICALLY;
                    
                    if (state == ESTATE_BACK_AWAY)
                        state = ESTATE_BACK_AWAY_SLOWLY;
                }
                else if (place_meeting(x - 16, y, obj_floor))
                {
                    direction = 0;
                    speed = walkSpeed;
                    state = ESTATE_FINISH_MOVEMENT;
                    moveCount = 30;
                }
                else if (place_meeting(x + 16, y, obj_floor))
                {
                    direction = 180;
                    speed = walkSpeed;
                    state = ESTATE_FINISH_MOVEMENT;
                    moveCount = 30;
                }
                else if (o09__Game.numEnemyApproach > 2)
                {
                    state = rand(2, 4);
                    
                    if (state == ESTATE_WALK_TO_OTHER_SIDE && abs(player.y - y) < 24)
                        state = ESTATE_MOVE_VERTICALLY;
                    
                    if (state == ESTATE_BACK_AWAY)
                        state = ESTATE_BACK_AWAY_SLOWLY;
                }
                else
                {
                    state = rand(1, 3);
                    
                    if (state == ESTATE_WALK_TOWARD_PLAYER)
                    {
                        o09__Game.numEnemyApproach += 1;
                        approaching = true;
                    }
                    else if (state == ESTATE_WALK_TO_OTHER_SIDE && abs(player.y - y) < 24)
                    {
                        state = ESTATE_MOVE_VERTICALLY;
                    }
                }
                
                if (state == ESTATE_WALK_TOWARD_PLAYER)
                    moveCount = rand(60, 90);
                else
                    moveCount = 40;
            }
        }
    }
}
else if (state == ESTATE_WALK_TOWARD_PLAYER)
{
    if (player == -4 || !instance_exists(player))
    {
        state = 0;
        speed = 0;
    }
    else if (animState != UnknownEnum.Value_4 && animState != UnknownEnum.Value_13)
    {
        if (type == ENEMY_KARATE && o09__Game.numEnemyApproach > 1 && x > (_xv + 64))
        {
            if (faceLeft)
                direction = 0;
            else
                direction = 180;
            
            speed = 1;
            zVel = 6;
            z = 1;
            state = 301;
            scr09_SetAnim(UnknownEnum.Value_17, 30, 33, 10);
            o09__Game.numEnemyApproach -= 1;
            approaching = false;
        }
        else if (dist > 16)
        {
            if (abs(y - player.y) < 16)
                direction = point_direction(x, y, player.x, player.y);
            else if (x > (player.x + 8))
                direction = point_direction(x, y, player.x + 16, player.y);
            else if (x < (player.x + 8))
                direction = point_direction(x, y, player.x - 16, player.y);
            else if (rand(1, 2) == 1)
                direction = point_direction(x, y, player.x + 16, player.y);
            else
                direction = point_direction(x, y, player.x - 16, player.y);
            
            speed = walkSpeed;
            
            if (hspeed < 0)
            {
                if (!faceLeft && faceLeftCount == 0)
                {
                    faceLeft = true;
                    faceLeftCount = faceLeftCountMax;
                }
            }
            else if (faceLeft && faceLeftCount == 0)
            {
                faceLeft = false;
                faceLeftCount = faceLeftCountMax;
            }
            
            if (dist > 32)
            {
                if (moveCount > 0)
                {
                    moveCount -= 1;
                }
                else
                {
                    state = 0;
                    speed = 0;
                    event_user(2);
                    moveCount = rand(30, 50);
                    exit;
                }
            }
        }
        else if (abs(player.x - x) < 28 && abs((player.y + 1) - y) < 9)
        {
            if (type == ENEMY_BOMBER)
            {
                state = ESTATE_IDLE;
                speed = 0;
                event_user(2);
                moveCount = rand(30, 50);
                exit;
            }
            else
            {
                image_index = 0;
                
                if (player.x < x)
                    faceLeft = true;
                else
                    faceLeft = false;
                
                scr09_SetAnim(UnknownEnum.Value_4, 5, 6, 10);
                state = ESTATE_ATTACKING;
                speed = 0;
                exit;
            }
        }
        else if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            state = ESTATE_IDLE;
            speed = 0;
            event_user(2);
            moveCount = rand(30, 50);
            exit;
        }
        
        if (place_meeting(x + hspeed, y + vspeed, obj_floor))
        {
            state = ESTATE_IDLE;
            speed = 0;
            event_user(2);
            moveCount = 60;
            exit;
        }
    }
}
else if (state == ESTATE_WALK_TO_OTHER_SIDE)
{
    if (player == -4 || !instance_exists(player))
    {
        state = 0;
    }
    else if (animState != UnknownEnum.Value_4 && animState != UnknownEnum.Value_13)
    {
        vspeed = rand(0, 3) - rand(0, 3);
        vspeed = vspeed / 9;
        
        if (x < (player.x - 32))
        {
            state = ESTATE_WALK_TO_RIGHT_SIDE;
            hspeed = walkSpeed;
        }
        else if (x > (player.x + 32))
        {
            state = ESTATE_WALK_TO_LEFT_SIDE;
            hspeed = walkSpeed * -1;
        }
        else
        {
            state = ESTATE_WALK_TOWARD_PLAYER;
            
            if (!approaching)
            {
                o09__Game.numEnemyApproach += 1;
                approaching = true;
            }
        }
    }
}
else if (state == ESTATE_WALK_TO_RIGHT_SIDE)
{
    if (player == -4 || !instance_exists(player))
    {
        state = ESTATE_IDLE;
    }
    else if (animState != UnknownEnum.Value_4 && animState != UnknownEnum.Value_13)
    {
        if (x > (player.x + 64) || speed == 0)
        {
            state = ESTATE_IDLE;
            speed = 0;
            exit;
        }
        
        if (x > player.x)
        {
            if (!faceLeft && faceLeftCount == 0)
            {
                faceLeft = true;
                faceLeftCount = faceLeftCountMax;
            }
        }
        else if (faceLeft && faceLeftCount == 0)
        {
            faceLeft = false;
            faceLeftCount = faceLeftCountMax;
        }
    }
}
else if (state == ESTATE_WALK_TO_LEFT_SIDE)
{
    if (player == -4 || !instance_exists(player))
    {
        state = ESTATE_IDLE;
    }
    else if (animState != UnknownEnum.Value_4 && animState != UnknownEnum.Value_13)
    {
        if (x < (player.x - 64) || speed == 0)
        {
            state = ESTATE_IDLE;
            speed = 0;
            exit;
        }
        else
        {
            hspeed = walkSpeed * -1;
        }
        
        if (x > player.x)
        {
            if (!faceLeft && faceLeftCount == 0)
            {
                faceLeft = true;
                faceLeftCount = faceLeftCountMax;
            }
        }
        else if (faceLeft && faceLeftCount == 0)
        {
            faceLeft = false;
            faceLeftCount = faceLeftCountMax;
        }
    }
}
else if (state == ESTATE_MOVE_VERTICALLY)
{
    if (player == -4 || !instance_exists(player))
    {
        state = ESTATE_IDLE;
        exit;
    }
    else
    {
        speed = 1;
        
        if (y > player.y || (vspeed > 0 && place_meeting(x, y + vspeed, obj_floor)))
            direction = rand(85, 95);
        else
            direction = rand(265, 275);
    }
    
    state = ESTATE_FINISH_MOVEMENT;
}
else if (state == ESTATE_FINISH_MOVEMENT)
{
    if (x < (_xv - 32))
        state = ESTATE_WALK_IN_FROM_OFFSCREEN;
    else if (x > (o09__Game.areaX + o09__Game.areaWidth + 32))
        state = ESTATE_IDLE;
    
    if (moveCount > 0)
        moveCount -= 1;
    else
        state = ESTATE_IDLE;
}
else if (state == ESTATE_BACK_AWAY)
{
    if (player == -4 || !instance_exists(player))
    {
        state = ESTATE_IDLE;
        exit;
    }
    else
    {
        speed = 2;
        direction = point_direction(player.x, player.y, x, y);
    }
    
    state = ESTATE_FINISH_MOVEMENT;
    moveCount = 30;
}
else if (state == ESTATE_BACK_AWAY_SLOWLY)
{
    if (player == -4 || !instance_exists(player))
    {
        state = 0;
        exit;
    }
    else
    {
        speed = 1;
        direction = point_direction(player.x, player.y, x, y);
    }
    
    state = ESTATE_FINISH_MOVEMENT;
    moveCount = 30;
}
else if (state == ESTATE_STAND_UP)
{
    speed = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        event_user(2);
        state = ESTATE_IDLE;
        moveCount = 30;
        player = -4;
    }
}
else if (state == ESTATE_MOVE_DOWN)
{
    if (player == -4 || !instance_exists(player))
    {
        state = ESTATE_IDLE;
        exit;
    }
    else
    {
        speed = 1;
        direction = 270;
    }
    
    moveCount = 40;
    state = ESTATE_FINISH_MOVEMENT;
}
else if (state == ESTATE_UFO_ENTER_SCREEN)
{
    speed = 2;
    direction = rand(100, 260);
    moveCount = 30;
    state = ESTATE_FINISH_MOVEMENT;
}
else if (state == ESTATE_UFO_MOVE_RANDOM)
{
    speed = 2;
    direction = rand(100, 260);
    moveCount = 60;
    state = ESTATE_FINISH_MOVEMENT;
}
else if (state == ESTATE_UFO_PAUSE)
{
    speed = 0;
    direction = rand(100, 260);
    moveCount = 60;
    state = ESTATE_FINISH_MOVEMENT;
}
else if (state == ESTATE_ATTACKING)
{
    if (animState == UnknownEnum.Value_0)
    {
        if (attackDelayCount > 0)
        {
            attackDelayCount -= 1;
        }
        else
        {
            chargeCount = chargeCountMax;
            moveCount = 60;
            state = ESTATE_IDLE;
        }
    }
}
else if (state == ESTATE_RUNNING_ATTACK_CHARGE_UP)
{
    speed = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        direction = point_direction(x, y, player.x, player.y);
        
        if (direction == 90)
        {
            if (faceLeft)
                direction = 135;
            else
                direction = 45;
        }
        else if (direction > 90 && direction < 135)
        {
            direction = 135;
        }
        else if (direction < 90 && direction > 45)
        {
            direction = 45;
        }
        
        if (direction == 270)
        {
            if (faceLeft)
                direction = 225;
            else
                direction = 315;
        }
        else if (direction > 270 && direction < 315)
        {
            direction = 315;
        }
        else if (direction < 270 && direction > 225)
        {
            direction = 225;
        }
        
        speed = 4;
        moveCount = 80;
        state = ESTATE_RUNNING_ATTACK;
        
        if (hspeed < 0)
            faceLeft = true;
        else
            faceLeft = false;
    }
}
else if (state == ESTATE_RUNNING_ATTACK)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        speed = 0;
        event_user(2);
        chargeCount = chargeCountMax;
        moveCount = 60;
        state = ESTATE_IDLE;
    }
}
else if (state == 299)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        direction = 270;
        zVel = 6;
        z = 8;
        
        if (type == ENEMY_CLOWN || type == ENEMY_FISHMAN)
            scr09_SetAnim(UnknownEnum.Value_17, 30, 33, 10);
        else
            scr09_SetAnim(UnknownEnum.Value_2, 1, 4, 5);
        
        if (speed == 0)
            speed = 1;
        
        state = 301;
    }
}
else if (state == ESTATE_JUMP_ATTACK)
{
    speed = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (instance_exists(player))
    {
        with (o09__Game)
            scrSfx(soundWerewolfJump, 50, false, false);
        
        if (vspeed > 0.5)
            vspeed = 0.5;
        
        zVel = 4;
        z = 1;
        scr09_SetAnim(UnknownEnum.Value_8, 29, 29, -1);
        speed = 3;
        state = 301;
    }
}
else if (state == 301)
{
    if (z <= 0)
    {
        z = 0;
        zVel = 0;
        scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
        speed = 0;
        chargeCount = chargeCountMax;
        moveCount = 30;
        state = 302;
    }
}
else if (state == 302)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        event_user(2);
        chargeCount = chargeCountMax;
        moveCount = 60;
        state = 0;
    }
}
else if (state == ESTATE_LEAP_ATTACK)
{
    speed = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        with (o09__Game)
            scrSfx(soundEnemyLeap, 50, false, false);
        
        if (player.x < x)
            faceLeft = true;
        else
            faceLeft = false;
        
        direction = point_direction(x, y, player.x, player.y);
        zVel = 7;
        z = 1;
        scr09_SetAnim(UnknownEnum.Value_8, 29, 29, -1);
        speed = 2;
        state = ESTATE_LEAP_ATTACK_AIR;
        blockCount = 0;
    }
}
else if (state == ESTATE_LEAP_ATTACK_AIR)
{
    if (z <= 0 || dist < 32)
        state = ESTATE_LEAP_ATTACK_SLOW_DOWN;
}
else if (state == ESTATE_LEAP_ATTACK_SLOW_DOWN)
{
    if (speed > 0)
        speed -= 0.1;
    
    if (z <= 0)
    {
        with (o09__Game)
            scrSfx(soundEnemyLeapLand, 80);
        
        z = 0;
        scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
        speed = 0;
        chargeCount = chargeCountMax;
        moveCount = 120;
        state = ESTATE_LEAP_ATTACK_LANDED;
        
        with (o09__Game)
        {
            shakeCount = 10;
            shakeY = 2;
            alarm[3] = 1;
        }
        
        scr09_ShakeItems(x, y, 96);
    }
}
else if (state == ESTATE_LEAP_ATTACK_LANDED)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        event_user(2);
        chargeCount = chargeCountMax;
        moveCount = 60;
        state = 0;
    }
}
else if (state == ESTATE_TELEPORT)
{
    speed = 0;
    
    if (animState != UnknownEnum.Value_20 && animState != UnknownEnum.Value_21)
        state = ESTATE_IDLE;
}
else if (state == 600)
{
    if (speed > 0)
        speed = approach(speed, 0, 0.1);
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        event_user(2);
        chargeCount = chargeCountMax;
        moveCount = 60;
        state = 0;
    }
}
else if (state == ESTATE_WALK_BACK_ONSCREEN)
{
    if (x < o09__Game.areaX)
    {
        faceLeft = false;
        speed = walkSpeed;
        direction = 0;
    }
    else if (x > (o09__Game.areaX + o09__Game.areaWidth))
    {
        faceLeft = true;
        speed = walkSpeed;
        direction = 180;
    }
    
    if (hspeed < 0 && x < ((o09__Game.areaX + o09__Game.areaWidth) - 48))
    {
        state = ESTATE_IDLE;
        moveCount = 60;
        speed = 0;
    }
    else if (hspeed > 0 && x > (o09__Game.areaX + 48))
    {
        state = ESTATE_IDLE;
        moveCount = 60;
        speed = 0;
    }
    else if (hspeed == 0 && x > (o09__Game.areaX + 48) && x < ((o09__Game.areaX + o09__Game.areaWidth) - 48))
    {
        state = ESTATE_IDLE;
        moveCount = 60;
        speed = 0;
    }
}

if (state >= ESTATE_IDLE && state != ESTATE_WALK_BACK_ONSCREEN && z == 0 && (animState == UnknownEnum.Value_0 || animState == UnknownEnum.Value_2))
{
    if (x < o09__Game.areaX)
    {
        state = ESTATE_WALK_BACK_ONSCREEN;
        faceLeft = false;
        speed = walkSpeed;
        direction = 0;
        oobCount += 1;
    }
    else if (x > (o09__Game.areaX + o09__Game.areaWidth))
    {
        state = ESTATE_WALK_BACK_ONSCREEN;
        faceLeft = true;
        speed = walkSpeed;
        direction = 180;
        oobCount += 1;
    }
    else
    {
        oobCount = 0;
    }
}

if (zVel > -6)
    zVel -= grav;

z += zVel;

if (z <= 0)
{
    z = 0;
    zVel = 0;
    
    if (animState == UnknownEnum.Value_15 || deathBounce == 1)
    {
        scr09_SetAnim(UnknownEnum.Value_16, 18, 18, -1);
        
        if (hp <= 0 && deathBounce == 0)
        {
            zVel = 1.5;
            deathBounce = 1;
        }
        else
        {
            yLandOffset = 2;
            
            if (deathBounce == 1)
            {
                deathBounce = 2;
                blinkToggle = false;
                alarm[11] = 12;
            }
            
            if (explodeOnLanding)
            {
                if (hspeed > 0)
                    scr09_CreateExplosion(x - 8, y);
                else
                    scr09_CreateExplosion(x + 8, y);
                
                explodeOnLanding = false;
            }
            
            speed = 0;
            
            if (type == ENEMY_SMECK && hp < 1 && (x < _xv || x > (_xv + 384)))
                hp = 1;
        }
    }
}
else if (animState == UnknownEnum.Value_16 && deathBounce == 0)
{
    scr09_SetAnim(UnknownEnum.Value_15, 17, 17, -1);
}

if (type == ENEMY_UFO)
{
    if (instance_place(x, y + vspeed, obj_floor))
    {
        vspeed = -vspeed;
        moveCount += 30;
    }
}
else if (!ignoreCollisionUntilLanded)
{
    var wall = instance_place(x + 8 + hspeed, y, obj_floor);
    
    if (hspeed > 0 && instance_exists(wall))
    {
        if (animState == UnknownEnum.Value_19)
        {
            event_user(2);
            state = ESTATE_IDLE;
            moveCount = 30;
            speed = 0;
            exit;
        }
        else if (state == 301)
        {
            hspeed = 0;
        }
        else if (state < 100)
        {
            if (place_meeting(x, y + 8, obj_floor))
            {
                state = ESTATE_IDLE;
                moveCount = 60;
            }
            else
            {
                state = ESTATE_MOVE_DOWN;
            }
        }
        
        hspeed = 0;
    }
    
    wall = instance_place((x - 8) + hspeed, y, obj_floor);
    
    if (hspeed < 0 && instance_exists(wall))
    {
        if (animState == UnknownEnum.Value_19)
        {
            event_user(2);
            state = ESTATE_IDLE;
            moveCount = 30;
            speed = 0;
            exit;
        }
        else if (state == 301)
        {
            hspeed = 0;
        }
        else if (state < 100)
        {
            if (place_meeting(x, y + 8, obj_floor))
            {
                state = ESTATE_IDLE;
                moveCount = 60;
            }
            else
            {
                state = ESTATE_MOVE_DOWN;
            }
        }
        
        hspeed = 0;
    }
    
    wall = instance_place(x, y + vspeed, obj_floor);
    
    if (vspeed > 0 && instance_exists(wall))
    {
        if (animState == UnknownEnum.Value_19)
        {
            event_user(2);
            state = 0;
            moveCount = 30;
            speed = 0;
            exit;
        }
        else if (type == ENEMY_UFO)
        {
            speed = 3;
            direction = rand(100, 140);
            state = 31;
            moveCount = 30;
        }
        else if (state == 301)
        {
            vspeed = 0;
        }
        else if (state < 100)
        {
            state = ESTATE_WALK_TOWARD_PLAYER;
            
            if (!approaching)
            {
                o09__Game.numEnemyApproach += 1;
                approaching = true;
            }
        }
        
        y = wall.y - 3;
        vspeed = 0;
    }
    
    wall = instance_place(x, y + vspeed, obj_floor);
    
    if (vspeed < 0 && instance_exists(wall))
    {
        if (animState == UnknownEnum.Value_19)
        {
            event_user(2);
            state = 0;
            moveCount = 30;
            speed = 0;
            exit;
        }
        else if (type == ENEMY_UFO)
        {
            speed = 3;
            direction = rand(220, 260);
            state = 31;
            moveCount = 30;
        }
        else if (state == 301)
        {
            vspeed = 0;
        }
        else if (state < 100)
        {
            state = ESTATE_WALK_TOWARD_PLAYER;
            
            if (!approaching)
            {
                o09__Game.numEnemyApproach += 1;
                approaching = true;
            }
        }
        
        y = wall.y + 16 + 36;
        vspeed = 0;
    }
}
else if (z == 0)
{
    ignoreCollisionUntilLanded = false;
}

if (z == 0)
{
    if (instance_place(x + (hspeed * 2), y, o09___Hole) && animState == UnknownEnum.Value_19)
    {
        deathDrop = true;
    }
    else if (instance_place(x + (hspeed * 2), y, o09___Hole))
    {
        if (state != 0 && state != 1)
            state = 6;
        
        hspeed = 0;
    }
    
    if (instance_place(x, y + (vspeed * 2), o09___Hole) && animState == UnknownEnum.Value_19)
    {
        deathDrop = true;
    }
    else if (instance_place(x, y + (vspeed * 2), o09___Hole))
    {
        if (state != 0 && state != 1)
        {
            state = 1;
            
            if (!approaching)
            {
                o09__Game.numEnemyApproach += 1;
                approaching = true;
            }
        }
        
        vspeed = 0;
    }
}

if (comboCount > 0)
    comboCount -= 1;
else
    combo = 0;

if (animState == UnknownEnum.Value_15)
{
}
else if (state < 100)
{
    if (speed > 0)
    {
        if (animState == UnknownEnum.Value_0 || animState == UnknownEnum.Value_9 || animStart == 19)
            scr09_SetAnim(UnknownEnum.Value_2, 1, 4, 10);
    }
    else if (animState == UnknownEnum.Value_2)
    {
        event_user(2);
    }
}

if (x > (o09__Game.areaX - 64) && x < (o09__Game.areaX + o09__Game.areaWidth + 16))
    oobCount = 0;
else if (oobCount >= 600 && type != ENEMY_SMECK)
    instance_destroy();

if (state >= 0 && state <= 100)
{
    if (_yv == -999)
        _yv = camera_get_view_y(view_get_camera(0));
    
    if (y < _yv || y > (_yv + 216 + 4))
        instance_destroy();
    
    if (y < (_yv + 64))
        instance_destroy();
}

enum UnknownEnum
{
    Value_0,
    Value_2 = 2,
    Value_4 = 4,
    Value_5,
    Value_6,
    Value_8 = 8,
    Value_9,
    Value_12 = 12,
    Value_13,
    Value_14,
    Value_15,
    Value_16,
    Value_17,
    Value_19 = 19,
    Value_20,
    Value_21
}
