timer++;

if (instance_exists(o29_Player))
{
    playerX = o29_Player.x;
    playerY = o29_Player.y;
}

if (!onFire && !instance_place(x, y, o29__Water) && bonusCount && !wontSpawn)
{
    if ((dir == RIGHT && !instance_place(x + 1, y, oJPlat___Wall)) || (dir == LEFT && !instance_place(x - 1, y, oJPlat___Wall)))
    {
        var quantX = round(x / 96) * 96;
        
        if (playerX >= (quantX - TRIGGER_DISTANCE) && playerX <= (quantX + TRIGGER_DISTANCE))
        {
            if (!firesRightOffscreen && x <= (camera_get_view_x(view_get_camera(0)) - 16) && dir == RIGHT)
                timer = 0;
            
            if (timer >= TIME_TO_SPAWN)
            {
                timer = 0;
                var enemy = instance_create(x + 8, y + 8, o29_EnemyFlyer);
                
                if (instance_exists(enemy))
                {
                    if (dir == RIGHT)
                        enemy.faceDirection = 1;
                    else
                        enemy.faceDirection = -1;
                    
                    enemy.origin = id;
                }
            }
        }
        else
        {
            timer = 0;
        }
    }
    else
    {
        timer = 0;
    }
}

if (timer >= TIME_TO_SPAWN)
{
    timer = 0;
    wontSpawn = false;
}

if (instance_place(x, y, o29__Water))
    timer = 0;

if (onFire)
{
    if (scr29_Burn(210))
    {
        scr29_Explode(s29_Brick);
        instance_destroy();
        exit;
    }
    
    if ((burnCounter % 64) == 0)
    {
        scr29_Shrapnel(s29_EnemyPart, x + 8, y + 8, 3, -2, 1, -4);
        
        if (global.cheatID != 2)
            instance_create(x + 8, y + 8, o29_PointScore);
    }
}
