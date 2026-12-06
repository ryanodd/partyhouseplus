if (!verify(o49_Game))
    exit;

var bonkX = x;
var bonkY = y;
timer++;

if (crashTimer)
{
    stopMovement = true;
    invincibleTimer = 0;
    postCrashTimer = 0;
    dashTimer = 0;
    dashLevel = 0;
    bumperTimer = 0;
    bumperLevel = 0;
    spinningOut = false;
    spinningOutTimer = 0;
    turboMode = false;
    
    if (o49_Game.state == o49_Game.STATE_PLAY)
        crashTimer--;
    
    if (crashTimer == 0)
    {
        stopMovement = false;
        invincibleTimer = POST_CRASH_SAFE_TIME;
        postCrashTimer = POST_CRASH_SAFE_TIME;
        
        if (respawning)
            instance_destroy();
    }
}

if (invincibleTimer)
    invincibleTimer--;

if (postCrashTimer)
    postCrashTimer--;

if (turboMode)
    turboMode--;

if (stopMovement)
    exit;

speedRating = 0;

if (braking >= 1)
    speedRating--;

if (braking >= 3)
    speedRating--;

if (dashTimer)
{
    dashTimer--;
    
    repeat (dashLevel)
        speedRating++;
    
    if (dashTimer == 0)
        dashLevel = 0;
}

if (bumperTimer)
{
    bumperTimer--;
    
    repeat (bumperLevel)
        speedRating++;
    
    if (bumperTimer == 0)
        bumperLevel = 0;
}

var conveyor = instance_place(x, y, o49_Conveyor);

if (verify(conveyor))
{
    if (image_angle == conveyor.image_angle)
        speedRating++;
    
    if (abs(image_angle - conveyor.image_angle) == 180)
        speedRating--;
}

if (speedRating < -3)
    speedRating = -3;

if (speedRating > 3)
    speedRating = 3;

if (moveTimer <= 0)
{
    if (speedRating == -3)
        moveSpeed = SPEED_SLOWEST;
    
    if (speedRating == -2)
        moveSpeed = SPEED_SLOWER;
    
    if (speedRating == -1)
        moveSpeed = SPEED_SLOW;
    
    if (speedRating == 0)
        moveSpeed = SPEED_DEFAULT;
    
    if (speedRating == 1)
        moveSpeed = SPEED_FAST;
    
    if (speedRating == 2)
        moveSpeed = SPEED_FASTER;
    
    if (speedRating == 3)
        moveSpeed = SPEED_FASTEST;
    
    if (braking)
        braking++;
}

if (!puppetMode && !autoPilot && !spinningOut)
{
    scrGetInput(controller);
    
    if (!moveChoice)
        moveChoice = faceDirection;
    
    var pressTurnLeft, pressTurnRight, pressForward, holdTurnLeft, holdForward, holdTurnRight, holdBack;
    
    if (faceDirection == RIGHT)
    {
        pressTurnLeft = pressUp;
        pressTurnRight = pressDown;
        var pressBack = pressLeft;
        pressForward = pressRight;
        holdTurnLeft = holdUp;
        holdTurnRight = holdDown;
        holdBack = holdLeft;
        holdForward = holdRight;
    }
    
    if (faceDirection == LEFT)
    {
        pressTurnLeft = pressDown;
        pressTurnRight = pressUp;
        var pressBack = pressRight;
        pressForward = pressLeft;
        holdTurnLeft = holdDown;
        holdTurnRight = holdUp;
        holdBack = holdRight;
        holdForward = holdLeft;
    }
    
    if (faceDirection == UP)
    {
        pressTurnLeft = pressLeft;
        pressTurnRight = pressRight;
        var pressBack = pressDown;
        pressForward = pressUp;
        holdTurnLeft = holdLeft;
        holdTurnRight = holdRight;
        holdBack = holdDown;
        holdForward = holdUp;
    }
    
    if (faceDirection == DOWN)
    {
        pressTurnLeft = pressRight;
        pressTurnRight = pressLeft;
        var pressBack = pressUp;
        pressForward = pressDown;
        holdTurnLeft = holdRight;
        holdTurnRight = holdLeft;
        holdBack = holdUp;
        holdForward = holdDown;
    }
    
    if (pressTurnLeft)
    {
        moveChoice = faceDirection + 1;
        
        if (moveChoice > 4)
            moveChoice -= 4;
    }
    else if (pressTurnRight)
    {
        moveChoice = faceDirection - 1;
        
        if (moveChoice < 1)
            moveChoice += 4;
    }
    else if (pressForward)
    {
        moveChoice = faceDirection;
    }
    else if (holdTurnLeft && !holdForward && !holdTurnRight && !holdBack)
    {
        moveChoice = faceDirection + 1;
        
        if (moveChoice > 4)
            moveChoice -= 4;
    }
    else if (holdTurnRight && !holdForward && !holdTurnLeft && !holdBack)
    {
        moveChoice = faceDirection - 1;
        
        if (moveChoice < 1)
            moveChoice += 4;
    }
    else if (holdForward && !holdTurnLeft && !holdTurnRight && !holdBack)
    {
        moveChoice = faceDirection;
    }
    else if (holdBack && !holdForward && !holdTurnLeft && !holdTurnRight)
    {
        moveChoice = faceDirection + 2;
        
        if (moveChoice > 4)
            moveChoice -= 4;
    }
}
else if (autoPilot && !spinningOut)
{
    if (moveTimer <= 0)
        moveChoice = scr49_MoveDecision(x, y);
    
    if (moveChoice != faceDirection && abs(moveChoice - faceDirection) != 2)
    {
        turnsMade++;
        
        if ((turnsMade % 4) == 0)
        {
            defaultDirection++;
            
            if (defaultDirection > 4)
            {
                defaultDirection = 1;
                defaultRotation *= -1;
            }
        }
    }
}
else if (puppetMode && !spinningOut)
{
    if (moveTimer <= 0)
    {
        if (!is_array(cmdList))
            moveChoice = false;
        else if (cmdIndex >= array_length(cmdList))
            moveChoice = false;
        else
            moveChoice = cmdList[cmdIndex];
        
        cmdIndex++;
    }
}

if (!puppetMode || moveTimer == 0)
{
    if (!TURN_AROUND && abs(moveChoice - moveCurrent) == 2 && moveChoice && moveCurrent)
    {
        if (!braking && bumperTimer < (DASH_TIME / 2))
        {
            scrSfx(o49_Game.soundBrake, 40);
            
            if (deltaX != 0 || deltaY != 0)
                scrFX(sFX_CloudPuff, 0.2, x - (8 * dcos(90 * faceDirection)), y + (8 * dsin(90 * faceDirection)));
            
            braking = true;
        }
    }
    else
    {
        braking = false;
    }
}

if (moveTimer <= 0)
{
    justTurned = false;
    moveCurrent = moveChoice;
    
    if (moveCurrent == LEFT && (x <= o49_Game.LEFT_EDGE || instance_position(x - TILE_DIM, y, o49__Wall)) && !puppetMode)
        moveCurrent = movePrev;
    else if (moveCurrent == RIGHT && (x >= o49_Game.RIGHT_EDGE || instance_position(x + TILE_DIM, y, o49__Wall)) && !puppetMode)
        moveCurrent = movePrev;
    else if (moveCurrent == DOWN && (y >= o49_Game.BOTTOM_EDGE || instance_position(x, y + TILE_DIM, o49__Wall)) && !puppetMode)
        moveCurrent = movePrev;
    else if (moveCurrent == UP && (y <= o49_Game.TOP_EDGE || instance_position(x, y - TILE_DIM, o49__Wall)) && !puppetMode)
        moveCurrent = movePrev;
    else if (!TURN_AROUND && abs(movePrev - moveCurrent) == 2 && movePrev && moveCurrent)
        moveCurrent = movePrev;
    
    actualX = (round((actualX - (TILE_DIM / 2)) / TILE_DIM) * TILE_DIM) + (TILE_DIM / 2);
    actualY = (round((actualY - (TILE_DIM / 2)) / TILE_DIM) * TILE_DIM) + (TILE_DIM / 2);
    x = actualX;
    y = actualY;
    
    if (moveCurrent == LEFT && ((x > o49_Game.LEFT_EDGE && !instance_position(x - TILE_DIM, y, o49__Wall)) || puppetMode))
    {
        moveTimer = ceil(TILE_DIM / moveSpeed);
        faceDirection = LEFT;
        deltaX = -moveSpeed;
        deltaY = 0;
        prevX = x;
        prevY = y;
        
        if (movePrev != moveCurrent)
            justTurned = true;
        
        movePrev = moveCurrent;
    }
    else if (moveCurrent == RIGHT && ((x < o49_Game.RIGHT_EDGE && !instance_position(x + TILE_DIM, y, o49__Wall)) || puppetMode))
    {
        moveTimer = ceil(TILE_DIM / moveSpeed);
        faceDirection = RIGHT;
        deltaX = moveSpeed;
        deltaY = 0;
        prevX = x;
        prevY = y;
        
        if (movePrev != moveCurrent)
            justTurned = true;
        
        movePrev = moveCurrent;
    }
    else if (moveCurrent == DOWN && ((y < o49_Game.BOTTOM_EDGE && !instance_position(x, y + TILE_DIM, o49__Wall)) || puppetMode))
    {
        moveTimer = ceil(TILE_DIM / moveSpeed);
        faceDirection = DOWN;
        deltaY = moveSpeed;
        deltaX = 0;
        prevX = x;
        prevY = y;
        
        if (movePrev != moveCurrent)
            justTurned = true;
        
        movePrev = moveCurrent;
    }
    else if (moveCurrent == UP && ((y > o49_Game.TOP_EDGE && !instance_position(x, y - TILE_DIM, o49__Wall)) || puppetMode))
    {
        moveTimer = ceil(TILE_DIM / moveSpeed);
        faceDirection = UP;
        deltaY = -moveSpeed;
        deltaX = 0;
        prevX = x;
        prevY = y;
        
        if (movePrev != moveCurrent)
            justTurned = true;
        
        movePrev = moveCurrent;
    }
    else if (moveCurrent == false)
    {
        moveTimer = TILE_DIM;
        deltaX = 0;
        deltaY = 0;
        
        if (movePrev != moveCurrent)
            justTurned = true;
        
        movePrev = moveCurrent;
    }
}

var moveTimerMax = TILE_DIM / moveSpeed;

if (moveTimer >= (moveTimerMax * (1 - LATE_MOVEMENT_MARGIN)) && !justTurned)
{
    moveCurrent = moveChoice;
    
    if (moveCurrent == LEFT && (x <= o49_Game.LEFT_EDGE || instance_position(prevX - TILE_DIM, prevY, o49__Wall)))
        moveCurrent = movePrev;
    else if (moveCurrent == RIGHT && (x >= o49_Game.RIGHT_EDGE || instance_position(prevX + TILE_DIM, prevY, o49__Wall)))
        moveCurrent = movePrev;
    else if (moveCurrent == DOWN && (y >= o49_Game.BOTTOM_EDGE || instance_position(prevX, prevY + TILE_DIM, o49__Wall)))
        moveCurrent = movePrev;
    else if (moveCurrent == UP && (y <= o49_Game.TOP_EDGE || instance_position(prevX, prevY - TILE_DIM, o49__Wall)))
        moveCurrent = movePrev;
    else if (moveCurrent == LEFT && movePrev == RIGHT)
        moveCurrent = movePrev;
    else if (moveCurrent == RIGHT && movePrev == LEFT)
        moveCurrent = movePrev;
    else if (moveCurrent == UP && movePrev == DOWN)
        moveCurrent = movePrev;
    else if (moveCurrent == DOWN && movePrev == UP)
        moveCurrent = movePrev;
    
    if (moveCurrent != movePrev)
    {
        actualX = prevX;
        actualY = prevY;
        x = actualX;
        y = actualY;
        
        if (moveCurrent == LEFT && x > o49_Game.LEFT_EDGE && !instance_position(x - TILE_DIM, y, o49__Wall))
        {
            moveTimer = ceil(TILE_DIM / moveSpeed);
            faceDirection = LEFT;
            deltaX = -moveSpeed;
            deltaY = 0;
            prevX = x;
            prevY = y;
            
            if (movePrev != moveCurrent)
                justTurned = true;
            
            movePrev = moveCurrent;
        }
        else if (moveCurrent == RIGHT && x < o49_Game.RIGHT_EDGE && !instance_position(x + TILE_DIM, y, o49__Wall))
        {
            moveTimer = ceil(TILE_DIM / moveSpeed);
            faceDirection = RIGHT;
            deltaX = moveSpeed;
            deltaY = 0;
            prevX = x;
            prevY = y;
            
            if (movePrev != moveCurrent)
                justTurned = true;
            
            movePrev = moveCurrent;
        }
        else if (moveCurrent == DOWN && y < o49_Game.BOTTOM_EDGE && !instance_position(x, y + TILE_DIM, o49__Wall))
        {
            moveTimer = ceil(TILE_DIM / moveSpeed);
            faceDirection = DOWN;
            deltaY = moveSpeed;
            deltaX = 0;
            prevX = x;
            prevY = y;
            
            if (movePrev != moveCurrent)
                justTurned = true;
            
            movePrev = moveCurrent;
        }
        else if (moveCurrent == UP && y > o49_Game.TOP_EDGE && !instance_position(x, y - TILE_DIM, o49__Wall))
        {
            moveTimer = ceil(TILE_DIM / moveSpeed);
            faceDirection = UP;
            deltaY = -moveSpeed;
            deltaX = 0;
            prevX = x;
            prevY = y;
            
            if (movePrev != moveCurrent)
                justTurned = true;
            
            movePrev = moveCurrent;
        }
    }
}

if (moveTimer)
{
    moveTimer--;
    actualX += deltaX;
    actualY += deltaY;
    x = true_round(actualX);
    y = true_round(actualY);
}

if (moveTimer <= 0 && willPaint)
{
    if (is_array(o49_Game.board))
    {
        var xx = floor((prevX - camera_get_view_x(view_get_camera(0))) / TILE_DIM);
        var yy = floor((prevY - camera_get_view_y(view_get_camera(0))) / TILE_DIM);
        
        if (prevX >= 0 && prevY >= 0 && xx >= 0 && xx < o49_Game.BOARD_WIDTH && yy >= 0 && yy < o49_Game.BOARD_HEIGHT)
        {
            var currColor;
            
            if (spinningOut)
                currColor = !(myColor - 1) + 1;
            else
                currColor = myColor;
            
            if (o49_Game.board[xx][yy] >= 0 && o49_Game.board[xx][yy] != currColor)
            {
                o49_Game.board[xx][yy] = currColor;
                
                if (currColor == myColor)
                {
                    var powerUp = instance_position(prevX, prevY, o49_PowerUps);
                    scr49_ClaimPowerUp(powerUp);
                }
            }
        }
    }
}

if (moveTimer == 0 && !puppetMode)
{
    if (bonkX == x && bonkY == y)
    {
        if (!bonk)
        {
            if (dashLevel == 0)
                scrSfx(sfx_land00, 20);
            
            bonk = true;
        }
    }
    else
    {
        bonk = false;
    }
}

if (!verify(o49_Game))
    exit;

if (!crashTimer)
{
    var opponent = -4;
    
    if (faceDirection == UP)
        opponent = collision_rectangle(x - 4, y - 12, x + 4, y - 9, o49_Racer, false, true);
    
    if (faceDirection == DOWN)
        opponent = collision_rectangle(x - 4, y + 9, x + 4, y + 12, o49_Racer, false, true);
    
    if (faceDirection == LEFT)
        opponent = collision_rectangle(x - 12, y - 4, x - 9, y + 4, o49_Racer, false, true);
    
    if (faceDirection == RIGHT)
        opponent = collision_rectangle(x + 9, y - 4, x + 12, y + 4, o49_Racer, false, true);
    
    if (verify(opponent))
    {
        if (abs(faceDirection - opponent.faceDirection) == 2 && !opponent.crashTimer)
        {
            if (!invincibleTimer)
                crashTimer = CRASH_TIME;
        }
        
        with (opponent)
        {
            if (!invincibleTimer && !crashTimer)
            {
                scrSfx(o49_Game.soundCrash, 60);
                scrFFrame(10);
                crashTimer = CRASH_TIME;
            }
        }
    }
}

if (spinningOut && moveTimer <= 0)
{
    var xx = floor((x - camera_get_view_x(view_get_camera(0))) / TILE_DIM);
    var yy = floor((y - camera_get_view_y(view_get_camera(0))) / TILE_DIM);
    var xDest = xx + round(dcos(faceDirection * 90));
    var yDest = yy - round(dsin(faceDirection * 90));
    spinningOutTimer++;
    
    if (xDest < 0 || xDest > (o49_Game.BOARD_WIDTH - 1) || yDest < 0 || yDest > (o49_Game.BOARD_HEIGHT - 1))
    {
        scrSfx(o49_Game.soundCrash, 60);
        scrFFrame(10);
        crashTimer = CRASH_TIME;
        spinningOut = false;
        spnningOutTimer = 0;
    }
    else if (o49_Game.board[xDest][yDest] < 0)
    {
        scrSfx(o49_Game.soundCrash, 60);
        scrFFrame(10);
        crashTimer = CRASH_TIME;
        spinningOut = false;
        spnningOutTimer = 0;
    }
    else if (spinningOutTimer >= 150)
    {
        scrSfx(o49_Game.soundCrash, 60);
        scrFFrame(10);
        crashTimer = CRASH_TIME;
        spinningOut = false;
        spnningOutTimer = 0;
    }
}

var enemy = instance_place(x, y, o49__Enemy);

if (verify(enemy) && global.cheatID != 3)
{
    var numSpikes = enemy.spikes[LEFT] + enemy.spikes[RIGHT] + enemy.spikes[UP] + enemy.spikes[DOWN];
    var hitSide = 0;
    
    if (y < enemy.y && abs(x - enemy.x) <= 12)
        hitSide = UP;
    else if (y > enemy.y && abs(x - enemy.x) <= 12)
        hitSide = DOWN;
    else if (x < enemy.x && abs(y - enemy.y) <= 12)
        hitSide = LEFT;
    else if (x > enemy.x && abs(y - enemy.y) <= 12)
        hitSide = RIGHT;
    
    if ((numSpikes == 4 || enemy.spikes[hitSide]) && !invincibleTimer && !crashTimer)
    {
        scrSfx(o49_Game.soundCrash, 60);
        crashTimer = CRASH_TIME + 8;
    }
    else if (enemy.object_index == o49_EnemyBlob && moveSpeed >= SPEED_FAST && moveTimer > 0)
    {
        scrSfx(o49_Game.soundSlip, 50);
        scrFFrame(6);
        spinningOut = true;
        spinningOutTimer = 0;
        
        with (enemy)
            splat = true;
    }
    else if (dashLevel > 0 || bumperTimer > 0)
    {
        scrSfx(o49_Game.soundEnemyDie2, 50);
        scrFFrame(10);
        
        with (enemy)
        {
            for (var i = 0; i < 360; i += 45)
            {
                var shard = instance_create(x, y, o49_Shard);
                
                with (shard)
                {
                    direction = i;
                    speed = 3;
                    myColor = other.myColor;
                }
            }
            
            instance_destroy();
        }
    }
    else
    {
        scrSfx(o49_Game.soundEnemyDie1, 40);
        scrFFrame(10);
        
        with (enemy)
            die = true;
    }
}

if (verify(enemy) && global.cheatID == 3 && crashTimer == 0)
{
    crashTimer = 1000000;
    scrSfx(o49_Game.soundCrash, 60);
    
    with (o49_Game)
        futureState = STATE_CHEAT_MATCH_OVER;
}

var drone = instance_place(x, y, o49_Helicopter);

if (verify(drone))
{
    if (!drone.invincibleTimer && drone.myColor != myColor)
    {
        if (dashLevel > 0)
        {
            scrSfx(o49_Game.soundEnemyDie2, 50);
            scrFFrame(10);
            
            with (drone)
            {
                for (var i = 0; i < 360; i += 45)
                {
                    var shard = instance_create(x, y, o49_Shard);
                    
                    with (shard)
                    {
                        direction = i;
                        speed = 3;
                        myColor = other.myColor;
                    }
                }
                
                instance_destroy();
            }
        }
        else
        {
            scrSfx(o49_Game.soundEnemyDie1, 40);
            scrFFrame(10);
            
            with (drone)
                die = true;
        }
    }
}

var spike = instance_place(x, y, o49_Spike);

if (verify(spike) && !invincibleTimer && !crashTimer)
{
    if (spike.owner != id)
    {
        scrSfx(o49_Game.soundCrash, 60);
        crashTimer = CRASH_TIME;
        
        with (spike)
            instance_destroy();
    }
}

var wall = collision_rectangle(bbox_left + 1, bbox_top + 1, bbox_right - 1, bbox_bottom - 1, o49__Wall, 0, 0);

if (verify(wall) && !crashTimer && !respawning)
{
    if (wall.object_index != o49_TimerWallUp)
    {
        with (o49_Game)
            scrSfx(soundCrash, 60);
        
        crashTimer = floor(CRASH_TIME / 2);
        scrFFrame(12);
        var spawn = instance_find(o49_Spawn, scrIRandom(instance_number(o49_Spawn) - 1));
        
        if (verify(spawn))
        {
            spawn.counter = o49_Game.SPAWN_WARNING;
            spawn.spawnType = -1 * myColor;
        }
        
        respawning = true;
    }
    else
    {
        with (o49_Game)
            scrSfx(soundCrash, 60);
        
        crashTimer = o49_Game.TIMER_WALL_SPEED + 1;
        scrFFrame(12);
    }
}

var spikeBall = instance_place(x, y, o49_SpikeBall);

if (verify(spikeBall))
{
    if (!invincibleTimer)
    {
        scrSfx(o49_Game.soundCrash, 60);
        crashTimer = CRASH_TIME;
        
        if (o49_Game.numPlayers != 2)
            scrFFrame(12);
    }
    else
    {
        scrSfx(o49_Game.soundEnemyDie2, 50);
        
        if (o49_Game.numPlayers != 2)
            scrFFrame(8);
        
        with (spikeBall)
        {
            for (var i = 0; i < 360; i += 45)
            {
                var shard = instance_create(x, y, o49_Shard);
                
                with (shard)
                {
                    direction = i;
                    speed = 3;
                    image_index = 2;
                }
            }
            
            instance_destroy();
        }
        
        if (postCrashTimer)
            invincibleTimer = 0;
    }
}

var dash = instance_place(x, y, o49_Dash);

if (verify(dash))
{
    var moveAngle = (faceDirection - 1) * 90;
    
    if (dash.image_angle == moveAngle)
    {
        if (dashTimer < (DASH_TIME - 4))
        {
            if (dashLevel == 0)
                scrSfx(sfx_boost01a, 30);
            else if (dashLevel == 1)
                scrSfx(sfx_boost01b, 31);
            else
                scrSfx(sfx_boost01c, 32);
            
            dashLevel++;
        }
        
        if (dashTimer < DASH_TIME)
            dashTimer = DASH_TIME;
        
        dash.dashTimer = 24;
        
        if (invincibleTimer < DASH_TIME)
            invincibleTimer = DASH_TIME;
    }
}

var bumper = instance_place(x, y, o49_Bumper);

if (verify(bumper))
{
    scrSfx(o49_Game.soundBumper, 60);
    
    if (o49_Game.numPlayers != 2)
        scrFFrame(12);
    
    scrFX(sFX_WhiteBall, 0.5, round((x + bumper.x) / 2), round((y + bumper.y) / 2));
    actualX = (round((actualX - (TILE_DIM / 2)) / TILE_DIM) * TILE_DIM) + (TILE_DIM / 2);
    actualY = (round((actualY - (TILE_DIM / 2)) / TILE_DIM) * TILE_DIM) + (TILE_DIM / 2);
    x = actualX;
    y = actualY;
    moveCurrent += 2;
    
    if (moveCurrent > 4)
        moveCurrent -= 4;
    
    moveTimer = 0;
    faceDirection = moveCurrent;
    moveChoice = moveCurrent;
    movePrev = moveCurrent;
    bumperTimer = DASH_TIME;
    
    if (invincibleTimer < DASH_TIME)
        invincibleTimer = DASH_TIME;
    
    bumper.flashTimer = 24;
    bumperLevel++;
}

var sw = instance_place(x, y, o49_Switch);

if (verify(sw))
{
    if (sw.triggerTimer == 0)
    {
        scrSfx(o49_Game.soundSwitch, 60);
        sw.triggerTimer = SWITCH_COOLDOWN;
        
        with (o49_SwitchWallUp)
        {
            if (image_index == 4)
            {
                xPos = floor(x / TILE_DIM);
                yPos = floor(y / TILE_DIM);
                
                if (o49_Game.board[xPos][yPos] == o49_Game.SWITCH_WALL)
                    o49_Game.board[xPos][yPos] = 0;
                else
                    o49_Game.board[xPos][yPos] = abs(o49_Game.board[xPos][yPos]);
                
                instance_create(x, y, o49_SwitchWallDown);
                instance_destroy();
            }
        }
        
        with (o49_SwitchWallDown)
        {
            if (image_index == 4)
            {
                xPos = floor(x / TILE_DIM);
                yPos = floor(y / TILE_DIM);
                
                if (o49_Game.board[xPos][yPos] == 0)
                    o49_Game.board[xPos][yPos] = o49_Game.SWITCH_WALL;
                else
                    o49_Game.board[xPos][yPos] = -abs(o49_Game.board[xPos][yPos]);
                
                instance_create(x, y, o49_SwitchWallUp);
                instance_destroy();
            }
        }
    }
}

if (fireOn && !crashTimer)
{
    fireTimer++;
    
    if ((fireTimer >= 12 && fireOn == 1) || (fireTimer >= 8 && fireOn > 1))
    {
        scrSfx(o49_Game.soundPaintGun, 5);
        fireTimer = 0;
        var shot = instance_create(x, y, o49_Projectile);
        
        if (verify(shot))
        {
            shot.direction = image_angle + 90;
            shot.speed = 5;
            shot.image_speed = 0;
            shot.image_index = myColor;
        }
        
        shot = instance_create(x, y, o49_Projectile);
        
        if (verify(shot))
        {
            shot.direction = image_angle + 180;
            shot.speed = 5;
            shot.image_speed = 0;
            shot.image_index = myColor;
        }
        
        shot = instance_create(x, y, o49_Projectile);
        
        if (verify(shot))
        {
            shot.direction = image_angle;
            shot.speed = 5;
            shot.image_speed = 0;
            shot.image_index = myColor;
        }
        
        if (fireOn > 1)
        {
            shot = instance_create(x, y, o49_Projectile);
            
            if (verify(shot))
            {
                shot.direction = image_angle + 270;
                shot.speed = 5;
                shot.image_speed = 0;
                shot.image_index = myColor;
            }
        }
        
        fireAmmo--;
        
        if (fireAmmo == 0)
            fireOn = false;
    }
}

if (nailOn && !crashTimer)
{
    nailTimer++;
    
    if ((nailTimer >= 12 && nailOn == 1) || (nailTimer >= 8 && nailOn > 1))
    {
        scrSfx(o49_Game.soundSpikeGun, 5);
        nailTimer = 0;
        var shot = instance_create(x, y, o49_Spike);
        
        if (verify(shot))
        {
            shot.direction = image_angle + 90;
            shot.speed = 5;
            shot.image_speed = 0;
            shot.image_angle = image_angle + 90;
            shot.owner = id;
        }
        
        shot = instance_create(x, y, o49_Spike);
        
        if (verify(shot))
        {
            shot.direction = image_angle + 180;
            shot.speed = 5;
            shot.image_speed = 0;
            shot.image_angle = image_angle + 180;
            shot.owner = id;
        }
        
        shot = instance_create(x, y, o49_Spike);
        
        if (verify(shot))
        {
            shot.direction = image_angle;
            shot.speed = 5;
            shot.image_speed = 0;
            shot.image_angle = image_angle;
            shot.owner = id;
        }
        
        if (nailOn > 1)
        {
            shot = instance_create(x, y, o49_Spike);
            
            if (verify(shot))
            {
                shot.direction = image_angle + 270;
                shot.speed = 5;
                shot.image_speed = 0;
                shot.image_angle = image_angle + 270;
                shot.owner = id;
            }
        }
        
        nailAmmo--;
        
        if (nailAmmo == 0)
            nailOn = false;
    }
}
