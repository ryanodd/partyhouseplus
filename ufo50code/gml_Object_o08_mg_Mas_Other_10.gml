var obj = -4;
level = 0;
gameOverOnTimer = false;
scoreTimer = scoreTimerMax;
currScore = 0;
scoreMult = 1;
highscore = false;
timeRanOut = false;
varA = 0;
varB = 0;
varC = 0;
var gameToLoad = gamesOrdered[game];

if (gameToLoad == MG_DODGE)
{
    scoreType = SCORE_BY_TIME;
    scoreMult = 10;
    obj = instance_create(centerX, centerY + 8, o08_mgPlayer);
    obj.moveType = obj.MOVE_4WAY_AUTO;
    obj.moveTimerMax = 10;
    obj.moveTimer = obj.moveTimerMax;
    obj = instance_create(ulx, uly, o08_mgSpawner);
    obj.spawnTimer = 0;
    obj = instance_create(urx, ury, o08_mgSpawner);
    obj.spawnTimer = 120;
    obj = instance_create(drx, dry, o08_mgSpawner);
    obj.spawnTimer = 240;
    obj = instance_create(dlx, dly, o08_mgSpawner);
    obj.spawnTimer = 360;
}
else if (gameToLoad == MG_SWORD)
{
    scoreType = SCORE_BY_KILL;
    scoreMult = 10;
    obj = instance_create(centerX, centerY + 8, o08_mgPlayer);
    obj.hasSword = true;
    obj.moveType = obj.MOVE_4WAY_AUTO;
    moveTimerMax = 30;
    moveTimer = moveTimerMax;
    obj = instance_create(centerX, centerY + 8, o08_mgPlayerShot);
    obj.isSword = true;
    obj = instance_create(ulx, uly, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 0;
    obj = instance_create(urx, ury, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 0;
    obj = instance_create(drx, dry, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 120;
    obj = instance_create(dlx, dly, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 120;
}
else if (gameToLoad == MG_BRICKS)
{
    scoreType = SCORE_BY_KILL;
    timerMax = 240;
    timer = timerMax;
    scoreMult = 2;
    obj = instance_create(centerX, dly, o08_mgPlayer);
    obj.sprite_index = s08_mg8x4;
    obj.image_index = 0;
    obj.moveType = obj.MOVE_HORZ_SMOOTH;
    obj = instance_create(centerX, centerY, o08_mgPlayerShot);
    
    with (obj)
    {
        bounces = true;
        direction = 260;
        speedMax = 0.5;
        speed = speedMax;
        bouncesLeftSide = true;
        bouncesRightSide = true;
        bouncesTopSide = true;
    }
    
    var n = rand(0, 5);
    
    for (var i = 0; i < 6; i++)
    {
        obj = instance_create(playX + (8 * i), playY, o08_mgEnemy);
        obj.sprite_index = s08_mg8x4;
        
        if (i == n)
        {
            obj.image_index = 2;
            obj.hp = 2;
        }
        else
        {
            obj.image_index = 1;
            obj.suicideBullet = true;
        }
    }
}
else if (gameToLoad == MG_JUGGLE)
{
    scoreType = SCORE_BY_TIME;
    scoreMult = 10;
    obj = instance_create(centerX, dly, o08_mgPlayer);
    obj.sprite_index = s08_mg8x4;
    obj.image_index = 0;
    obj.moveType = obj.MOVE_HORZ_SMOOTH;
    obj = instance_create(ulx, uly, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 0;
    obj.spawnType = obj.SPAWN_BALL;
    obj.spawnDirection = 315;
    obj = instance_create(urx, ury, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 120;
    obj.spawnType = obj.SPAWN_BALL;
    obj.spawnDirection = 225;
}
else if (gameToLoad == MG_BOPPER)
{
    scoreType = SCORE_BY_KILL;
    scoreMult = 10;
    obj = instance_create(centerX, dly, o08_mgPlayer);
    obj.sprite_index = s08_mg8x4;
    obj.image_index = 0;
    obj.moveType = obj.MOVE_HORZ_SMOOTH;
    obj = instance_create(centerX, centerY, o08_mgPlayerShot);
    
    with (obj)
    {
        bounces = true;
        direction = 260;
        speedMax = 0.5;
        speed = speedMax;
        bouncesLeftSide = true;
        bouncesRightSide = true;
        bouncesTopSide = true;
    }
    
    obj = instance_create(ulx, uly, o08_mgSpawner);
    obj.spawnTimer = 0;
    obj = instance_create(urx, ury, o08_mgSpawner);
    obj.spawnTimer = 240;
}
else if (gameToLoad == MG_TUNNEL)
{
    scoreType = SCORE_BY_TIME;
    timerMax = 20;
    timer = 60;
    scoreMult = 2;
    varA = 5;
    varB = 4;
    obj = instance_create(centerX, dly, o08_mgPlayer);
    obj.image_index = 13;
    obj.moveType = obj.MOVE_HORZ_SMOOTH;
}
else if (gameToLoad == MG_BATS)
{
    scoreType = SCORE_BY_KILL;
    scoreMult = 10;
    obj = instance_create(centerX, dly, o08_mgPlayer);
    obj.image_index = 13;
    obj.moveType = obj.MOVE_HORZ_SMOOTH;
    obj.shootType = obj.SHOOT_UP;
    
    for (var i = 0; i < 3; i++)
    {
        if (i == 0)
        {
            obj = instance_create(playX, playY, o08_mgEnemy);
            obj.shootTimer = 30;
        }
        else if (i == 1)
        {
            obj = instance_create(urx - 4, playY + 4, o08_mgEnemy);
            obj.shootTimer = 60;
        }
        else
        {
            obj = instance_create(playX, playY + 8, o08_mgEnemy);
            obj.shootTimer = 90;
        }
        
        obj.sprite_index = s08_mg8x4;
        obj.image_index = 5;
        obj.origImageIndex = obj.image_index;
        obj.hpMax = 2;
        obj.hp = obj.hpMax;
        obj.moveType = obj.MOVE_BAT;
        obj.animated = true;
        obj.hspeed = 0.5;
        obj.shootType = obj.SHOOT_STRAIGHT;
        obj.shootTimerMax = 120;
        obj.reincarnates = true;
    }
}
else if (gameToLoad == MG_STOPEM)
{
    scoreType = SCORE_BY_KILL;
    scoreMult = 10;
    obj = instance_create(centerX, dly, o08_mgPlayer);
    obj.image_index = 13;
    obj.moveType = obj.MOVE_HORZ_SMOOTH;
    obj.shootType = obj.SHOOT_UP;
    obj = instance_create(ulx, uly, o08_mgSpawner);
    obj.spawnTimer = 160;
    obj.spawnType = obj.SPAWN_ENEMY_RANDOM_SPEED;
    obj.spawnDirection = 0;
    obj = instance_create(ulx, ury + 4, o08_mgSpawner);
    obj.spawnTimer = 320;
    obj.spawnType = obj.SPAWN_ENEMY_RANDOM_SPEED;
    obj.spawnDirection = 0;
    obj = instance_create(ulx, ury + 8, o08_mgSpawner);
    obj.spawnTimer = 480;
    obj.spawnType = obj.SPAWN_ENEMY_RANDOM_SPEED;
    obj.spawnDirection = 0;
    obj = instance_create(urx, ury, o08_mgPlayer);
    obj.image_index = 5;
    obj.moveType = obj.MOVE_STATIC;
    obj = instance_create(urx, ury + 4, o08_mgPlayer);
    obj.image_index = 5;
    obj.moveType = obj.MOVE_STATIC;
    obj = instance_create(urx, ury + 8, o08_mgPlayer);
    obj.image_index = 5;
    obj.moveType = obj.MOVE_STATIC;
}
else if (gameToLoad == MG_SNIPER)
{
    scoreType = SCORE_BY_KILL;
    scoreMult = 5;
    obj = instance_create(centerX, dly, o08_mgPlayer);
    obj.image_index = 13;
    obj.moveType = obj.MOVE_HORZ_SMOOTH;
    obj.shootType = obj.SHOOT_UP;
    
    for (var i = 0; i < 3; i++)
    {
        if (i == 0)
        {
            obj = instance_create(playX, playY, o08_mgEnemy);
            obj.image_index = 7;
            obj.gameOverOnDeath = true;
            obj.shootTimer = 30;
        }
        else if (i == 1)
        {
            obj = instance_create(urx - 4, playY + 4, o08_mgEnemy);
            obj.image_index = 3;
            obj.reincarnates = true;
            obj.shootTimer = 60;
        }
        else
        {
            obj = instance_create(playX, playY + 8, o08_mgEnemy);
            obj.image_index = 7;
            obj.gameOverOnDeath = true;
            obj.shootTimer = 90;
        }
        
        obj.sprite_index = s08_mg8x4;
        obj.origImageIndex = obj.image_index;
        obj.moveType = obj.MOVE_BAT;
        obj.animated = true;
        obj.hspeed = 0.5;
        obj.shootType = obj.SHOOT_STRAIGHT;
        obj.shootTimerMax = 120;
    }
}
else if (gameToLoad == MG_DODGE2)
{
    scoreType = SCORE_BY_COLLECT;
    scoreMult = 10;
    obj = instance_create(centerX, centerY + 6, o08_mgPlayer);
    obj.moveType = obj.MOVE_4WAY_SMOOTH;
    obj = instance_create(ulx, uly, o08_mgSpawner);
    obj.spawnTimer = 0;
    obj.spawnType = obj.SPAWN_ENEMY_BOUNCE;
    obj.spawnDirection = 315;
    obj = instance_create(urx, ury, o08_mgSpawner);
    obj.spawnTimer = 120;
    obj.spawnType = obj.SPAWN_COLLECT_BOUNCE;
    obj.spawnDirection = 225;
    obj = instance_create(drx, dry, o08_mgSpawner);
    obj.spawnTimer = 240;
    obj.spawnType = obj.SPAWN_ENEMY_BOUNCE;
    obj.spawnDirection = 135;
    obj = instance_create(dlx, dly, o08_mgSpawner);
    obj.spawnTimer = 360;
    obj.spawnType = obj.SPAWN_COLLECT_BOUNCE;
    obj.spawnDirection = 45;
}
else if (gameToLoad == MG_MINES)
{
    scoreType = SCORE_BY_COLLECT;
    scoreMult = 10;
    timer = 1;
    timerMax = 1;
}
else if (gameToLoad == MG_HOPPER)
{
    scoreType = SCORE_BY_COLLECT;
    timerMax = 240;
    timer = timerMax;
    scoreMult = 10;
    obj = instance_create(centerX, dry - 8, o08_mgPlayer);
    obj.sprite_index = s08_mg4x8;
    obj.image_index = 0;
    obj.origImageIndex = 0;
    obj.animated = true;
    obj.moveType = obj.MOVE_PLATFORMER;
    obj.dir = obj.DIR_RIGHT;
    
    for (var i = 0; i < widthTiles; i++)
    {
        obj = instance_create(playX + (i * 4), dly, o08_mgEnemy);
        obj.image_index = 2;
        obj.isWall = true;
    }
}
else if (gameToLoad == MG_RUNGUN)
{
    scoreType = SCORE_BY_KILL;
    timerMax = 40;
    timer = timerMax;
    scoreMult = 10;
    varC = 4;
    obj = instance_create(ulx + 4, dry - 8, o08_mgPlayer);
    obj.sprite_index = s08_mg4x8;
    obj.image_index = 0;
    obj.origImageIndex = 0;
    obj.animated = true;
    obj.moveType = obj.MOVE_PLATFORMER;
    obj.shootType = obj.SHOOT_4WAY;
    obj.rapidFire = true;
    obj.reloadTimerMax = 20;
    obj.dir = obj.DIR_RIGHT;
    
    for (var i = 0; i < widthTiles; i++)
    {
        obj = instance_create(playX + (i * 4), dry, o08_mgEnemy);
        obj.image_index = 2;
        obj.moveType = obj.MOVE_BULLET;
        obj.isWall = true;
    }
}
else if (gameToLoad == MG_ARENA)
{
    scoreType = SCORE_BY_KILL;
    scoreMult = 2;
    obj = instance_create(centerX, centerY + 6, o08_mgPlayer);
    obj.moveType = obj.MOVE_4WAY_SMOOTH;
    obj.shootType = obj.SHOOT_4WAY;
    obj.rapidFire = true;
    obj.reloadTimerMax = 10;
    obj = instance_create(ulx, uly, o08_mgSpawner);
    obj.spawnHP = 2;
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 0;
    obj.spawnType = obj.SPAWN_ENEMY_BOUNCE;
    obj.spawnDirection = 315;
    obj = instance_create(urx, ury, o08_mgSpawner);
    obj.spawnHP = 2;
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 60;
    obj = instance_create(drx, dry, o08_mgSpawner);
    obj.spawnHP = 2;
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 120;
    obj.spawnType = obj.SPAWN_ENEMY_BOUNCE;
    obj.spawnDirection = 135;
    obj = instance_create(dlx, dly, o08_mgSpawner);
    obj.spawnHP = 2;
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 180;
    obj = instance_create(urx, ury + 10, o08_mgEnemy);
    
    with (obj)
    {
        image_index = 19;
        invincible = true;
        shootType = SHOOT_STRAIGHT;
        shootDir = 180;
        shootTimerMax = 300;
        shootTimer = shootTimerMax;
    }
    
    obj = instance_create(dlx, dly - 10, o08_mgEnemy);
    
    with (obj)
    {
        image_index = 25;
        invincible = true;
        shootType = SHOOT_STRAIGHT;
        shootDir = 0;
        shootTimerMax = 300;
        shootTimer = shootTimerMax;
    }
}
else if (gameToLoad == MG_MELT)
{
    scoreType = SCORE_BY_TIME;
    scoreMult = 10;
    obj = instance_create(centerX, dry - 24, o08_mgPlayer);
    obj.sprite_index = s08_mg4x8;
    obj.image_index = 0;
    obj.origImageIndex = 0;
    obj.animated = true;
    obj.moveType = obj.MOVE_PLATFORMER;
    obj.dir = obj.DIR_RIGHT;
    obj = instance_create(playX, playY, o08_mgEnemy);
    obj.sprite_index = s08_mg8x4;
    obj.image_index = 3;
    obj.origImageIndex = obj.image_index;
    obj.reincarnates = true;
    obj.moveType = obj.MOVE_BAT;
    obj.animated = true;
    obj.hspeed = 0.5;
    
    for (var j = 0; j < 2; j++)
    {
        for (var i = 0; i < widthTiles; i++)
        {
            obj = instance_create(playX + (i * 4), dly - (j * 4), o08_mgEnemy);
            obj.image_index = 2;
            obj.isWall = true;
            obj.isFragile = true;
            obj.hp = 30;
        }
    }
}
else if (gameToLoad == MG_MORE)
{
    scoreType = SCORE_UNIQUE;
    scoreMult = 5;
    obj = instance_create(ulx, uly, o08_mgPlayer);
    obj.sprite_index = s08_mg8x8;
    obj.image_index = 0;
    obj.dir = obj.DIR_NONE;
    obj.moveType = obj.MOVE_CHOOSE_MORE;
    timer = 1;
    timerMax = 1;
}
else if (gameToLoad == MG_MASHIT)
{
    scoreType = SCORE_UNIQUE;
    timerMax = 480;
    timer = timerMax;
    gameOverOnTimer = true;
    obj = instance_create(centerX - 4, centerY + 4, o08_mgPlayer);
    obj.sprite_index = s08_mg8x8;
    obj.image_index = 9;
    obj.moveType = obj.MOVE_MASH;
}
else if (gameToLoad == MG_OBEY)
{
    scoreType = SCORE_UNIQUE;
    timerMax = 120;
    timer = timerMax;
    gameOverOnTimer = true;
    obj = instance_create(centerX - 4, centerY + 4, o08_mgPlayer);
    
    with (obj)
    {
        sprite_index = s08_mg8x8;
        image_index = rand(1, 4);
        moveType = MOVE_OBEY;
    }
}
else if (gameToLoad == MG_POOL)
{
    scoreType = SCORE_BY_COLLECT;
    scoreMult = 10;
    obj = instance_create(centerX, centerY + 8, o08_mgPlayer);
    
    with (obj)
        moveType = MOVE_POOLBALL;
    
    var n = 0;
    obj = instance_create(ulx + n, uly + n, o08_mgEnemy);
    obj.image_index = 10;
    obj = instance_create(urx - n, ury + n, o08_mgEnemy);
    obj.image_index = 10;
    obj = instance_create(dlx + n, dly - n, o08_mgEnemy);
    obj.image_index = 10;
    obj = instance_create(drx - n, dry - n, o08_mgEnemy);
    obj.image_index = 10;
    event_user(4);
}
else if (gameToLoad == MG_SKATER)
{
    scoreType = SCORE_BY_COLLECT;
    timerMax = 20;
    timer = timerMax;
    scoreMult = 10;
    obj = instance_create(centerX - 2, centerY - 4, o08_mgPlayer);
    
    with (obj)
        moveType = MOVE_SKATER;
}
else if (gameToLoad == MG_RACING)
{
    scoreType = SCORE_BY_TIME;
    timerMax = 20;
    timer = timerMax;
    obj = instance_create(centerX - 2, centerY - 4, o08_mgPlayer);
    
    with (obj)
        moveType = MOVE_SKATER;
}
else if (gameToLoad == MG_SWORD2)
{
    scoreType = SCORE_BY_KILL;
    scoreMult = 5;
    obj = instance_create(centerX, centerY, o08_mgPlayer);
    obj.hasSword = true;
    obj.moveType = obj.MOVE_4WAY_AUTO;
    obj = instance_create(centerX, centerY, o08_mgPlayerShot);
    obj.isSword = true;
    obj = instance_create(ulx, uly, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 0;
    obj = instance_create(urx, ury, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 0;
    obj = instance_create(drx, dry, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 120;
    obj = instance_create(dlx, dly, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 120;
    
    for (var j = 0; j < 2; j++)
    {
        for (var i = 0; i < 10; i++)
        {
            if (i != 4 && i != 5)
            {
                obj = instance_create(ulx + 4 + (i * 4), uly + 4 + (j * 4), o08_mgEnemy);
                obj.image_index = 3;
                obj.isWall = true;
                obj = instance_create(ulx + 4 + (i * 4), (dly - 8) + (j * 4), o08_mgEnemy);
                obj.image_index = 3;
                obj.isWall = true;
            }
        }
    }
}
else if (gameToLoad == MG_CHERRY)
{
    scoreType = SCORE_UNIQUE;
    timerMax = 60;
    timer = timerMax;
    scoreMult = 10;
    obj = instance_create(centerX - 4, centerY + 4, o08_mgPlayer);
    obj.sprite_index = s08_mg8x8;
    obj.image_index = 11;
    obj.moveType = obj.MOVE_CHERRY;
}
else if (gameToLoad == MG_BOSS)
{
    scoreType = SCORE_DECREMENT;
    currScore = 300;
    timerMax = 60;
    timer = timerMax;
    obj = instance_create(ulx + 4, centerY + 4, o08_mgPlayer);
    obj.image_index = 14;
    obj.moveType = obj.MOVE_4WAY_SMOOTH;
    obj.shootType = obj.SHOOT_RIGHT;
    obj.rapidFire = true;
    obj = instance_create(urx - 4, centerY + 4, o08_mgEnemy);
    
    with (obj)
    {
        sprite_index = s08_mg8x8;
        image_index = 17;
        hp = 100;
        gameOverOnDeath = true;
        shootType = SHOOT_SPREAD;
        shootDir = 180;
        shootTimerMax = 120;
        shootTimer = shootTimerMax;
    }
    
    obj = instance_create(urx - 4, ury + 4, o08_mgEnemy);
    
    with (obj)
    {
        image_index = 10;
        hp = 30;
        shootType = SHOOT_PLAYER;
        shootTimerMax = 60;
        shootTimer = shootTimerMax;
    }
    
    obj = instance_create(urx - 4, dry - 4, o08_mgEnemy);
    
    with (obj)
    {
        image_index = 10;
        hp = 30;
        shootType = SHOOT_PLAYER;
        shootTimerMax = 60;
        shootTimer = shootTimerMax;
    }
    
    obj = instance_create(urx - 8, ury + 4, o08_mgEnemy);
    obj.image_index = 3;
    obj.hp = 10;
    obj = instance_create(urx - 8, dry - 4, o08_mgEnemy);
    obj.image_index = 3;
    obj.hp = 10;
    obj = instance_create(urx - 4, ury + 8, o08_mgEnemy);
    obj.image_index = 3;
    obj.hp = 10;
    obj = instance_create(urx - 4, dry - 8, o08_mgEnemy);
    obj.image_index = 3;
    obj.hp = 10;
}
else if (gameToLoad == MG_MIMIC)
{
    scoreType = SCORE_BY_TIME;
    scoreMult = 5;
    obj = instance_create(ulx, centerY + 8, o08_mgPlayer);
    obj = instance_create(ulx + 28, centerY + 8, o08_mgPlayer);
    
    for (var i = 0; i < 8; i++)
    {
        obj = instance_create(centerX - 4, uly + (i * 4), o08_mgEnemy);
        obj.image_index = 2;
        obj.isWall = true;
        obj = instance_create(centerX, uly + (i * 4), o08_mgEnemy);
        obj.image_index = 2;
        obj.isWall = true;
    }
    
    obj = instance_create(ulx, uly, o08_mgSpawner);
    obj.spawnTimer = 0;
    obj.spawnMoveSpeed = 60;
    obj = instance_create(ulx + 8, uly + 8, o08_mgEnemy);
    obj.image_index = 2;
    obj.isWall = true;
    obj = instance_create(drx, dry, o08_mgSpawner);
    obj.spawnTimer = 240;
    obj.spawnMoveSpeed = 60;
    obj = instance_create(drx - 8, dry - 8, o08_mgEnemy);
    obj.image_index = 2;
    obj.isWall = true;
}
else if (gameToLoad == MG_WEEDS)
{
    scoreType = SCORE_BY_TIME;
    timerMax = 120;
    timer = timerMax;
    scoreMult = 2;
    obj = instance_create(ulx + 4, centerY + 4, o08_mgPlayer);
    obj.image_index = 11;
    obj.moveType = obj.MOVE_4WAY_SMOOTH;
    obj.shootType = obj.SHOOT_RIGHT;
    obj.rapidFire = true;
}
else if (gameToLoad == MG_CROWD)
{
    scoreType = SCORE_BY_KILL;
    timerMax = 20;
    timer = timerMax;
    scoreMult = 5;
    obj = instance_create(ulx + 4, centerY + 4, o08_mgPlayer);
    obj.image_index = 11;
    obj.moveType = obj.MOVE_4WAY_SMOOTH;
    obj.shootType = obj.SHOOT_RIGHT;
    obj.rapidFire = true;
}
else if (gameToLoad == MG_TELEMI)
{
    scoreType = SCORE_BY_COLLECT;
    scoreMult = 10;
    timer = 1;
    timerMax = 1;
}
else if (gameToLoad == MG_TELEPO)
{
    scoreType = SCORE_BY_TIME;
    timerMax = 120;
    timer = timerMax;
    scoreMult = 5;
    obj = instance_create(centerX + 4, centerY + 4, o08_mgPlayer);
    obj.image_index = 11;
    obj.moveType = obj.MOVE_TELEPORT;
}
else if (gameToLoad == MG_PUSHEM)
{
    scoreType = SCORE_BY_TIME;
    timerMax = 20;
    timer = timerMax;
    scoreMult = 10;
    obj = instance_create(ulx + 4, centerY + 4, o08_mgPlayer);
    obj.image_index = 11;
    obj.moveType = obj.MOVE_4WAY_SMOOTH;
    obj.shootType = obj.SHOOT_RIGHT;
    obj.rapidFire = true;
    
    for (var i = 0; i < heightTiles; i++)
    {
        obj = instance_create(urx, playY + (i * 4), o08_mgEnemy);
        
        with (obj)
        {
            image_index = 10;
            hp = 30;
            moveType = MOVE_BULLET;
            hspeed = -0.1;
            shootType = SHOOT_PLAYER;
            shootTimerMax = 60;
            shootTimer = shootTimerMax;
            invincible = true;
            knockbackWhenShot = 4;
        }
    }
}
else if (gameToLoad == MG_COINS)
{
    scoreType = SCORE_BY_COLLECT;
    timerMax = 5;
    timer = timerMax;
    scoreMult = 2;
    varC = 20;
    obj = instance_create(centerX, dly, o08_mgPlayer);
    obj.image_index = 13;
    obj.moveType = obj.MOVE_HORZ_SMOOTH;
}
else if (gameToLoad == MG_BOSS2)
{
    scoreType = SCORE_DECREMENT;
    currScore = 500;
    timerMax = 60;
    timer = timerMax;
    obj = instance_create(ulx + 4, centerY + 4, o08_mgPlayer);
    obj.image_index = 14;
    obj.moveType = obj.MOVE_4WAY_SMOOTH;
    obj.shootType = obj.SHOOT_RIGHT;
    obj.rapidFire = true;
    obj = instance_create(urx - 4, centerY + 4, o08_mgEnemy);
    
    with (obj)
    {
        sprite_index = s08_mg8x8;
        image_index = 17;
        hp = 100;
        gameOverOnDeath = true;
        shootType = SHOOT_SPREAD;
        shootDir = 180;
        shootTimerMax = 120;
        shootTimer = shootTimerMax;
    }
    
    for (var i = 0; i < 8; i++)
    {
        if (i == 1 || i == 6)
            continue;
        
        if (i != 3 && i != 4)
        {
            obj = instance_create(urx - 12, ury + (i * 4), o08_mgEnemy);
            obj.image_index = 11;
            obj.hp = 100;
        }
        else
        {
            obj = instance_create(urx - 12, ury + (i * 4), o08_mgEnemy);
            obj.image_index = 17;
            obj.hp = 10;
        }
    }
    
    for (var i = 0; i < 8; i++)
    {
        if (i == 1 || i == 6)
        {
            obj = instance_create(urx - 8, ury + (i * 4), o08_mgEnemy);
            obj.image_index = 17;
            obj.hp = 10;
        }
        else if (i != 3 && i != 4)
        {
            obj = instance_create(urx - 8, ury + (i * 4), o08_mgEnemy);
            obj.image_index = 11;
            obj.hp = 100;
        }
        else
        {
            obj = instance_create(urx - 8, ury + (i * 4), o08_mgEnemy);
            obj.image_index = 17;
            obj.hp = 10;
        }
    }
    
    for (var i = 0; i < 8; i++)
    {
        if (i == 1 || i == 6)
        {
            obj = instance_create(urx - 4, ury + (i * 4), o08_mgEnemy);
            
            with (obj)
            {
                image_index = 24;
                hp = 20;
                shootType = SHOOT_STRAIGHT;
                shootDir = 180;
                shootTimerMax = 200;
                shootTimer = shootTimerMax;
            }
        }
        else if (i != 3 && i != 4)
        {
            obj = instance_create(urx - 4, ury + (i * 4), o08_mgEnemy);
            obj.image_index = 3;
            obj.hp = 10;
        }
    }
    
    for (var i = 0; i < 8; i++)
    {
        if (i == 0 || i == 7)
        {
            obj = instance_create(urx, ury + (i * 4), o08_mgEnemy);
            
            with (obj)
            {
                image_index = 10;
                hp = 30;
                shootType = SHOOT_PLAYER;
                shootTimerMax = 120;
                shootTimer = shootTimerMax;
            }
        }
        else if (i != 3 && i != 4)
        {
            obj = instance_create(urx, ury + (i * 4), o08_mgEnemy);
            obj.image_index = 3;
            obj.hp = 10;
        }
    }
}
else if (gameToLoad == MG_BOSS3)
{
    scoreType = SCORE_DECREMENT;
    currScore = 800;
    timerMax = 20;
    timer = timerMax;
    obj = instance_create(ulx + 4, centerY + 4, o08_mgPlayer);
    obj.image_index = 14;
    obj.moveType = obj.MOVE_4WAY_SMOOTH;
    obj.shootType = obj.SHOOT_RIGHT;
    obj.rapidFire = true;
    obj = instance_create(urx - 4, centerY + 4, o08_mgEnemy);
    
    with (obj)
    {
        sprite_index = s08_mg8x8;
        image_index = 17;
        hp = 100;
        gameOverOnDeath = true;
        shootType = SHOOT_PLAYER;
        shootTimerMax = 60;
        shootTimer = shootTimerMax;
    }
    
    obj = instance_create(urx - 8, ury + 12, o08_mgEnemy);
    
    with (obj)
    {
        image_index = 3;
        hp = 30;
    }
    
    obj = instance_create(urx - 8, dry - 12, o08_mgEnemy);
    
    with (obj)
    {
        image_index = 3;
        hp = 30;
    }
    
    obj = instance_create(urx - 12, ury + 12, o08_mgEnemy);
    
    with (obj)
    {
        image_index = 19;
        hp = 30;
        shootType = SHOOT_STRAIGHT;
        shootDir = 180;
        shootTimerMax = 60;
        shootTimer = shootTimerMax;
    }
    
    obj = instance_create(urx - 12, dry - 12, o08_mgEnemy);
    
    with (obj)
    {
        image_index = 19;
        hp = 30;
        shootType = SHOOT_STRAIGHT;
        shootDir = 180;
        shootTimerMax = 60;
        shootTimer = shootTimerMax;
    }
    
    obj = instance_create(urx - 4, ury + 8, o08_mgEnemy);
    
    with (obj)
    {
        image_index = 24;
        hp = 20;
        shootType = SHOOT_STRAIGHT;
        shootDir = 180;
        shootTimerMax = 60;
        shootTimer = shootTimerMax;
    }
    
    obj = instance_create(urx - 4, dry - 8, o08_mgEnemy);
    
    with (obj)
    {
        image_index = 24;
        hp = 20;
        shootType = SHOOT_STRAIGHT;
        shootDir = 180;
        shootTimerMax = 60;
        shootTimer = shootTimerMax;
    }
}
else if (gameToLoad == MG_EYESPY)
{
    scoreType = SCORE_SCENE;
    scoreMult = 10;
    obj = instance_create(playX, playY, o08_mgScene);
    
    with (obj)
    {
        scene = SCENE_EYESPY;
        px = dlx;
        py = dly - 8;
    }
}
else if (gameToLoad == MG_ALIENS)
{
    scoreType = SCORE_SCENE;
    scoreMult = 5;
    obj = instance_create(playX, playY, o08_mgScene);
    
    with (obj)
        scene = SCENE_ALIENS;
}
else if (gameToLoad == MG_DROPS)
{
    scoreType = SCORE_SCENE;
    scoreMult = 10;
    obj = instance_create(playX, playY, o08_mgScene);
    
    with (obj)
        scene = SCENE_DROPS;
}
else if (gameToLoad == MG_BOUNCY)
{
    scoreType = SCORE_BY_COLLECT;
    timerMax = 240;
    timer = timerMax;
    scoreMult = 10;
    obj = instance_create(centerX, centerY, o08_mgPlayer);
    obj.image_index = 11;
    obj.moveType = obj.MOVE_BOUNCY;
    
    for (var i = 0; i < widthTiles; i++)
    {
        obj = instance_create(playX + (i * 4), dly, o08_mgEnemy);
        obj.image_index = 2;
        obj.isWall = true;
    }
}
else if (gameToLoad == MG_DUEL)
{
    scoreType = SCORE_SCENE;
    scoreMult = 5;
    obj = instance_create(playX, playY, o08_mgScene);
    
    with (obj)
        scene = SCENE_DUEL;
}
else if (gameToLoad == MG_STRIKE)
{
    scoreType = SCORE_SCENE;
    scoreMult = 5;
    obj = instance_create(playX, playY, o08_mgScene);
    
    with (obj)
    {
        scene = SCENE_STRIKE;
        px = x;
        py = y;
        ex = urx - 4;
        ey = dry - 4;
    }
}
else if (gameToLoad == MG_BIRD)
{
    scoreType = SCORE_BY_COLLECT;
    timerMax = 80;
    timer = timerMax;
    scoreMult = 5;
    obj = instance_create(centerX - 4, playY, o08_mgPlayer);
    obj.sprite_index = s08_mg8x4;
    obj.image_index = 5;
    obj.moveType = obj.MOVE_FLAP;
    
    for (var i = 0; i < widthTiles; i++)
    {
        obj = instance_create(playX + (i * 4), dly, o08_mgEnemy);
        obj.image_index = 4;
    }
}
else if (gameToLoad == MG_PLATS)
{
    scoreType = SCORE_BY_COLLECT;
    timerMax = 30;
    timer = timerMax;
    scoreMult = 5;
    obj = instance_create(centerX, centerY, o08_mgPlayer);
    obj.image_index = 11;
    obj.moveType = obj.MOVE_BOUNCY;
    obj.bounceHeight = 1.2;
    
    for (var i = 0; i < widthTiles; i++)
    {
        obj = instance_create(playX + (i * 4), dly - 4, o08_mgEnemy);
        obj.image_index = 2;
        obj.moveType = obj.MOVE_BULLET;
        obj.hspeed = -0.5;
        obj.isWall = true;
    }
    
    for (var i = 0; i < widthTiles; i++)
    {
        obj = instance_create(playX + (i * 4), dly, o08_mgEnemy);
        obj.image_index = 4;
    }
}
else if (gameToLoad == MG_WANTED)
{
    scoreType = SCORE_BY_COLLECT;
    scoreMult = 10;
    var player = instance_create(centerX, centerY, o08_mgPlayer);
    
    with (player)
        moveType = MOVE_WORM;
    
    event_user(4);
}
else if (gameToLoad == MG_DEFEND)
{
    scoreType = SCORE_BY_KILL;
    timerMax = 240;
    timer = 60;
    scoreMult = 5;
    obj = instance_create(playX, playY, o08_mgScene);
    
    with (obj)
        scene = SCENE_DEFEND;
}
else if (gameToLoad == MG_MUGS)
{
    scoreType = SCORE_SCENE;
    scoreMult = 10;
    obj = instance_create(playX, playY, o08_mgScene);
    
    with (obj)
    {
        scene = SCENE_MUGS;
        sceneTimerMax = 600;
        sceneTimer = sceneTimerMax;
    }
}
else if (gameToLoad == MG_SEARCH)
{
    scoreType = SCORE_SCENE;
    scoreMult = 10;
    obj = instance_create(playX, playY, o08_mgScene);
    
    with (obj)
    {
        scene = SCENE_SEARCH;
        ex = rand(x + 16, x + 40);
        ey = rand(y, y + 24);
        sceneTimerMax = 360;
        sceneTimer = sceneTimerMax;
    }
}
else if (gameToLoad == MG_FIND)
{
    scoreType = SCORE_SCENE;
    scoreMult = 10;
    obj = instance_create(playX, playY, o08_mgScene);
    
    with (obj)
    {
        scene = SCENE_FIND;
        px = 0;
        py = 0;
        ex = rand(0, 5);
        ey = rand(0, 3);
    }
}
else if (gameToLoad == MG_STEP)
{
    scoreType = SCORE_SCENE;
    scoreMult = 10;
    obj = instance_create(playX, playY, o08_mgScene);
    
    with (obj)
    {
        scene = SCENE_STEP;
        px = 0;
        ex = urx - 4;
        ey = dry - 4;
    }
}
else if (gameToLoad == MG_HEARTS)
{
    scoreType = SCORE_SCENE;
    scoreMult = 10;
    obj = instance_create(playX, playY, o08_mgScene);
    
    with (obj)
    {
        scene = SCENE_HEARTS;
        sceneTimerMax = 120;
        px = 0;
        py = 0;
        
        for (var j = 0; j < 4; j++)
        {
            for (var i = 0; i < 6; i++)
                grid[i + (j * 6)] = rand(0, 4);
        }
        
        varA = 0;
        varB = 0;
        varC = 4;
        var n = rand(3, 5);
        var m = 0;
        
        for (var i = 0; i < n; i++)
        {
            m = rand(0, 5) + (rand(0, 3) * 6);
            
            if (grid[m] != 5)
            {
                grid[m] = 5;
                varA += 1;
            }
        }
    }
}
else if (gameToLoad == MG_FISHIN)
{
    scoreType = SCORE_BY_ENEMY_COLLISION;
    timerMax = 240;
    timer = timerMax;
    obj = instance_create(centerX - 2, playY, o08_mgPlayer);
    obj.sprite_index = s08_mg8x8;
    obj.image_index = 39;
    obj.moveType = obj.MOVE_4WAY_SMOOTH;
    
    if (rand(1, 2) == 1)
        obj.dir = obj.DIR_LEFT;
    else
        obj.dir = obj.DIR_RIGHT;
}
else if (gameToLoad == MG_TURRET)
{
    scoreType = SCORE_BY_KILL;
    scoreMult = 2;
    obj = instance_create(centerX - 2, centerY + 6, o08_mgPlayer);
    obj.moveType = obj.MOVE_TURRET;
    obj.direction = 90;
    var spd = 40;
    obj = instance_create(ulx, uly, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 0;
    obj.spawnMoveSpeed = spd;
    obj = instance_create(ulx + 22, uly, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 30;
    obj.spawnMoveSpeed = spd;
    obj = instance_create(urx, ury, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 60;
    obj.spawnMoveSpeed = spd;
    obj = instance_create(urx, ury + 14, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 90;
    obj.spawnMoveSpeed = spd;
    obj = instance_create(drx, dry, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 120;
    obj.spawnMoveSpeed = spd;
    obj = instance_create(drx - 22, dry, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 150;
    obj.spawnMoveSpeed = spd;
    obj = instance_create(dlx, dly, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 180;
    obj.spawnMoveSpeed = spd;
    obj = instance_create(dlx, dly - 14, o08_mgSpawner);
    obj.spawnTimerMax = 240;
    obj.spawnTimer = 210;
    obj.spawnMoveSpeed = spd;
}
