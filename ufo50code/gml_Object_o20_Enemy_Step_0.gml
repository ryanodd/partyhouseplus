if (!verify(o20_Game))
    exit;

if (!verify(o20_Game.card))
    exit;

oldHP = hp;

if (pushTimer)
{
    pushTimer--;
    moveX += (pushDirX * 4);
    moveY += (pushDirY * 4);
    
    if (pushTimer == 0)
    {
        moveX = 0;
        moveY = 0;
        xPos += pushDirX;
        yPos += pushDirY;
        x += (32 * pushDirX);
        y += (32 * pushDirY);
        
        if (instance_position(x + 16, y + 16, o20_Wall))
            onWall = true;
        else
            onWall = false;
    }
}

var holeHere = scr20_GetBoardCount(PIECE_HOLE, xPos, yPos);

if (holeHere && !flying)
{
    if (devolved)
    {
        with (o20_Game)
            triggeredMetaMessage = true;
    }
    
    fellInHole = true;
    hp = 0;
}

var sprayHere = scr20_GetBoardCount(PIECE_SPRAY, xPos, yPos);

if (sprayHere && !flying && !invincible)
{
    sprayed = true;
    hp = 0;
    
    with (o20_Game)
        scrSfx(soundPoisoned, 100);
}

var treasureHere = scr20_GetBoardID(PIECE_TREASURE, xPos, yPos);

if (verify(treasureHere))
{
    pushedIntoTreasure = true;
    hp--;
    instance_create(x, y, o20_Explosion);
    
    with (o20_Game)
        scrSfx(soundExplode, 100);
    
    with (treasureHere)
        instance_destroy();
}

var antiHere = scr20_GetBoardID(PIECE_ANTI_TREASURE, xPos, yPos);

if (verify(antiHere))
{
    level++;
    flying = false;
    
    if (o20_Game.numPlayers == 2 && level > ENEMY_QUEEN)
        level = ENEMY_QUEEN;
    
    if (level > ENEMY_EGG)
    {
        level = ENEMY_EGG;
        willHatch = true;
    }
    else if (level == ENEMY_EGG)
    {
        invincible = false;
        hp = 1;
    }
    
    with (o20_Game)
    {
        enemyTypes[other.family] = other.level;
        
        if (enemyTypes[other.family] > ENEMY_QUEEN)
            enemyTypes[other.family] = ENEMY_QUEEN;
    }
    
    with (antiHere)
        instance_destroy();
}

if (hp <= 0 && invincible && !fellInHole)
{
    var g = xPos - 1;
    
    while (g <= (xPos + 1))
    {
        var h = yPos - 1;
        
        while (h <= (yPos + 1))
        {
            var enemyHere = scr20_GetBoardID(PIECE_ENEMY, g, h);
            
            if (verify(enemyHere))
            {
                if (enemyHere.level == ENEMY_BODYGUARD && enemyHere.hp > 0)
                    hp = 1;
            }
            
            h++;
        }
        
        g++;
    }
}

if (hp <= 0)
{
    if (level >= ENEMY_BABY && level <= ENEMY_QUEEN)
    {
        with (o20_Game)
        {
            if (numPlayers == 1 || prevState != STATE_PLACE_TREASURES)
            {
                points[cp]++;
                killThisTurn = true;
                newKills++;
                newKillTimer = 160;
                
                if (numPlayers == 1 && points[cp] > POINT_GOAL)
                    points[cp] = POINT_GOAL;
                
                if (numPlayers == 2 && points[cp] > POINT_GOAL_2P)
                    points[cp] = POINT_GOAL_2P;
            }
        }
    }
    else
    {
        with (o20_Game)
            killThisTurn = true;
    }
    
    var death = instance_create(x, y, o20_EnemyDeath);
    
    with (death)
    {
        xPos = other.xPos;
        yPos = other.yPos;
        hp = other.hp;
        family = other.family;
        level = other.level;
        squish = other.squish;
        myPower = other.myPower;
        fellInHole = other.fellInHole;
    }
    
    instance_destroy();
}

if (o20_Game.state != STATE_GAME_OVER)
{
    if (hp <= 0 && !squish && !sprayed && !pushedIntoTreasure)
    {
        if (myPower == POWER_HOLES && level >= ENEMY_ADULT && level <= ENEMY_QUEEN)
            scr20_CreateBoard(PIECE_HOLE, xPos, yPos);
    }
    
    if ((hp <= 0 && !squish && !sprayed && !pushedIntoTreasure) || ((isFlickering && (timeSpentFlickering % 150) == 1 && instance_number(o20_PushEffect) == 0) && o20_Game.card.category != CARD_MOVEMENT))
    {
        if (myPower == POWER_SHARDS && level >= ENEMY_ADULT && level <= ENEMY_QUEEN && !fellInHole)
        {
            if (hp == 0)
            {
                var shard = instance_create(x, y, o20_EnemyShard);
                
                if (verify(shard))
                {
                    shard.xPos = xPos;
                    shard.yPos = yPos;
                    shard.range = 0;
                    shard.onWall = onWall;
                }
            }
            
            if (xPos > 0 && scr20_GetBoardCount(2, xPos - 1, yPos) == onWall)
            {
                var shard = instance_create(x, y, o20_EnemyShard);
                
                if (verify(shard))
                {
                    shard.xDirection = -1;
                    shard.xPos = xPos;
                    shard.yPos = yPos;
                    shard.range = 2;
                    shard.onWall = onWall;
                    
                    if (hp > 0)
                        shard.lethal = false;
                }
            }
            
            if (xPos < 5 && scr20_GetBoardCount(2, xPos + 1, yPos) == onWall)
            {
                var shard = instance_create(x, y, o20_EnemyShard);
                
                if (verify(shard))
                {
                    shard.xDirection = 1;
                    shard.xPos = xPos;
                    shard.yPos = yPos;
                    shard.range = 2;
                    shard.onWall = onWall;
                    
                    if (hp > 0)
                        shard.lethal = false;
                }
            }
            
            if (yPos > 0 && scr20_GetBoardCount(2, xPos, yPos - 1) == onWall)
            {
                var shard = instance_create(x, y, o20_EnemyShard);
                
                if (verify(shard))
                {
                    shard.yDirection = -1;
                    shard.xPos = xPos;
                    shard.yPos = yPos;
                    shard.range = 2;
                    shard.onWall = onWall;
                    
                    if (hp > 0)
                        shard.lethal = false;
                }
            }
            
            if (yPos < 4 && scr20_GetBoardCount(2, xPos, yPos + 1) == onWall)
            {
                var shard = instance_create(x, y, o20_EnemyShard);
                
                if (verify(shard))
                {
                    shard.yDirection = 1;
                    shard.xPos = xPos;
                    shard.yPos = yPos;
                    shard.range = 2;
                    shard.onWall = onWall;
                    
                    if (hp > 0)
                        shard.lethal = false;
                }
            }
        }
    }
}
