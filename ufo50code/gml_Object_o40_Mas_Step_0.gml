var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

if (rTrans == 1)
{
    tTrans++;
    
    if (tTrans == 1)
        scrSfxLoop(sfx_hum_loop, 80);
    
    if (tTrans == 41)
    {
        mute(sfx_hum_loop);
        
        with (o40_Ladder)
        {
            var _yBottom = (y + (16 * image_yscale)) - 1;
            
            if (x >= (_xv + 64) && x < ((_xv + 384) - 64) && max(y, _yBottom) >= (_yv + 16) && min(y, _yBottom) < ((_yv + 216) - 16))
                visible = true;
        }
        
        with (o40_Spikes)
        {
            var _xRight = (x + (16 * image_xscale)) - 1;
            
            if (max(x, _xRight) >= (_xv + 64) && min(x, _xRight) < ((_xv + 384) - 64) && y >= (_yv + 16) && y < ((_yv + 216) - 16))
                visible = true;
        }
        
        with (o40_Spear)
        {
            if (scr40_OnScreen())
                visible = true;
        }
    }
    
    if (tTrans >= 60)
        rTrans++;
}
else if (rTrans == 2)
{
    scr40_InstanceControl(1);
    var _playerRoomX = floor((_xv + 64) / 256);
    var _playerRoomY = floor((_yv + 16) / 192);
    
    if (_playerRoomX == 3 && _playerRoomY == 3)
        global.solutionState = true;
    else
        global.solutionState = false;
    
    if (_playerRoomX >= 0 && _playerRoomY >= 0)
        roomsVisited[_playerRoomX][_playerRoomY] = true;
    
    var _totalVisited = 0;
    
    for (var i = 0; i < 8; i++)
    {
        for (var j = 0; j < 9; j++)
        {
            if (roomsVisited[i][j])
                _totalVisited++;
        }
    }
    
    if (_totalVisited == GARDEN_GOAL)
    {
        scrWin(global.GARDEN_WIN);
        scrSaveGame(0);
    }
    
    tTrans = 0;
    rTrans = 0;
}

if (reSpawn == 1)
{
    tSpawn = ++tSpawn % 60;
    
    if (tSpawn == 0)
    {
        reSpawn = 0;
        
        if (life > 0)
        {
            spawnPoint = instance_nearest(_xv + 192, _yv + 108, o40_pSpawn);
            p1 = instance_create(spawnPoint.x + 8, spawnPoint.y + 8, o40_Player);
            p1.state = 8;
            p1.sprite_index = s40_Egg;
            
            if (itemBank[ITEM_ROD])
            {
                p1.weapon = 1;
                p1.attPower = 0;
            }
            else
            {
                p1.weapon = 0;
                
                if (itemBank[ITEM_BLOOD_SWORD])
                    p1.attPower = 2;
                else
                    p1.attPower = 1;
            }
            
            if (itemBank[ITEM_CLIMB_CANDY])
                p1.climbSpeed = 4;
            else
                p1.climbSpeed = 2;
        }
        else
        {
            gameover = true;
        }
    }
}

if (gameend == 1)
{
    tEnd = ++tEnd % 180;
    
    if (tEnd == 0)
    {
        if (life == 6)
            scrWin(global.CHERRY_WIN);
        else
            scrWin(global.GOLD_WIN);
        
        if (life > eggWinRecord)
            eggWinRecord = life;
        
        scrSaveGame(0);
        gameend = 2;
    }
}
else if (gameend == 2)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        gameend = 3;
        gameover = true;
    }
}
else if (gameover)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        scrSaveGame(0);
        scrExitToTitleScreen();
    }
}

with (o40__Projectile)
{
    if (x > ((_xv + 384) - 8) || x < (_xv + 8))
        instance_destroy();
}
