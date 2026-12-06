if (!instance_exists(o09__Game))
    exit;

if (approaching)
{
    o09__Game.numEnemyApproach -= 1;
    
    if (o09__Game.numEnemyApproach < 0)
        o09__Game.numEnemyApproach = 0;
    
    approaching = false;
}

if (countsAsKill && y > (camera_get_view_y(view_get_camera(0)) - 16) && (y < (camera_get_view_y(view_get_camera(0)) + 216 + 16) || deathDrop))
{
    if (o09__Game.survivalMode)
    {
        if (instance_exists(o09_SurvivalGen))
            o09_SurvivalGen.killCount += 1;
    }
    else
    {
        o09__Game.killCount += 1;
        o09__Game.debugEnemyKilledType = type;
        
        if (size > 0)
            o09__Game.killCountBig += 1;
    }
}

if (type == ENEMY_BOMBER && o09__Game.state >= 0 && (o09__Game.state < 300 || o09__Game.survivalMode))
{
    event_user(0);
    scr09_CreateExplosion(x, y);
}

if (type == ENEMY_UFO && o09__Game.state >= 0 && (o09__Game.state < 300 || o09__Game.survivalMode))
{
    scr09_CreateExplosion(x, y);
    obj = instance_create(x, y, o09_iCash);
    obj.subtype = 2;
    obj.value = 10;
}

if (type == ENEMY_SCARED && o09__Game.survivalMode && x > camera_get_view_x(view_get_camera(0)) && x < (camera_get_view_x(view_get_camera(0)) + 384))
{
    if (o09__Game.wave > 32)
        n = rand(1, 2);
    else
        n = rand(1, 3);
    
    if (item == 0)
    {
        if (n == 1)
            obj = instance_create(x, y, o09_iPipe);
        else if (n == 2)
            obj = instance_create(x, y, o09__iMolotovPickup);
        else
            obj = instance_create(x, y, o09_iFood);
    }
    else if (item == 1)
    {
        if (n == 1)
        {
            obj = instance_create(x, y, o09_iChainsaw);
        }
        else if (n == 2)
        {
            obj = instance_create(x, y, o09__npcDog);
        }
        else
        {
            obj = instance_create(x, y, o09_iFood);
            obj.subtype = 1;
            obj.value = 40;
        }
    }
    else if (n == 1)
    {
        obj = instance_create(x, y, o09_iShotgun);
    }
    else if (n == 2)
    {
        obj = instance_create(x, y, o09_iChainsaw);
    }
    else
    {
        obj = instance_create(x, y, o09_iFood);
        obj.subtype = 2;
        obj.value = 60;
    }
}

if (type == ENEMY_TENTACLE)
    instance_create(x, y, o09_eOctoRemains);
