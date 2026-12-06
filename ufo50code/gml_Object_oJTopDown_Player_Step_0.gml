event_inherited();

if (controller)
    scrGetInput(controller - 1);

if (!disableMovement)
{
    if (pressUp)
        lastDirection = UP;
    
    if (pressDown)
        lastDirection = DOWN;
    
    if (pressLeft)
        lastDirection = LEFT;
    
    if (pressRight)
        lastDirection = RIGHT;
    
    if (holdLeft && holdRight)
        holdRight = false;
    
    if (holdUp && holdDown)
        holdDown = false;
    
    numDirections = holdLeft + holdRight + holdUp + holdDown;
    
    if (numDirections == 0)
    {
        moveDirection = STOP;
    }
    else if (numDirections == 1)
    {
        if (holdUp)
            moveDirection = UP;
        else if (holdDown)
            moveDirection = DOWN;
        else if (holdLeft)
            moveDirection = LEFT;
        else if (holdRight)
            moveDirection = RIGHT;
    }
    else if (numDirections == 2)
    {
        if (!ALLOW_DIAGONALS)
        {
            moveDirection = lastDirection;
        }
        else
        {
            if (holdUp && holdRight)
                moveDirection = UP_RIGHT;
            
            if (holdUp && holdLeft)
                moveDirection = UP_LEFT;
            
            if (holdDown && holdLeft)
                moveDirection = DOWN_LEFT;
            
            if (holdDown && holdRight)
                moveDirection = DOWN_RIGHT;
        }
    }
    
    if (moveDirection)
        scrJTopDown_Accelerate(id, moveDirection, MOVE_ACCELERATION, false, MOVE_MAX_SPEED);
    
    if (moveDirection != UP && moveDirection != UP_RIGHT && moveDirection != UP_LEFT)
    {
        if (deltaY < 0)
        {
            deltaY += MOVE_DECELERATION;
            
            if (deltaY > 0)
                deltaY = 0;
        }
    }
    
    if (moveDirection != DOWN && moveDirection != DOWN_RIGHT && moveDirection != DOWN_LEFT)
    {
        if (deltaY > 0)
        {
            deltaY -= MOVE_DECELERATION;
            
            if (deltaY < 0)
                deltaY = 0;
        }
    }
    
    if (moveDirection != LEFT && moveDirection != UP_LEFT && moveDirection != DOWN_LEFT)
    {
        if (deltaX < 0)
        {
            deltaX += MOVE_DECELERATION;
            
            if (deltaX > 0)
                deltaX = 0;
        }
    }
    
    if (moveDirection != RIGHT && moveDirection != UP_RIGHT && moveDirection != DOWN_RIGHT)
    {
        if (deltaX > 0)
        {
            deltaX -= MOVE_DECELERATION;
            
            if (deltaX < 0)
                deltaX = 0;
        }
    }
}
