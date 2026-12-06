if (subState == 0)
{
    muteBGM();
    subState = 1;
    cameraX = (384 * selX) + 192;
    cameraY = 0;
    camTargetObj = -4;
    camTargetX = 0;
    camTargetY = 0;
    cameraMode = CAM_STOP;
    scrollRight = false;
    room_width = 384 * NUM_LEVELS;
    
    if (lvl >= NUM_LEVELS && (newRecord || newStar || angelAward || devilAward || newLevel))
        gotoEnding = true;
    else
        gotoEnding = false;
    
    if (newRecord)
        subState = 3;
    else if (newStar)
        subState = 4;
    else if (angelAward || devilAward)
        subState = 5;
    else if (newLevel)
        subState = 6;
}

if (subState == 1)
{
    if (scrollRight)
    {
        pressRight = true;
        scrollRight = false;
    }
    
    var oldSelX = selX;
    var maxX = min(highestLevel - 1, NUM_LEVELS - 1);
    
    if (pressLeft && selX > 0)
        selX--;
    else if (pressRight && selX < maxX)
        selX++;
    
    if (selX != oldSelX)
    {
        scrSfx(soundNaviA, 30);
        gotoEnding = false;
        subState = 2;
        cameraMode = CAM_GOTO;
        camTargetX = (384 * selX) + 192;
        cameraSpeed = 24;
        exit;
    }
    
    if (gotoEnding)
    {
        gotoEnding = false;
        subState = 8;
        exit;
    }
    
    if (fire2pressed)
    {
        scrSfx(soundSelect, 51);
        subState = 7;
        scrTransition(-1, 30, 0, -100, false);
    }
}

if (subState == 2)
{
    if ((pressRight && camTargetX > cameraX) || (pressLeft && camTargetX < cameraX))
    {
        cameraX = camTargetX;
        var oldSelX = selX;
        var maxX = min(highestLevel - 1, NUM_LEVELS - 1);
        
        if (pressLeft && selX > 0)
            selX--;
        else if (pressRight && selX < maxX)
            selX++;
        
        if (selX != oldSelX)
        {
            scrSfx(soundNaviA, 30);
            cameraMode = CAM_GOTO;
            camTargetX = (384 * selX) + 192;
            cameraSpeed = 24;
            exit;
        }
    }
    
    if (scr13_CameraDone())
    {
        cameraMode = CAM_STOP;
        subState = 1;
    }
}

if (subState == 3)
{
    newRecord = false;
    stateTimer++;
    
    if (stateTimer == 1)
        scrSfx(soundNewRecord, 50);
    
    if (stateTimer >= 80)
    {
        stateTimer = 0;
        
        if (newStar)
            subState = 4;
        else if (angelAward || devilAward)
            subState = 5;
        else if (newLevel)
            subState = 6;
        else
            subState = 1;
    }
}

if (subState == 4)
{
    newStar = false;
    stateTimer++;
    
    if (stateTimer == 1)
        scrSfx(soundNewStar, 50);
    
    if ((stateTimer % 2) == 0)
    {
        var starX = camera_get_view_x(view_get_camera(0)) + 192;
        var starY = 48;
        scrFX(sFX_StarRotate, 0.2, starX + (8 * scrIRandomRange(-3, 3)), starY + (8 * scrIRandomRange(-3, 3)));
    }
    
    if (stateTimer >= 80)
    {
        stateTimer = 0;
        
        if (angelAward || devilAward)
            subState = 5;
        else if (newLevel)
            subState = 6;
        else
            subState = 1;
    }
}

if (subState == 5)
{
    stateTimer++;
    
    if (stateTimer == 1)
        scrSfx(soundNewStar, 50);
    
    if ((stateTimer % 2) == 0)
    {
        if (angelAward)
        {
            var starX = camera_get_view_x(view_get_camera(0)) + 168;
            var starY = 48;
            scrFX(sFX_StarRotate, 0.2, starX + (8 * scrIRandomRange(-3, 3)), starY + (8 * scrIRandomRange(-3, 3)));
        }
        
        if (devilAward)
        {
            var starX = camera_get_view_x(view_get_camera(0)) + 216;
            var starY = 48;
            scrFX(sFX_StarRotate, 0.2, starX + (8 * scrIRandomRange(-3, 3)), starY + (8 * scrIRandomRange(-3, 3)));
        }
    }
    
    if (stateTimer >= 160)
    {
        angelAward = false;
        devilAward = false;
        stateTimer = 0;
        
        if (newLevel)
            subState = 6;
        else
            subState = 1;
    }
}

if (subState == 6)
{
    newLevel = false;
    scrollRight = true;
    stateTimer++;
    
    if (stateTimer == 1)
        scrSfx(soundNewLevel, 50);
    
    if (stateTimer >= 80)
    {
        stateTimer = 0;
        subState = 1;
    }
}

if (subState == 7)
{
    if (scrTransitionDone())
    {
        lvl = selX + 1;
        futureState = STATE_LEVEL_GEN;
    }
}

if (subState == 8)
{
    stateTimer++;
    
    if (stateTimer == 30)
        scrTransition(-1, 30, 0, -100, false);
    
    if (stateTimer > 30 && scrTransitionDone())
    {
        futureState = STATE_ENDING;
        stateTimer = 0;
    }
}
