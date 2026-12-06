if (!ver(o04_Game))
    exit;

if (o04_Game.state == o04_Game.STATE_ENDING)
    exit;

with (o04_BoulderSun)
{
    if (timer > 0 || lightUp > 0)
        exit;
}

with (o04_BoulderRain)
{
    if (timer > 0 || lightUp > 0)
        exit;
}

if (justSaved)
{
    justSaved--;
    
    with (baby)
    {
        if (image_angle == 0)
            y += 1;
        
        if (image_angle == 90)
            x += 1;
        
        if (image_angle == 180)
            y -= 1;
        
        if (image_angle == 270)
            x -= 1;
    }
    
    exit;
}

if (spotted)
{
    home = false;
    
    if (ver(instance_place(x, y, o04_Bird)))
    {
        o04_Bird.caughtLiz = true;
        
        with (o04_Game)
            matchOver = DIED;
        
        instance_destroy();
        exit;
    }
    
    exit;
}

if (home)
{
    if ((image_index + image_speed) >= image_number)
    {
        with (baby)
        {
            moveTimer = 16;
            image_angle = other.image_angle;
        }
        
        with (o04_Game)
            matchOver = HOME;
        
        instance_destroy();
    }
    
    safe = true;
    exit;
}

qX = (floor(x / 16) * 16) + 8;
qY = (floor(y / 16) * 16) + 8;

if (position_meeting(qX, qY, o04_LandGrass))
    land = GRASS;
else if (position_meeting(qX, qY, o04_LandRock))
    land = ROCK;
else if (position_meeting(qX, qY, o04_LandSand) || position_meeting(qX, qY, o04_LandSwampDried))
    land = SAND;
else if (position_meeting(qX, qY, o04_LandSwamp))
    land = SWAMP;
else if (position_meeting(qX, qY, o04_Steps))
    land = WHITE;
else if (position_meeting(qX, qY, o04_Log) || position_meeting(qX, qY, o04_LogV))
    land = LOG;

with (baby)
{
    qX = (floor(x / 16) * 16) + 8;
    qY = (floor(y / 16) * 16) + 8;
    
    if (position_meeting(qX, qY, o04_LandGrass))
        land = GRASS;
    else if (position_meeting(qX, qY, o04_LandRock))
        land = ROCK;
    else if (position_meeting(qX, qY, o04_LandSand) || position_meeting(qX, qY, o04_LandSwampDried))
        land = SAND;
    else if (position_meeting(qX, qY, o04_LandSwamp))
        land = SWAMP;
    else if (position_meeting(qX, qY, o04_Steps))
        land = WHITE;
    else if (position_meeting(qX, qY, o04_Log) || position_meeting(qX, qY, o04_LogV))
        land = LOG;
}

if ((camo == land && !flickerTimer) || instance_position(x, y, o04_Log) || instance_position(x, y, o04_LogV))
    safe = true;
else
    safe = false;

with (baby)
{
    if ((camo == land && !flickerTimer) || instance_position(x, y, o04_Log) || instance_position(x, y, o04_LogV))
        safe = true;
    else
        safe = false;
}

scrGetInput(0);

if (fire1)
{
    if (fire1pressed)
        scrSfx(o04_Game.soundSense, 50);
    
    sense = true;
    spottedBy = o04_Enemy;
}

if (!moveTimer)
{
    if (holdLeft && !fire1 && !flickerTimer && x > 16)
    {
        if ((!instance_place(x - 16, y, o04___Obstacle) && !instance_place(x, y, o04_LogV)) || instance_place(x - 16, y, o04_Log))
        {
            with (baby)
            {
                deltaX = other.deltaX;
                deltaY = other.deltaY;
                image_angle = other.image_angle;
            }
            
            moveTimer = 16;
            image_angle = 90;
            deltaX = -1;
            deltaY = 0;
        }
    }
    else if (holdRight && !fire1 && !flickerTimer && x < 368)
    {
        if ((!instance_place(x + 16, y, o04___Obstacle) && !instance_place(x, y, o04_LogV)) || instance_place(x + 16, y, o04_Log))
        {
            with (baby)
            {
                deltaX = other.deltaX;
                deltaY = other.deltaY;
                image_angle = other.image_angle;
            }
            
            moveTimer = 16;
            image_angle = 270;
            deltaX = 1;
            deltaY = 0;
        }
    }
    else if (holdDown && !fire1 && !flickerTimer && y < 176)
    {
        if ((!instance_place(x, y + 16, o04___Obstacle) && !instance_place(x, y, o04_Log)) || instance_place(x, y + 16, o04_LogV))
        {
            with (baby)
            {
                deltaX = other.deltaX;
                deltaY = other.deltaY;
                image_angle = other.image_angle;
            }
            
            moveTimer = 16;
            image_angle = 180;
            deltaY = 1;
            deltaX = 0;
        }
    }
    else if (holdUp && !fire1 && !flickerTimer && y > 16)
    {
        if ((!instance_place(x, y - 16, o04___Obstacle) && !instance_place(x, y, o04_Log)) || instance_place(x, y - 16, o04_LogV))
        {
            with (baby)
            {
                deltaX = other.deltaX;
                deltaY = other.deltaY;
                image_angle = other.image_angle;
            }
            
            moveTimer = 16;
            image_angle = 0;
            deltaY = -1;
            deltaX = 0;
        }
    }
}

if (!flickerTimer)
{
    if (moveTimer)
    {
        moveTimer -= 1;
        x += deltaX;
        y += deltaY;
        
        with (baby)
        {
            moveTimer = other.moveTimer;
            x += deltaX;
            y += deltaY;
        }
        
        if (moveTimer == 0)
        {
            with (o04_Game)
                ds_stack_push(undoList, scr04_SaveGameState());
        }
    }
}

if (fire2pressed && !moveTimer)
{
    flickerTimer = 64;
    
    with (baby)
        flickerTimer = 64;
}
else if (changeBuffer && !moveTimer)
{
    flickerTimer = 64;
    
    with (baby)
        flickerTimer = 64;
    
    changeBuffer = false;
}
else if (fire2pressed)
{
    changeBuffer = true;
}

if (flickerTimer)
{
    if (flickerTimer == 64)
        scrSfx(o04_Game.soundColorChange, 55);
    
    flickerTimer--;
    
    with (baby)
        flickerTimer = other.flickerTimer;
    
    if (flickerTimer == 0)
    {
        camo = land;
        
        with (baby)
            camo = land;
    }
}

if (instance_position(x, y, o04_Home) && !moveTimer && !home)
{
    muteBGM();
    scrSfx(o04_Game.soundMadeItHome, 60);
    home = true;
    image_index = 0;
}

var f = instance_position(x, y, o04_Fruit);

if (ver(f))
{
    scrSfx(o04_Game.soundFruitCollect, 60);
    
    with (f)
        instance_destroy();
    
    o04_Game.fruits++;
}

if (!ver(baby))
{
    var b = instance_position(x, y, o04_Baby);
    
    if (ver(b) && !moveTimer)
    {
        scrSfx(o04_Game.soundRescueBaby, 60);
        baby = b;
        baby.image_angle = image_angle;
        baby.rescued = true;
        justSaved = 16;
        o04_Game.rescuedBaby = true;
    }
}

var stone = instance_position(x, y, o04_TriggerStone);

if (ver(stone) && !moveTimer && !triggered)
{
    if (stone.type == 1)
    {
        with (o04_BoulderSun)
        {
            if (instance_number(o04_LandSwamp) > 0)
            {
                scrSfx(o04_Game.soundSun, 50);
                timer = 128;
            }
            else
            {
                scrSfx(o04_Game.soundTriggerDud, 20);
                timer = 32;
            }
        }
        
        triggered = true;
    }
    
    if (stone.type == 2)
    {
        with (o04_BoulderRain)
        {
            if (instance_number(o04_LandSwampDried) > 0)
            {
                scrSfx(o04_Game.soundRain, 50);
                timer = 128;
            }
            else
            {
                scrSfx(o04_Game.soundTriggerDud, 20);
                timer = 32;
            }
        }
        
        triggered = true;
    }
    
    if (stone.type == 3)
    {
        scrSfx(o04_Game.soundEnding, 80);
        
        with (o04_BoulderSun)
            lightUp = 64;
        
        with (o04_BoulderRain)
            lightUp = 64;
        
        triggered = true;
    }
}

if (!ver(stone))
    triggered = false;

if (camo == SWAMP)
    global.solutionState = true;
else
    global.solutionState = false;
