scr49_ClearObjects();
set_view(0, 0);
spawnTimer = 0;
spawnIndex = 0;
enemyIndex = 0;
spawnNum = 0;
spawnAlt = 1;
bluePercent = 0;
redPercent = 0;
paintGoal = DEFAULT_PAINT_GOAL;

for (var i = 0; i < 30; i++)
{
    for (var j = 0; j < 20; j++)
        board[i][j] = 0;
}

levelMap = "";
matchTimer = DEFAULT_MATCH_LENGTH;
matchLength = DEFAULT_MATCH_LENGTH;
clockStopped = 0;
enemyBag = array_create(0);
spawnOrder = false;
spawnFreq = 100;
spawnSimultaneous = 2;

if (numPlayers == 1)
{
    event_user(11);
    spawnTimer = floor(spawnFreq * spawnSimultaneous);
}
else if (numPlayers == 2)
{
    level = ds_list_find_value(levelList, levelIndex);
    levelIndex++;
    
    if (levelIndex >= ds_list_size(levelList))
    {
        if (ds_list_size(levelList) < (NUM_2P_LEVELS + NUM_2P_EXTRA_LEVELS))
        {
            var i = NUM_2P_LEVELS + 1;
            
            while (i <= (NUM_2P_LEVELS + NUM_2P_EXTRA_LEVELS))
            {
                ds_list_add(levelList, i);
                i++;
            }
        }
        
        scrShuffle(levelList);
        levelIndex = 0;
    }
    
    event_user(12);
}

BOARD_WIDTH = floor(360 / TILE_DIM);
BOARD_HEIGHT = floor(216 / TILE_DIM);
LEFT_EDGE = TILE_DIM / 2;
RIGHT_EDGE = (TILE_DIM * BOARD_WIDTH) - (TILE_DIM / 2);
TOP_EDGE = TILE_DIM / 2;
BOTTOM_EDGE = (TILE_DIM * BOARD_HEIGHT) - (TILE_DIM / 2);
defaultDirection = UP;
defaultRotation = 1;

for (var i = 0; i < (BOARD_WIDTH * BOARD_HEIGHT); i++)
{
    var obj = string_char_at(levelMap, i + 1);
    var xPos = i - (floor(i / BOARD_WIDTH) * BOARD_WIDTH);
    var yPos = floor(i / BOARD_WIDTH);
    var createX = (xPos * TILE_DIM) + (TILE_DIM / 2);
    var createY = (yPos * TILE_DIM) + (TILE_DIM / 2);
    
    if (obj == "0")
    {
        board[xPos][yPos] = WALL;
        instance_create(createX, createY, o49__Wall);
    }
    
    if (obj == "U" || obj == "D" || obj == "L" || obj == "R")
    {
        board[xPos][yPos] = WALL;
        var spawn = instance_create(createX, createY, o49_Spawn);
        
        with (spawn)
            num = other.spawnNum;
        
        with (spawn)
        {
            if (obj == "U")
                image_angle = 0;
            
            if (obj == "D")
                image_angle = 180;
            
            if (obj == "L")
                image_angle = 90;
            
            if (obj == "R")
                image_angle = 270;
            
            defaultDirection = other.defaultDirection;
            defaultRotation = other.defaultRotation;
        }
        
        defaultDirection++;
        
        if (defaultDirection > 4)
        {
            defaultDirection = 1;
            defaultRotation *= -1;
        }
        
        spawnNum++;
    }
    
    if (obj == "*")
        instance_create(createX, createY, o49_SpikeBall);
    
    if (obj == "+")
    {
        board[xPos][yPos] = BUMPER;
        instance_create(createX, createY, o49_Bumper);
    }
    
    if (obj == "^")
    {
        var dash = instance_create(createX, createY, o49_Dash);
        
        with (dash)
            image_angle = 0;
    }
    
    if (obj == "V")
    {
        var dash = instance_create(createX, createY, o49_Dash);
        
        with (dash)
            image_angle = 180;
    }
    
    if (obj == ">")
    {
        var dash = instance_create(createX, createY, o49_Dash);
        
        with (dash)
            image_angle = 270;
    }
    
    if (obj == "<")
    {
        var dash = instance_create(createX, createY, o49_Dash);
        
        with (dash)
            image_angle = 90;
    }
    
    if (obj == "9")
    {
        if (scrIRandomRange(1, 5) <= 3)
        {
            var redundant;
            
            do
            {
                obj = string(scrChoose(2, 3, 4));
                redundant = false;
                
                with (o49_PowerUps)
                {
                    if (image_index == real(obj))
                        redundant = true;
                }
            }
            until (!redundant);
        }
    }
    
    if (obj == "1" || obj == "2" || obj == "3" || obj == "4" || obj == "5")
    {
        var pu = instance_create(createX, createY, o49_PowerUps);
        
        with (pu)
            image_index = real(obj);
    }
    
    if (obj == "u")
    {
        var conveyor = instance_create(createX, createY, o49_Conveyor);
        
        with (conveyor)
            image_angle = 0;
    }
    
    if (obj == "d")
    {
        var conveyor = instance_create(createX, createY, o49_Conveyor);
        
        with (conveyor)
            image_angle = 180;
    }
    
    if (obj == "r")
    {
        var conveyor = instance_create(createX, createY, o49_Conveyor);
        
        with (conveyor)
            image_angle = 270;
    }
    
    if (obj == "l")
    {
        var conveyor = instance_create(createX, createY, o49_Conveyor);
        
        with (conveyor)
            image_angle = 90;
    }
    
    if (obj == "@")
    {
        board[xPos][yPos] = SWITCH_WALL;
        var switchWall = instance_create(createX, createY, o49_SwitchWallUp);
        
        with (switchWall)
        {
            image_index = 4;
            image_speed = 0;
        }
    }
    
    if (obj == "A")
    {
        var switchWall = instance_create(createX, createY, o49_SwitchWallDown);
        
        with (switchWall)
        {
            image_index = 4;
            image_speed = 0;
        }
    }
    
    if (obj == "W")
    {
        board[xPos][yPos] = SWITCH_WALL;
        var timerWall = instance_create(createX, createY, o49_TimerWallUp);
        
        with (timerWall)
        {
            image_index = 4;
            image_speed = 0;
        }
    }
    
    if (obj == "w")
    {
        var timerWall = instance_create(createX, createY, o49_TimerWallDown);
        
        with (timerWall)
        {
            image_index = 4;
            image_speed = 0;
        }
    }
    
    if (obj == "a")
        instance_create(createX, createY, o49_Switch);
    
    if (obj == "p")
        instance_create(createX, createY, o49_Racer);
    
    if (obj == "q")
    {
        var nem = instance_create(createX, createY, o49_Racer);
        
        with (nem)
        {
            autoPilot = true;
            myColor = RED;
            sprite_index = s49_Racer2;
            
            if (global.cheatID == 2)
                instance_destroy();
        }
    }
}

if (numPlayers == 2)
{
    var p2 = instance_find(o49_Racer, scrIRandom(instance_number(o49_Racer) - 1));
    
    with (p2)
    {
        controller = 1;
        myColor = RED;
        sprite_index = s49_Racer2;
    }
}

with (o49_Racer)
{
    while (instance_position(x + (TILE_DIM * dcos(90 * faceDirection)), y - (TILE_DIM * dsin(90 * faceDirection)), o49__Wall) || scr49_OffBoard(x + (TILE_DIM * dcos(90 * faceDirection)), y - (TILE_DIM * dsin(90 * faceDirection))))
    {
        if (other.numPlayers == 2)
        {
            faceDirection++;
            
            if (faceDirection > 4)
                faceDirection = 1;
        }
        else
        {
            faceDirection--;
            
            if (faceDirection < 1)
                faceDirection = 4;
        }
    }
}

if (inRecordOrPlayback())
{
    futureState = STATE_GET_READY;
}
else if (global.cheatID)
{
    futureState = STATE_GET_READY;
}
else if (numPlayers == 1)
{
    futureState = STATE_LEVEL_INTRO;
}
else if (numPlayers == 2)
{
    if ((blueWins + redWins) == 0)
        futureState = STATE_GET_READY;
    else
        futureState = STATE_2P_STATS;
}
