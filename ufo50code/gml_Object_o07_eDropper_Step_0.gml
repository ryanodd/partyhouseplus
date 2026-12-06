if (scr07_CheckEnemyFreeze(true, true, false))
    exit;

event_inherited();

if (instance_exists(oTextBox) || o07__Game.cutsceneActive)
    exit;

if (instance_exists(o07_Player) && (scrOnScreenEx(24) || enemyDrop == o07_eHoming))
{
    if (ds_list_size(spawnList) < spawnMaxDrop && instance_number(enemyDrop) < spawnMaxTotal && ((o07_Player.y > y && image_yscale == 1) || (o07_Player.y < y && image_yscale == -1)))
    {
        if (moveCount > 0)
            moveCount--;
        
        if (moveCount == 30)
        {
            with (o07__Game)
                scrSfx(soundDropperOpen, 40, false, false);
        }
        
        if (moveCount == 0 && abs(o07_Player.x - x) < 240)
        {
            moveCount = moveCountMax;
            var _enemy = instance_create(x, y + (8 * image_yscale), enemyDrop);
            ds_list_add(spawnList, _enemy);
            
            with (o07_EnemyRespawner)
            {
                if (owner == _enemy)
                    instance_destroy();
            }
            
            if (enemyDrop == o07_eFly)
                _enemy.state = 1;
            
            if (enemyDrop == o07_eBeetle)
                _enemy.image_yscale = image_yscale;
            
            if (enemyDrop == o07_eFly || enemyDrop == o07_eGravEater || enemyDrop == o07_eGravEater2)
                _enemy.vspeed = dropForce * image_yscale;
            
            if (enemyDrop == o07_eHoming)
            {
                with (o07__Game)
                    scrSfx(soundEnemyHomingShot, 40, false, false);
                
                _enemy.vspeed = dropForce * image_yscale;
                
                if ((o07_Player.x < x && image_yscale == 1) || (o07_Player.x > x && image_yscale == -1))
                    _enemy.turnClockwise = true;
                else
                    _enemy.turnClockwise = false;
            }
            
            if (enemyDrop == o07_eWallCrawlL || enemyDrop == o07_eWallCrawlR)
            {
                spawnMaxDrop = 1;
                _enemy.depth = depth - 2;
                _enemy.direction = scrChoose(90, 270);
            }
        }
    }
    else if (moveCount > (moveCountMax - 60))
    {
        moveCount -= 1;
    }
}

for (var _i = 0; _i < ds_list_size(spawnList); _i++)
{
    if (!instance_exists(ds_list_find_value(spawnList, _i)))
    {
        ds_list_delete(spawnList, _i);
        _i = 0;
    }
}

if (moveCount > (moveCountMax - 60) || moveCount < 30)
{
    if (image_yscale == 1)
        weakSpot = 3;
    else
        weakSpot = 1;
}
else
{
    weakSpot = 4;
}
