if (is_array(spawnOrder))
{
    if (!clockStopped)
        spawnTimer++;
    
    if (spawnTimer >= (spawnFreq * spawnSimultaneous) && matchTimer >= WARNING_TIME)
    {
        if (global.cheatID != 3)
            scrSfx(soundSpawn, 10);
        
        spawnTimer = 0;
        
        if (global.cheatID == 3)
            spawnTimer = -999999;
        
        var numToSpawn = 0;
        
        if (floor(spawnSimultaneous) != spawnSimultaneous)
        {
            numToSpawn = floor(spawnSimultaneous) + spawnAlt;
            spawnAlt = !spawnAlt;
        }
        else
        {
            numToSpawn = spawnSimultaneous;
        }
        
        repeat (numToSpawn)
        {
            with (o49_Spawn)
            {
                if (num == other.spawnOrder[other.spawnIndex] && counter == -1)
                {
                    spawnType = other.enemyBag[other.enemyIndex];
                    counter = other.SPAWN_WARNING;
                    
                    if (global.cheatID == 3)
                        counter = 0;
                }
            }
            
            enemyIndex++;
            
            if (enemyIndex == array_length(enemyBag))
                enemyIndex = 0;
            
            spawnIndex++;
            
            if (spawnIndex == array_length(spawnOrder))
                spawnIndex = 0;
        }
    }
}

if ((matchTimer % TIMER_WALL_SPEED) == 0 && (instance_number(o49_TimerWallUp) + instance_number(o49_TimerWallDown)) > 0)
{
    with (o49_TimerWallUp)
    {
        if (image_index == 4)
        {
            xPos = floor(x / TILE_DIM);
            yPos = floor(y / TILE_DIM);
            
            if (o49_Game.board[xPos][yPos] == o49_Game.SWITCH_WALL)
                o49_Game.board[xPos][yPos] = 0;
            else
                o49_Game.board[xPos][yPos] = abs(o49_Game.board[xPos][yPos]);
            
            instance_create(x, y, o49_TimerWallDown);
            instance_destroy();
        }
    }
    
    with (o49_TimerWallDown)
    {
        if (image_index == 4)
        {
            xPos = floor(x / TILE_DIM);
            yPos = floor(y / TILE_DIM);
            
            if (o49_Game.board[xPos][yPos] == 0)
                o49_Game.board[xPos][yPos] = o49_Game.SWITCH_WALL;
            else
                o49_Game.board[xPos][yPos] = -abs(o49_Game.board[xPos][yPos]);
            
            instance_create(x, y, o49_TimerWallUp);
            instance_destroy();
        }
    }
}

var blue = 0;
var red = 0;
var denominator = 0;

for (var i = 0; i < BOARD_WIDTH; i++)
{
    for (var j = 0; j < BOARD_HEIGHT; j++)
    {
        if (abs(board[i][j]) == BLUE)
        {
            draw_sprite(s49_Paint, BLUE, TILE_DIM * i, TILE_DIM * j);
            blue++;
        }
        
        if (abs(board[i][j]) == RED)
        {
            draw_sprite(s49_Paint, RED, TILE_DIM * i, TILE_DIM * j);
            red++;
        }
        
        if (board[i][j] != WALL && board[i][j] != BUMPER)
            denominator++;
    }
}

bluePercent = round((blue / denominator) * 100);
redPercent = round((red / denominator) * 100);
prevRoundedTime = roundedTime;

if (clockStopped)
{
    if ((clockStopped % 100) == 0)
        scrSfx(soundTimerStopped, 40);
    
    with (o49__Enemy)
        stopMovement = true;
    
    clockStopped--;
    
    if (clockStopped == 0)
    {
        if (!global.attractMode)
        {
            if (matchTimer > WARNING_TIME)
            {
                if (numPlayers == 1)
                    scrBGM(bgm49_gameplay);
                else
                    scrBGM(bgm49_versus);
            }
            else
            {
                scrBGM(bgm49_stress);
            }
        }
        
        with (o49__Enemy)
            stopMovement = false;
    }
}

if (matchTimer > 0 && !clockStopped)
    matchTimer--;

roundedTime = round((matchTimer / 100) * 3);

if (global.cheatID == 2)
    matchTimer = DEFAULT_MATCH_LENGTH;

if (matchTimer == (WARNING_TIME + 24))
{
    with (o49_EnemyGrenade)
    {
        if (other.matchTimer < (700 - rageCounter))
        {
            other.matchTimer = 700 - rageCounter;
            other.spawnTimer = -999999;
        }
    }
}

if (matchTimer <= (WARNING_TIME + 24))
{
    if (warningX < 192)
        warningX += 8;
    
    if (warningX == 192 && stateTimer == 0)
    {
        muteBGM();
        scrSfx(soundTimerEnding, 85);
        stateTimer = 1;
        scrFFrame(1);
    }
    else if (stateTimer == 1)
    {
        stateTimer = 2;
    }
}

if (matchTimer == WARNING_TIME)
{
    mute(soundTimerEnding);
    
    if (global.cheatID != 3)
        scrBGM(bgm49_stress);
}

if (matchTimer == 0)
{
    futureState = STATE_MATCH_OVER;
    
    if (global.cheatID == 3)
        futureState = STATE_CHEAT_MATCH_OVER;
}

if (numPlayers == 1)
{
    if (redPercent >= INSTANT_LOSS_THRESHOLD_1P)
        futureState = STATE_MATCH_OVER;
}

if (numPlayers == 2)
{
    if (redPercent >= INSTANT_WIN_THRESHOLD_2P || bluePercent >= INSTANT_WIN_THRESHOLD_2P)
        futureState = STATE_MATCH_OVER;
}

if (numPlayers == 1)
{
    if (bluePercent >= INSTANT_WIN_THRESHOLD_1P)
    {
        futureState = STATE_MATCH_OVER;
        
        if (global.cheatID == 3)
            futureState = STATE_CHEAT_MATCH_OVER;
    }
}

if (futureState == STATE_MATCH_OVER)
    muteBGM();

if (level == 1)
{
    var _meta = false;
    
    with (o49_Racer)
    {
        if (x == 348 && y == 204)
            _meta = true;
    }
    
    if (_meta)
        metaCounter++;
    else
        metaCounter = 0;
}
else
{
    metaCounter = 0;
}
