mag = sqrt((deltaX * deltaX) + (deltaY * deltaY));

if (mag != 0)
{
    normalX = deltaX / mag;
    normalY = deltaY / mag;
}
else
{
    normalX = 0;
    normalY = 0;
}

fricX = abs(FRICTION * normalX);
fricY = abs(FRICTION * normalY);
var oldDeltaX = deltaX;
var oldDeltaY = deltaY;

if (!IGNORE_WALLS)
{
    alreadyInWall = instance_place(aX, aY, oJTopDown_Wall);
    
    if (!instance_exists(alreadyInWall) && USE_PLATFORM_WALLS)
        alreadyInWall = instance_place(aX, aY, oJPlat___Wall);
}

if (!IGNORE_WALLS && !alreadyInWall)
{
    wall = instance_place(aX + deltaX, aY + deltaY, oJTopDown_Wall);
    
    if (!instance_exists(wall) && USE_PLATFORM_WALLS)
        wall = instance_place(aX + deltaX, aY + deltaY, oJPlat___Wall);
    
    while (wall)
    {
        mag--;
        
        if (mag < 0)
            mag = 0;
        
        deltaX = mag * normalX;
        deltaY = mag * normalY;
        
        if (mag == 0)
            exit;
        
        wall = instance_place(aX + deltaX, aY + deltaY, oJTopDown_Wall);
        
        if (!instance_exists(wall) && USE_PLATFORM_WALLS)
            wall = instance_place(aX + deltaX, aY + deltaY, oJPlat___Wall);
    }
}

aX += deltaX;
aY += deltaY;
hitLeft = false;
hitRight = false;
hitTop = false;
hitBottom = false;

if (!IGNORE_WALLS)
{
    if (oldDeltaX < 0 && instance_place(aX - 1, aY, oJTopDown_Wall))
        hitLeft = true;
    
    if (oldDeltaX > 0 && instance_place(aX + 1, aY, oJTopDown_Wall))
        hitRight = true;
    
    if (oldDeltaY < 0 && instance_place(aX, aY - 1, oJTopDown_Wall))
        hitTop = true;
    
    if (oldDeltaY > 0 && instance_place(aX, aY + 1, oJTopDown_Wall))
        hitBottom = true;
    
    if (USE_PLATFORM_WALLS)
    {
        if (oldDeltaX < 0 && instance_place(aX - 1, aY, oJPlat___Wall))
            hitLeft = true;
        
        if (oldDeltaX > 0 && instance_place(aX + 1, aY, oJPlat___Wall))
            hitRight = true;
        
        if (oldDeltaY < 0 && instance_place(aX, aY - 1, oJPlat___Wall))
            hitTop = true;
        
        if (oldDeltaY > 0 && instance_place(aX, aY + 1, oJPlat___Wall))
            hitBottom = true;
    }
}

if (aX <= LEFT_BOUNDARY)
{
    hitLeft = true;
    aX = LEFT_BOUNDARY;
}

if (aX >= RIGHT_BOUNDARY)
{
    hitRight = true;
    aX = RIGHT_BOUNDARY;
}

if (aY <= TOP_BOUNDARY)
{
    hitTop = true;
    aY = TOP_BOUNDARY;
}

if (aY >= BOTTOM_BOUNDARY)
{
    hitBottom = true;
    aY = BOTTOM_BOUNDARY;
}

x = round(aX);
y = round(aY);
deltaX = oldDeltaX;
deltaY = oldDeltaY;

if (!IGNORE_FRICTION)
{
    if (deltaX > 0)
    {
        deltaX -= fricX;
        
        if (deltaX < 0)
            deltaX = 0;
    }
    
    if (deltaX < 0)
    {
        deltaX += fricX;
        
        if (deltaX > 0)
            deltaX = 0;
    }
    
    if (deltaY > 0)
    {
        deltaY -= fricY;
        
        if (deltaY < 0)
            deltaY = 0;
    }
    
    if (deltaY < 0)
    {
        deltaY += fricY;
        
        if (deltaY > 0)
            deltaY = 0;
    }
}

justBounced = false;

if (!IGNORE_WALLS && !alreadyInWall)
{
    if ((hitLeft || hitRight) && WILL_BOUNCE)
    {
        justBounced = true;
        deltaX *= -1;
    }
    
    if ((hitTop || hitBottom) && WILL_BOUNCE)
    {
        justBounced = true;
        deltaY *= -1;
    }
}
