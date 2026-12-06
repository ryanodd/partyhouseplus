if (subState == 0)
{
    enemyList = false;
    
    for (var i = 0; i < instance_number(o20_Enemy); i++)
        enemyList[i] = instance_find(o20_Enemy, i);
    
    enemyNum = 0;
    subState = 1;
}

if (subState == 1)
{
    subState = 2;
    
    if (enemyNum == array_length(enemyList))
    {
        futureState = STATE_CARD_COMPLETE;
        exit;
    }
    
    var currEnemy = enemyList[enemyNum];
    
    with (currEnemy)
    {
        var loopEscape = 0;
        
        do
        {
            pushDirX = 0;
            pushDirY = 0;
            var r = scrChoose(1, 2, 3, 4);
            
            if (r == 1)
                pushDirX = 1;
            
            if (r == 2)
                pushDirX = -1;
            
            if (r == 3)
                pushDirY = 1;
            
            if (r == 4)
                pushDirY = -1;
            
            loopEscape++;
            
            if (loopEscape >= 20)
            {
                pushDirX = 0;
                pushDirY = 0;
                break;
            }
        }
        until (scr20_OnBoard(xPos + pushDirX, yPos + pushDirY) && !scr20_GetBoardCount(PIECE_ENEMY, xPos + pushDirX, yPos + pushDirY) && !scr20_GetBoardCount(PIECE_PLAYER, xPos + pushDirX, yPos + pushDirY) && (!scr20_GetBoardCount(PIECE_WALL, xPos + pushDirX, yPos + pushDirY) || onWall));
        
        if (pushDirX != 0 || pushDirY != 0)
        {
            with (o20_Game)
                scrSfx(soundEnemyAppear, 50);
            
            pushTimer = 8;
        }
    }
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 30)
    {
        stateTimer = 0;
        subState = 1;
        enemyNum++;
    }
}
