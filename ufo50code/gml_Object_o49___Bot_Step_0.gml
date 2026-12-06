if (!verify(o49_Game))
    exit;

if (stopMovement)
    exit;

if (moveTimer == 0)
{
    visible = true;
    
    if (!puppetMode)
    {
        if (turnPrediction)
        {
            var turnFound = false;
            var lookAhead = LOOKAHEAD_AMOUNT;
            var xPos = x;
            var yPos = y;
            
            do
            {
                nextTurn = scr49_MoveDecision(xPos, yPos);
                
                if (nextTurn != faceDirection && abs(nextTurn - faceDirection) != 2)
                {
                    turnFound = true;
                }
                else
                {
                    lookAhead--;
                    xPos += (o49_Game.TILE_DIM * dcos(90 * faceDirection));
                    yPos -= (o49_Game.TILE_DIM * dsin(90 * faceDirection));
                }
            }
            until (turnFound || lookAhead == 0);
            
            if (lookAhead == 0)
                nextTurn = false;
        }
        
        if (!dontTurn)
        {
            moveChoice = scr49_MoveDecision(x, y);
        }
        else
        {
            dontTurn = false;
            moveChoice = faceDirection;
        }
        
        if (moveChoice != faceDirection && abs(moveChoice - faceDirection) != 2)
        {
            turnsMade++;
            
            if ((turnsMade % 4) == 0)
            {
                defaultDirection++;
                
                if (defaultDirection > 4)
                {
                    defaultDirection = 1;
                    defaultRotation *= -1;
                }
            }
        }
    }
    else
    {
        if (!is_array(cmdList))
            moveChoice = false;
        else if (cmdIndex >= array_length(cmdList))
            moveChoice = false;
        else
            moveChoice = cmdList[cmdIndex];
        
        if (is_array(cmdList))
        {
            if ((cmdIndex + 2) < array_length(cmdList))
            {
                if (cmdList[cmdIndex + 2] == moveChoice)
                    nextTurn = false;
                else
                    nextTurn = cmdList[cmdIndex + 2];
            }
            else
            {
                nextTurn = false;
            }
        }
        else
        {
            nextTurn = false;
        }
        
        cmdIndex++;
    }
    
    if (moveChoice == LEFT)
    {
        moveTimer = TILE_DIM / moveSpeed;
        faceDirection = LEFT;
        deltaX = -moveSpeed;
        deltaY = 0;
        prevX = x;
        prevY = y;
    }
    else if (moveChoice == RIGHT)
    {
        moveTimer = TILE_DIM / moveSpeed;
        faceDirection = RIGHT;
        deltaX = moveSpeed;
        deltaY = 0;
        prevX = x;
        prevY = y;
    }
    else if (moveChoice == DOWN)
    {
        moveTimer = TILE_DIM / moveSpeed;
        faceDirection = DOWN;
        deltaY = moveSpeed;
        deltaX = 0;
        prevX = x;
        prevY = y;
    }
    else if (moveChoice == UP)
    {
        moveTimer = TILE_DIM / moveSpeed;
        faceDirection = UP;
        deltaY = -moveSpeed;
        deltaX = 0;
        prevX = x;
        prevY = y;
    }
    else if (moveChoice == false)
    {
        moveTimer = TILE_DIM;
        deltaX = 0;
        deltaY = 0;
    }
}

if (moveTimer)
{
    moveTimer--;
    actualX += deltaX;
    actualY += deltaY;
    x = true_round(actualX);
    y = true_round(actualY);
}

speedRating = 0;
var conveyor = instance_place(x, y, o49_Conveyor);

if (verify(conveyor))
{
    if (image_angle == conveyor.image_angle)
        speedRating++;
    
    if (abs(image_angle - conveyor.image_angle) == 180)
        speedRating--;
}

var dash = instance_place(x, y, o49_Dash);

if (verify(dash))
{
    if (dash.image_angle == image_angle)
    {
        dashTimer = DASH_TIME;
        dash.dashTimer = 24;
    }
}

if (dashTimer)
{
    dashTimer--;
    speedRating++;
}

var bumper = instance_place(x, y, o49_Bumper);

if (verify(bumper) && bumperTimer < (DASH_TIME - 8))
{
    scrFX(sFX_WhiteBall, 0.5, round((x + bumper.x) / 2), round((y + bumper.y) / 2));
    actualX = (round((actualX - (TILE_DIM / 2)) / TILE_DIM) * TILE_DIM) + (TILE_DIM / 2);
    actualY = (round((actualY - (TILE_DIM / 2)) / TILE_DIM) * TILE_DIM) + (TILE_DIM / 2);
    x = actualX;
    y = actualY;
    faceDirection += 2;
    
    if (faceDirection > 4)
        faceDirection -= 4;
    
    moveTimer = 0;
    dontTurn = true;
    bumperTimer = DASH_TIME;
    bumper.flashTimer = 24;
}

if (bumperTimer)
{
    bumperTimer--;
    speedRating++;
}
