depth = 400 - y;

if (team == 2)
    image_xscale = -1;

if (talking)
{
    animationState = 9;
}
else if (crying)
{
    animationState = 8;
}
else if (knockDownTimer)
{
    animationState = 6;
}
else if (hitTimer >= 22)
{
    animationState = 10;
}
else if (jumping)
{
    animationState = 2;
}
else if (pushing)
{
    animationState = 7;
}
else if (pickingUp)
{
    animationState = 3;
}
else if (throwing)
{
    animationState = 4;
}
else if (releasing)
{
    animationState = 5;
}
else if (deltaX == 0 && deltaY == 0)
{
    animationState = 0;
    jumpDelta = 0;
}
else
{
    animationState = 1;
    jumpDelta = 0;
}

if (animationState == 0)
{
    image_index = 0;
    animationTimer = 0;
}

if (animationState == 1)
{
    animationTimer++;
    
    if (animationTimer >= 6)
    {
        if (image_index == 0)
            image_index = 1;
        else
            image_index = 0;
        
        animationTimer = 0;
    }
}

if (animationState == 2)
{
    var _paddedAirTime = AIR_TIME + (JUMP_PAD_TIME * jumpPad);
    animationTimer = 0;
    
    if (jumpTimer >= 0)
        image_index = 2;
    
    if (jumpTimer >= CROUCH_TIME)
    {
        image_index = 1;
        jumpDelta = ((jumpTimer - CROUCH_TIME) / _paddedAirTime) * JUMP_HEIGHT;
    }
    
    if (jumpTimer >= (CROUCH_TIME + (_paddedAirTime / 2)))
    {
        image_index = 1;
        jumpDelta = (((CROUCH_TIME + _paddedAirTime) - jumpTimer) / _paddedAirTime) * JUMP_HEIGHT;
    }
    
    if (jumpTimer >= (CROUCH_TIME + _paddedAirTime))
    {
        image_index = 2;
        jumpDelta = 0;
    }
}

if (animationState == 3)
{
    animationTimer = 0;
    image_index = 2;
}

if (animationState == 4)
{
    animationTimer = 0;
    image_index = 3;
}

if (animationState == 5)
{
    animationTimer = 0;
    image_index = 4;
}

if (animationState == 6)
{
    animationTimer++;
    
    if (animationTimer <= 15)
        image_index = 6;
    else
        image_index = 5;
}

if (animationState == 7)
    image_index = 4;

if (animationState == 8)
{
    animationTimer++;
    
    if ((animationTimer % 10) == 0 && image_index == 6)
        image_index = 2;
    else if ((animationTimer % 10) == 0)
        image_index = 6;
}

if (animationState == 9)
{
    animationTimer++;
    
    if ((animationTimer % 10) == 0 && image_index == 7)
        image_index = 0;
    else if ((animationTimer % 10) == 0)
        image_index = 7;
}

if (animationState == 10)
{
    animationTimer = 0;
    image_index = 6;
}
