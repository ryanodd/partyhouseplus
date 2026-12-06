if (keyboard_check_pressed(ord("1")))
{
    with (o47__pEnemy)
        instance_destroy();
    
    event_user(1);
    
    if (level != 0)
        enemyNum = 0;
    else
        enemyNum = checkpoint;
    
    level = 0;
    scr47_EnemySpawnList(level);
    scrBGM(stageBGM[level]);
    alarm[0] = 1;
}

if (keyboard_check_pressed(ord("2")))
{
    with (o47__pEnemy)
        instance_destroy();
    
    event_user(1);
    
    if (level != 1)
        enemyNum = 0;
    else
        enemyNum = checkpoint;
    
    level = 1;
    scr47_EnemySpawnList(level);
    scrBGM(stageBGM[level]);
    alarm[0] = 1;
}

if (keyboard_check_pressed(ord("3")))
{
    with (o47__pEnemy)
        instance_destroy();
    
    event_user(1);
    
    if (level != 2)
        enemyNum = 0;
    else
        enemyNum = checkpoint;
    
    level = 2;
    scr47_EnemySpawnList(level);
    scrBGM(stageBGM[level]);
    alarm[0] = 1;
}

if (keyboard_check_pressed(ord("4")))
{
    if (verify(o47_KingSquid))
    {
        with (o47_KingSquid)
            hp = 1;
    }
    else
    {
        with (o47__pEnemy)
            instance_destroy();
        
        with (o47_WhaleBreach)
            instance_destroy();
        
        event_user(1);
        
        if (level != 3)
            enemyNum = 0;
        else
            enemyNum = checkpoint;
        
        level = 3;
        scr47_EnemySpawnList(level);
        scrBGM(stageBGM[level]);
        alarm[0] = 1;
    }
}

if (keyboard_check_pressed(ord("5")))
    godMode = !godMode;

if (keyboard_check_pressed(ord("6")))
{
    with (o47__pEnemy)
        event_user(0);
}

if (keyboard_check_pressed(ord("7")))
{
    with (o47_Player)
        pscore = 500000;
}
