if (moving)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        if (moveLeft)
            x -= 1;
        else
            x += 1;
        
        dirCount -= 1;
        
        if (dirCount == 0)
        {
            moveLeft = !moveLeft;
            dirCount = dirCountMax;
        }
        
        moveCount = moveCountMax;
    }
}
