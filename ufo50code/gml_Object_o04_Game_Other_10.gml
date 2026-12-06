if (substate == 0)
{
    tWalk = 0;
    tBlackScreen = 30;
    substate = 1;
    scr04_ClearLevel();
}

if (tBlackScreen > 0)
{
    tBlackScreen--;
    
    if (tBlackScreen <= 0)
    {
        scrBGM(bgm04_map);
        
        if (unlockSound)
        {
            scrSfx(soundMapUnlock, 70);
            unlockSound = false;
        }
    }
    
    exit;
}

if (substate == 1)
{
    var pathUp = instance_position(mapX, mapY - 8, o04_PathV);
    
    if (verify(pathUp))
    {
        if (pathUp.image_index == 0 && !pathUp.timer)
            pathUp = -4;
    }
    
    var pathDown = instance_position(mapX, mapY + 8, o04_PathV);
    
    if (verify(pathDown))
    {
        if (pathDown.image_index == 0 && !pathDown.timer)
            pathDown = -4;
    }
    
    var pathLeft = instance_position(mapX - 8, mapY, o04_PathH);
    
    if (verify(pathLeft))
    {
        if (pathLeft.image_index == 0 && !pathLeft.timer)
            pathLeft = -4;
    }
    
    var pathRight = instance_position(mapX + 8, mapY, o04_PathH);
    
    if (verify(pathRight))
    {
        if (pathRight.image_index == 0 && !pathRight.timer)
            pathRight = -4;
    }
    
    if (pressUp && verify(pathUp))
        substate = 2;
    
    if (pressDown && verify(pathDown))
        substate = 3;
    
    if (pressLeft && verify(pathLeft))
        substate = 4;
    
    if (pressRight && verify(pathRight))
        substate = 5;
    
    if (substate != 1)
        tWalk = 99;
    
    if (fire2pressed)
    {
        scrSfx(soundMapEnter, 51);
        muteBGM();
        scrSaveGame(0);
        scrTransition(15, 32, 0, -1, false);
        substate = 6;
    }
}

if (substate != 1)
{
    if (tWalk++ >= 10)
    {
        tWalk = 0;
        scrSfx(soundMapMove, 30);
    }
}

if (substate == 2)
{
    mapDirection = 0;
    mapY--;
}

if (substate == 3)
{
    mapDirection = 180;
    mapY++;
}

if (substate == 4)
{
    mapDirection = 90;
    mapX--;
}

if (substate == 5)
{
    mapDirection = 270;
    mapX++;
}

if (substate == 2 || substate == 3 || substate == 4 || substate == 5)
{
    var nodeHere = instance_position(mapX, mapY, o04_Node);
    
    if (verify(nodeHere))
    {
        if (mapX == (nodeHere.x + 4) && mapY == (nodeHere.y + 4))
        {
            tWalk = 0;
            substate = 1;
        }
    }
}

if (substate == 6)
{
    if (scrTransitionDone())
    {
        var nodeHere = instance_position(mapX, mapY, o04_Node);
        
        if (verify(nodeHere))
            lvl = nodeLevel[nodeHere.nodeID];
        
        scr04_ChangeState(STATE_LEVEL_GEN);
    }
}
