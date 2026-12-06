if (!verify(o08_mg_Mas))
    exit;

if (!verify(o08_mgPlayer))
    exit;

if (o08_mg_Mas.state == o08_mg_Mas.MGSTATE_GAME_OVER)
    exit;

if (spawnTimer > 0)
{
    spawnTimer -= 1;
}
else
{
    if (spawnType == SPAWN_ENEMY_BASIC)
    {
        if (!instance_place(x, y, o08_mgEnemy))
        {
            var enemy = instance_create(x, y, o08_mgEnemy);
            enemy.hp = spawnHP;
            enemy.moveType = enemy.MOVE_4WAY;
            
            if (spawnMoveSpeed >= 0)
            {
                if (usesGlobalDifficultyLevel)
                    enemy.moveSpeed = max(2, spawnMoveSpeed - (o08_mg_Mas.level * 2));
                else
                    enemy.moveSpeed = spawnMoveSpeed;
                
                enemy.moveTimer = enemy.moveSpeed;
            }
        }
    }
    else if (spawnType == SPAWN_BALL)
    {
        var obj = instance_create(x, y, o08_mgPlayerShot);
        obj.hp = spawnHP;
        
        with (obj)
        {
            bounces = true;
            direction = other.spawnDirection;
            speedMax = 0.5;
            speed = speedMax;
            bouncesLeftSide = true;
            bouncesRightSide = true;
            bouncesTopSide = true;
        }
    }
    else if (spawnType == SPAWN_ENEMY_RANDOM_SPEED)
    {
        if (!instance_place(x, y, o08_mgEnemy))
        {
            var enemy = instance_create(x, y, o08_mgEnemy);
            enemy.hp = spawnHP;
            enemy.direction = spawnDirection;
            enemy.speed = rand(1, 5) * 0.2;
            enemy.moveType = enemy.MOVE_BULLET;
        }
    }
    else if (spawnType == SPAWN_ENEMY_BOUNCE)
    {
        if (!instance_place(x, y, o08_mgEnemy))
        {
            var enemy = instance_create(x, y, o08_mgEnemy);
            enemy.hp = spawnHP;
            enemy.direction = spawnDirection;
            enemy.speed = rand(1, 3) * 0.2;
            enemy.moveType = enemy.MOVE_BOUNCE;
        }
    }
    else if (spawnType == SPAWN_COLLECT_BOUNCE)
    {
        var obj = instance_create(x, y, o08_mgPlayerShot);
        
        with (obj)
        {
            collectible = true;
            bounces = true;
            direction = other.spawnDirection;
            speedMax = 0.5;
            speed = speedMax;
            bouncesLeftSide = true;
            bouncesRightSide = true;
            bouncesTopSide = true;
            bouncesBottomSide = true;
        }
    }
    else if (spawnType == SPAWN_ENEMY_CHASE)
    {
        if (!instance_place(x, y, o08_mgEnemy))
        {
            var enemy = instance_create(x, y, o08_mgEnemy);
            enemy.moveType = enemy.MOVE_CHASE;
            enemy.chaseTarget = o08_mgPlayer;
            enemy.walkSpeed = 0.1;
        }
    }
    
    if (destroyOnSpawn)
        instance_destroy();
    else
        spawnTimer = spawnTimerMax;
}
