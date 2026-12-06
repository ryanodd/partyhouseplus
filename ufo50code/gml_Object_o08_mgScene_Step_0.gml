if (!verify(o08_mg_Mas))
    exit;

if (o08_mg_Mas.state == o08_mg_Mas.MGSTATE_GAME_OVER)
    exit;

scrGetInput(1);

if (scene == SCENE_EYESPY)
{
    if (gameTimer > 0)
    {
        gameTimer -= 1;
    }
    else
    {
        event_user(1);
        exit;
    }
    
    if (sceneTimer > 0)
    {
        sceneTimer -= 1;
    }
    else if (enemyState == 0)
    {
        enemyState = 1;
        sceneTimer = rand(30, 120);
    }
    else
    {
        enemyState = 0;
        sceneTimer = rand(60, 360);
    }
    
    if (enemyState == 1 && (holdLeft || holdRight))
    {
        event_user(1);
        exit;
    }
    
    if (pressLeft || pressRight)
    {
        playerToggle = true;
        playerTimer = playerTimerMax;
    }
    else if (holdLeft || holdRight)
    {
        if (playerTimer > 0)
        {
            playerTimer -= 1;
        }
        else
        {
            playerToggle = !playerToggle;
            playerTimer = playerTimerMax;
        }
    }
    
    if (holdLeft)
        px -= 0.5;
    else if (holdRight)
        px += 0.5;
    
    if (sceneState == 0 && px >= ((x + width) - 8))
    {
        sceneState = 1;
        event_user(0);
    }
    
    if (sceneState == 1 && px <= (x + 8))
    {
        sceneState = 0;
        event_user(0);
    }
    
    if (px < x)
        px = x;
    
    if (px > ((x + width) - 4))
        px = (x + width) - 4;
}
else if (scene == SCENE_ALIENS)
{
    if (gameTimer > 0)
    {
        gameTimer -= 1;
    }
    else
    {
        event_user(1);
        exit;
    }
    
    if (sceneState == -1)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            sceneState = 0;
            sceneTimer = sceneTimerMax;
            enemyState = 0;
            playerState = 0;
        }
    }
    else if (sceneState == 0)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            sceneState = 1;
            sceneTimer = sceneTimerMax;
        }
    }
    else if (sceneState == 1)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            sceneState = 2;
            sceneTimer = max(4, 60 - o08_mg_Mas.level);
            enemyState = scrChoose(1, 2, 3);
        }
    }
    else if (sceneState == 2)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            event_user(1);
            exit;
        }
    }
    
    if (holdLeft)
        px = -1;
    else if (holdRight)
        px = 1;
    else
        px = 0;
    
    if (fire1pressed || fire2pressed)
    {
        if (sceneState != 2)
        {
            event_user(1);
            exit;
        }
        else if (playerState == 0)
        {
            if (holdLeft)
            {
                playerState = 1;
                
                if (enemyState != 1)
                {
                    event_user(1);
                    exit;
                }
            }
            else if (holdRight)
            {
                playerState = 3;
                
                if (enemyState != 3)
                {
                    event_user(1);
                    exit;
                }
            }
            else
            {
                playerState = 2;
                
                if (enemyState != 2)
                {
                    event_user(1);
                    exit;
                }
            }
            
            event_user(0);
            sceneState = -1;
            sceneTimer = 30;
        }
    }
}
else if (scene == SCENE_DROPS)
{
    if (gameTimer > 0)
    {
        gameTimer -= 1;
    }
    else
    {
        event_user(1);
        exit;
    }
    
    if (sceneState == -1)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            playerState = 0;
            enemyState = 0;
            sceneState = 0;
            sceneTimerMax = rand(4, 10);
            sceneTimer = sceneTimerMax;
        }
    }
    else if (sceneState == 0)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            enemyState += 1;
            
            if (enemyState > 6)
            {
                sceneState = 1;
                sceneTimerMax = 2;
                sceneTimer = sceneTimerMax;
            }
            else
            {
                sceneTimer = sceneTimerMax;
            }
        }
    }
    else if (sceneState == 1)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            enemyState += 1;
            sceneTimer = sceneTimerMax;
        }
        
        if (enemyState > 16)
        {
            event_user(1);
            exit;
        }
    }
    
    if (playerState == 0)
    {
        if (fire1pressed || fire2pressed)
        {
            playerState = 1;
            
            if (enemyState == 11 || enemyState == 12)
            {
                event_user(0);
                enemyState = -1;
                sceneState = -1;
                playerState = 2;
                sceneTimer = 30;
            }
            else
            {
                event_user(1);
                exit;
            }
        }
    }
}
else if (scene == SCENE_DUEL)
{
    if (gameTimer > 0)
    {
        gameTimer -= 1;
    }
    else
    {
        event_user(1);
        exit;
    }
    
    if (sceneState == 0)
    {
        if (fire1pressed || fire2pressed)
        {
            sceneState = 2;
            sceneTimer = 60;
        }
        else if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            sceneState = 1;
            sceneTimer = max(20 - o08_mg_Mas.level, 2);
        }
    }
    else if (sceneState == 1)
    {
        if (fire1pressed || fire2pressed)
        {
            sceneState = 4;
            sceneTimer = 60;
        }
        else if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            sceneState = 3;
            sceneTimer = 60;
        }
    }
    else if (sceneState == 2)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            event_user(1);
            exit;
        }
    }
    else if (sceneState == 3)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            event_user(1);
            exit;
        }
    }
    else if (sceneState == 4)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            event_user(0);
            sceneState = 5;
            sceneTimer = 60;
        }
    }
    else if (sceneState == 5)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            sceneState = 6;
            sceneTimer = 60;
        }
    }
    else if (sceneState == 6)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            sceneState = 0;
            sceneTimer = rand(30, 120);
        }
    }
}
else if (scene == SCENE_STRIKE)
{
    if (gameTimer > 0)
    {
        gameTimer -= 1;
    }
    else
    {
        event_user(1);
        exit;
    }
    
    if (sceneState == 0)
    {
        if (enemyToggleTimer > 0)
        {
            enemyToggleTimer -= 1;
        }
        else
        {
            enemyToggle = !enemyToggle;
            enemyToggleTimer = enemyToggleTimerMax;
        }
        
        if (playerState == 0)
        {
            px += 0.5;
            
            if (px > (urx - 4))
            {
                px = urx - 4;
                playerState = 1;
            }
        }
        else if (playerState == 1)
        {
            px -= 0.5;
            
            if (px < x)
            {
                px = x;
                playerState = 0;
            }
        }
        
        if (enemyState == 0)
        {
            ex += (0.5 + (0.1 * o08_mg_Mas.level));
            
            if (ex > (urx - 4))
            {
                ex = urx - 4;
                enemyState = 1;
            }
        }
        else if (enemyState == 1)
        {
            ex -= (0.5 + (0.1 * o08_mg_Mas.level));
            
            if (ex < x)
            {
                ex = x;
                enemyState = 0;
            }
        }
        
        if (enemyState == 0 || enemyState == 1)
        {
            if (enemyTimer > 0)
            {
                enemyTimer -= 1;
            }
            else
            {
                enemyState += 2;
                enemyTimer = rand(10, 20);
            }
        }
        else if (enemyTimer > 0)
        {
            enemyTimer -= 1;
        }
        else
        {
            enemyState -= 2;
            enemyTimer = rand(30, 60);
        }
        
        if (fire1pressed || fire2pressed)
        {
            if (abs((px + 4) - (ex + 2)) < 4)
            {
                sceneState = 1;
                sceneTimer = 60;
                event_user(0);
            }
            else
            {
                sceneState = 2;
                event_user(1);
                exit;
            }
        }
    }
    else if (sceneState == 1)
    {
        if (sceneTimer > 0)
            sceneTimer -= 1;
        else
            sceneState = 0;
    }
}
else if (scene == SCENE_DEFEND)
{
    if (instance_number(o08_mgPlayerShot) == 0)
    {
        if (pressLeft)
        {
            obj = instance_create(x + 4, dly - 4, o08_mgPlayerShot);
            
            with (obj)
            {
                image_index = 7;
                direction = 45;
                speedMax = 0.5;
                speed = speedMax;
            }
        }
        else if (pressRight)
        {
            obj = instance_create(drx - 4, dly - 4, o08_mgPlayerShot);
            
            with (obj)
            {
                image_index = 7;
                direction = 135;
                speedMax = 0.5;
                speed = speedMax;
            }
        }
        else if (pressUp)
        {
            obj = instance_create(x + 10, dly - 4, o08_mgPlayerShot);
            
            with (obj)
            {
                image_index = 23;
                direction = 90;
                speedMax = 1;
                speed = speedMax;
            }
        }
        else if (pressDown)
        {
            obj = instance_create(drx - 10, dly - 4, o08_mgPlayerShot);
            
            with (obj)
            {
                image_index = 23;
                direction = 90;
                speedMax = 1;
                speed = speedMax;
            }
        }
        else if (fire1pressed || fire2pressed)
        {
            obj = instance_create(centerX - 2, dly - 6, o08_mgPlayerShot);
            
            with (obj)
            {
                image_index = 7;
                direction = 90;
                speedMax = 0.5;
                speed = speedMax;
            }
        }
    }
    
    with (o08_mgEnemy)
    {
        if (y >= (o08_mg_Mas.dly - 2))
        {
            speed = 0;
            
            with (o08_mg_Mas)
            {
                event_user(1);
                exit;
            }
        }
    }
}
else if (scene == SCENE_MUGS)
{
    if (sceneState == 0)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            event_user(1);
            exit;
        }
        
        if (pressUp)
        {
            pmug[0] += 1;
            
            if (pmug[0] > 5)
                pmug[0] = 0;
        }
        else if (pressLeft)
        {
            pmug[1] += 1;
            
            if (pmug[1] > 5)
                pmug[1] = 0;
        }
        else if (pressRight)
        {
            pmug[2] += 1;
            
            if (pmug[2] > 5)
                pmug[2] = 0;
        }
        else if (pressDown)
        {
            pmug[3] += 1;
            
            if (pmug[3] > 5)
                pmug[3] = 0;
        }
        else if (fire1pressed || fire2pressed)
        {
            for (var i = 0; i < 4; i++)
                pmug[i] = rand(0, 5);
        }
        
        if (pressUp || pressDown || pressLeft || pressRight || fire1pressed || fire2pressed)
        {
            var match = true;
            
            for (var i = 0; i < 4; i++)
            {
                if (pmug[i] != emug[i])
                    match = false;
            }
            
            if (match)
            {
                event_user(0);
                sceneState = 1;
                sceneTimer = 30;
            }
        }
    }
    else if (sceneState == 1)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            sceneState = 0;
            sceneTimer = sceneTimerMax;
            
            for (var i = 0; i < 4; i++)
            {
                pmug[i] = rand(0, 5);
                emug[i] = rand(0, 5);
            }
        }
    }
}
else if (scene == SCENE_SEARCH)
{
    if (sceneState == 0)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            event_user(1);
            exit;
        }
        
        if (enemyToggleTimer > 0)
        {
            enemyToggleTimer -= 1;
        }
        else
        {
            enemyToggle = !enemyToggle;
            enemyToggleTimer = enemyToggleTimerMax;
        }
        
        var pspd = 1;
        
        if (holdLeft)
            px = max(x, px - pspd);
        else if (holdRight)
            px = min(urx - 4, px + pspd);
        
        if (holdUp)
            py = max(y, py - pspd);
        else if (holdDown)
            py = min(dry - 4, py + pspd);
        
        if (enemyTimer > 0)
        {
            enemyTimer -= 1;
        }
        else
        {
            enemyState = rand(0, 3);
            enemyTimer = rand(4, 20);
        }
        
        var espd = 0.2;
        
        if (enemyState == 0)
            ey = max(y, ey - espd);
        else if (enemyState == 1)
            ey = min(dry, ey + espd);
        else if (enemyState == 2)
            ex = max(x, ex - espd);
        else if (enemyState == 3)
            ex = min(urx - 4, ex + espd);
        
        if (fire1pressed || fire2pressed)
        {
            if (point_distance(px + 4, py + 4, ex + 4, ey + 4) <= 4)
            {
                event_user(0);
                sceneState = 1;
                sceneTimer = 60;
            }
            else
            {
                event_user(1);
                exit;
            }
        }
    }
    else if (sceneState == 1)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            sceneState = 0;
            sceneTimer = sceneTimerMax;
            px = x;
            py = y;
            ex = rand(x + 16, x + 40);
            ey = rand(y, y + 24);
        }
    }
}
else if (scene == SCENE_FIND)
{
    if (sceneState == 0)
    {
        if (pressLeft)
            px = max(0, px - 1);
        else if (pressRight)
            px = min(5, px + 1);
        
        if (pressUp)
            py = max(0, py - 1);
        else if (pressDown)
            py = min(3, py + 1);
        
        if (fire1pressed)
        {
            event_user(1);
            exit;
        }
        else if (fire2pressed)
        {
            if (grid[px + (py * 6)] == 0)
            {
                grid[px + (py * 6)] = 1;
                
                if (px == ex && py == ey)
                {
                    event_user(0);
                    sceneState = 1;
                    sceneTimer = 30;
                }
                else
                {
                    varA += 1;
                    
                    if (varA >= 50)
                    {
                        event_user(1);
                        exit;
                    }
                }
            }
        }
    }
    else if (sceneState == 1)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            sceneState = 0;
            sceneTimer = sceneTimerMax;
            px = 0;
            py = 0;
            ex = rand(0, 5);
            ey = rand(0, 3);
            
            for (var j = 0; j < 4; j++)
            {
                for (var i = 0; i < 6; i++)
                    grid[i + (j * 6)] = 0;
            }
        }
    }
}
else if (scene == SCENE_STEP)
{
    if (sceneState == 0)
    {
        if (holdLeft)
        {
            playerTimer += 1;
            
            if (playerTimer == 2)
            {
                px = max(0, px - 1);
                playerTimer = 0;
            }
        }
        else if (holdRight)
        {
            playerTimer += 1;
            
            if (playerTimer == 2)
            {
                px = min(11, px + 1);
                playerTimer = 0;
            }
        }
        else
        {
            playerTimer = 0;
        }
        
        if (enemyState == 0)
        {
            ex += (0.2 + (0.2 * floor(varA / 4)));
            
            if (ex > (urx - 4))
            {
                ex = urx - 4;
                enemyState = 1;
                event_user(0);
                varA += 1;
            }
        }
        else if (enemyState == 1)
        {
            ex -= (0.2 + (0.2 * floor(varA / 4)));
            
            if (ex < x)
            {
                ex = x;
                enemyState = 0;
                event_user(0);
                varA += 1;
            }
        }
        
        if (px < 3 && ex <= (x + 4))
        {
            event_user(1);
            exit;
        }
        else if (px >= 1 && px <= 10 && ex >= (centerX - 6) && ex <= (centerX - 2))
        {
            event_user(1);
            exit;
        }
        else if (px > 8 && ex >= (urx - 4))
        {
            event_user(1);
            exit;
        }
    }
    else if (sceneState == 1)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            sceneState = 0;
            sceneTimer = sceneTimerMax;
        }
    }
}
else if (scene == SCENE_HEARTS)
{
    if (sceneState == 0)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            sceneState = 1;
            sceneTimer = 0;
        }
    }
    else if (sceneState == 1)
    {
        if (pressLeft)
            px = max(0, px - 1);
        else if (pressRight)
            px = min(5, px + 1);
        
        if (pressUp)
            py = max(0, py - 1);
        else if (pressDown)
            py = min(3, py + 1);
        
        if (fire1pressed)
        {
            event_user(1);
            exit;
        }
        else if (fire2pressed)
        {
            if (grid[px + (py * 6)] < 10)
            {
                grid[px + (py * 6)] += 10;
                
                if (grid[px + (py * 6)] == 15)
                {
                    varB += 1;
                    
                    if (varB == varA)
                    {
                        event_user(0);
                        sceneState = 2;
                        sceneTimer = 30;
                    }
                }
                else
                {
                    varC -= 1;
                    
                    if (varC == 0)
                    {
                        event_user(1);
                        exit;
                    }
                }
            }
        }
    }
    else if (sceneState == 2)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            sceneState = 3;
            sceneTimer = 30;
        }
    }
    else if (sceneState == 3)
    {
        if (sceneTimer > 0)
        {
            sceneTimer -= 1;
        }
        else
        {
            sceneState = 0;
            sceneTimerMax = max(4, sceneTimerMax - 2);
            sceneTimer = sceneTimerMax;
            px = 0;
            py = 0;
            varA = 0;
            varB = 0;
            
            for (var j = 0; j < 4; j++)
            {
                for (var i = 0; i < 6; i++)
                    grid[i + (j * 6)] = rand(0, 4);
            }
            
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
}
