function scr36_HandleMovement(arg0, arg1)
{
    var moved = false;
    var selectorXPrev = selectorX;
    var selectorYPrev = selectorY;
    var finalY = floor((arg1 - 1) / 9);
    var finalX = arg1 - 1 - (finalY * 9);
    
    if (pressLeft)
    {
        selectorX--;
        moved = true;
    }
    
    if (pressRight)
    {
        selectorX++;
        moved = true;
    }
    
    if (selectorY != 0 && selectorY != finalY && selectorX < 0)
        selectorX = 8;
    
    if (selectorY == 0 && selectorY != finalY && selectorX < arg0)
    {
        if (finalY == 1 && finalX <= 1 && arg0 >= 2)
        {
            selectorX = finalX;
            selectorY = finalY;
        }
        else
        {
            selectorX = 8;
        }
    }
    
    if (selectorY != finalY && selectorX > 8)
    {
        if (selectorY == 0)
            selectorX = arg0;
        else
            selectorX = 0;
    }
    
    if (selectorY == finalY && selectorX > finalX)
    {
        if (finalY == 1 && finalX <= 1 && selectorY == 1 && arg0 >= 2)
        {
            selectorX = arg0;
            selectorY = 0;
        }
        else if (selectorY == 0)
        {
            selectorX = arg0;
        }
        else
        {
            selectorX = 0;
        }
    }
    
    if (selectorY != 0 && selectorY == finalY && selectorX < 0)
        selectorX = finalX;
    
    if (selectorY == 0 && selectorY == finalY && selectorX < arg0)
        selectorX = finalX;
    
    if (pressUp)
    {
        selectorY--;
        moved = true;
    }
    
    if (pressDown)
    {
        selectorY++;
        moved = true;
    }
    
    if (selectorY < 0)
        selectorY = finalY;
    
    if (selectorY > finalY)
        selectorY = 0;
    
    if (selectorY == finalY && selectorX > finalX)
        selectorX = finalX;
    
    if (selectorY == finalY && selectorX < 0)
        selectorX = 0;
    
    if (selectorY == 0 && selectorX < arg0)
        selectorX = arg0;
    
    if (moved)
    {
        if (selectorX == selectorXPrev && selectorY == selectorYPrev)
            moved = false;
        else
            tSelector = 3;
    }
    
    return moved;
}
