event_inherited();
invincibility = 9999;

if (delayCount > 0)
{
    delayCount -= 1;
    exit;
}

if (state == 0)
{
    if (direction == 0 && x >= 384)
        direction = 180;
    else if (direction == 180 && x <= 0)
        direction = 0;
    
    if (genTimer > 0)
    {
        genTimer -= 1;
    }
    else if (x > 32 && x < 352)
    {
        if (escalate && genTimerMax > 10)
            genTimerMax -= escalateChange;
        
        genTimer = genTimerMax;
        
        if (enemyType == 0)
        {
            instance_create(x, y, o17_Fly);
            numEnemies -= 1;
        }
        else if (enemyType == 1)
        {
            var obj = instance_create(x, y, o17_EnemyGen);
            obj.state = 1;
            obj.alarm[0] = 1;
            obj.genTimerMax = 20;
            numEnemies -= 1;
        }
        else if (enemyType == 2)
        {
            instance_create(x, y, o17_Squito);
            numEnemies -= 1;
        }
        else if (enemyType == 3)
        {
            instance_create(x, y, o17_Heli);
            numEnemies -= 1;
        }
        else if (enemyType == 4)
        {
            instance_create(x, y, o17_AsteroidBig);
        }
        else if (enemyType == 5)
        {
            instance_create(x, y, o17_Asteroid);
        }
        else if (enemyType == 6)
        {
            instance_create(x, y, o17_Star);
        }
        else if (enemyType == 7)
        {
            instance_create(x, y, o17_Ladybug);
            numEnemies -= 1;
        }
        else if (enemyType == 8)
        {
            var obj = instance_create(x, y, o17_EnemyGen);
            obj.state = 1;
            obj.alarm[1] = 1;
            obj.genTimerMax = 20;
            numEnemies -= 1;
        }
        else if (enemyType == 9)
        {
            instance_create(x, y, o17_Locust);
            numEnemies -= 1;
        }
        else if (enemyType == 10)
        {
            var j = x % 8;
            instance_create((camera_get_view_x(view_get_camera(0)) + 24) - 48, camera_get_view_y(view_get_camera(0)) - 48, o17_Barrier);
            
            for (var i = 0; i < 8; i++)
            {
                if (i == j)
                    instance_create(camera_get_view_x(view_get_camera(0)) + 24 + (48 * i), camera_get_view_y(view_get_camera(0)) - 48, o17_BarrierWeak);
                else
                    instance_create(camera_get_view_x(view_get_camera(0)) + 24 + (48 * i), camera_get_view_y(view_get_camera(0)) - 48, o17_Barrier);
            }
            
            numEnemies -= 1;
        }
        else if (enemyType == 11)
        {
            var j = x % 8;
            var obj = instance_create((camera_get_view_x(view_get_camera(0)) + 24) - 48, camera_get_view_y(view_get_camera(0)) - 48, o17_Barrier);
            obj.moveCountMax = 30;
            
            for (var i = 0; i < 8; i++)
            {
                if (i == j)
                    obj = instance_create(camera_get_view_x(view_get_camera(0)) + 24 + (48 * i), camera_get_view_y(view_get_camera(0)) - 48, o17_BarrierWeak);
                else
                    obj = instance_create(camera_get_view_x(view_get_camera(0)) + 24 + (48 * i), camera_get_view_y(view_get_camera(0)) - 48, o17_Barrier);
                
                obj.moveCountMax = 30;
            }
            
            numEnemies -= 1;
        }
        else if (enemyType == 12)
        {
            if (x > 192)
                instance_create(camera_get_view_x(view_get_camera(0)) + 384 + 32, camera_get_view_y(view_get_camera(0)) + 216, o17_Hornet);
            else
                instance_create(-32, camera_get_view_y(view_get_camera(0)) + 216, o17_Hornet);
            
            numEnemies -= 1;
        }
    }
}
else if (state == 1)
{
}

if (numEnemies == 0)
    instance_destroy();
