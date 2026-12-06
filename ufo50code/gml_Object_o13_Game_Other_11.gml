if (subState == 0)
{
    scr13_ClearLevel();
    p1Skip = false;
    p2Skip = false;
    tile_layer_delete(1000000);
    tile_layer_delete(500000);
    tile_layer_delete(200000);
    tile_layer_delete(100000);
    passTurn = false;
    winner = false;
    endCondition = false;
    stolenMoney = 0;
    matchTimer = 0;
    outlawPerished = false;
    hitSwitch = false;
    messageContent = "";
    messageTimer = 0;
    messageX = 0;
    messageY = 0;
    messageAlt = false;
    trainSpeed = TRAIN_SPEED;
    turnTimerActive = false;
    turnCounter = 1;
    lawmenTurnNotification = false;
    
    if (numPlayers == 1)
    {
        currLevel = levels[lvl];
        event_user(12);
    }
    
    if (numPlayers == 2)
    {
        event_user(13);
        event_user(12);
    }
    
    with (o13_Robber)
    {
        disableMovement = true;
        onWatch = false;
    }
    
    with (o13_Officer)
        onWatch = false;
    
    totalOfficers = instance_number(o13_Officer) - instance_number(o13_Sheriff);
    theme = currLevel.theme;
    bulletSupply[1] = currLevel.bulletAmount;
    bulletSupply[2] = currLevel.bulletAmount;
    
    if (numPlayers == 1)
        bulletMax = 10;
    
    if (numPlayers == 2)
        bulletMax = 12;
    
    if (global.cheatID == 2)
    {
        with (o13_Game)
            bulletSupply[1] = bulletMax;
        
        with (o13_Robber)
        {
            hp = 2;
            LOAD_TIME /= 3;
            
            for (var i = 1; i <= NUM_POWERUPS; i++)
                powerUps[i] = true;
        }
    }
    
    if (theme == THEME_TOWN)
    {
        for (var i = 0; i < room_width; i += 128)
            instance_create(i, (CAR_HEIGHT_TILE - 1) * TILE_DIM, o13_TownFloor);
        
        instance_create(-TILE_DIM, 0, o13_TownWall);
        instance_create(room_width, 0, o13_TownWall);
    }
    
    if (numPlayers == 2)
    {
        scrShuffle(teamList[1]);
        scrShuffle(teamList[2]);
    }
    
    player = 1;
    cameraX = 192;
    cameraY = currLevel.previewY;
    cameraX = scr13_CameraXLimit(cameraX);
    cameraY = scr13_CameraYLimit(cameraY);
    cameraX = scrQuantize(cameraX, 8);
    cameraY = scrQuantize(cameraY, 8) - 4;
    cameraMode = CAM_STOP;
    __view_set(e__VW.VBorder, 0, 108);
    camDisabledList = false;
    scrBGM(bgm13_stingStart, false);
    stateBGM = 0;
    
    if (prevState == STATE_LEVEL_SELECT || numPlayers == 2)
    {
        subState++;
        scrTransition(7, 80, 0, -1, true);
    }
    else
    {
        futureState = STATE_LEVEL_PREVIEW;
        
        if (inRecordOrPlayback())
        {
            futureState = STATE_TURN_READY;
            
            if (verify(o13_Robber))
            {
                cameraX = o13_Robber.x;
                cameraY = o13_Robber.y;
            }
        }
        
        exit;
    }
}

if (subState == 1)
{
    if (fire2pressed)
        p1Skip = true;
    
    if (numPlayers == 2 && bFire2pressed[1])
        p2Skip = true;
    
    if ((numPlayers == 1 && p1Skip) || (numPlayers == 2 && p1Skip && p2Skip))
    {
        with (oTransition)
            instance_destroy();
        
        futureState = STATE_TURN_READY;
        exit;
    }
    else if (scrTransitionDone())
    {
        subState = 2;
    }
}

if (subState == 2)
{
    if (fire2pressed)
        p1Skip = true;
    
    if (numPlayers == 2 && bFire2pressed[1])
        p2Skip = true;
    
    if ((numPlayers == 1 && p1Skip) || (numPlayers == 2 && p1Skip && p2Skip))
    {
        futureState = STATE_TURN_READY;
        exit;
    }
    
    if (stateTimer++ >= 30)
        futureState = STATE_LEVEL_PREVIEW;
}

enum e__VW
{
    XView,
    YView,
    WView,
    HView,
    Angle,
    HBorder,
    VBorder,
    HSpeed,
    VSpeed,
    Object,
    Visible,
    XPort,
    YPort,
    WPort,
    HPort,
    Camera,
    SurfaceID
}
