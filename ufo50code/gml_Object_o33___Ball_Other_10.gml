vX = fric * vX;
vY = fric * vY;

if (abs(vX) < minimumVelocity)
    vX = 0;

if (abs(vY) < minimumVelocity)
    vY = 0;

mag = sqrt((vX * vX) + (vY * vY));

if (mag > 0)
{
    nX = vX / mag;
    nY = vY / mag;
}
else
{
    nX = 0;
    nY = 0;
    mag = 0;
}

var bX = vX;
var bY = vY;
var bMag = mag;
wall = -4;
var lastWall = -4;
var lastX = pX;
var lastY = pY;

if (mag > 0)
{
    wall = scr33_BallCollision(pX + vX, pY + vY);
    
    while (wall)
    {
        lastX = pX + vX;
        lastY = pY + vY;
        lastWall = wall;
        mag -= 0.4;
        
        if (mag < 0)
            mag = 0;
        
        vX = mag * nX;
        vY = mag * nY;
        wall = scr33_BallCollision(pX + vX, pY + vY);
        
        if (mag == 0)
        {
            stuckInWall = wall;
            
            if (stuckInWall)
                exit;
            else
                break;
        }
    }
    
    wall = lastWall;
}

pX += vX;
pY += vY;
var _roundedPX;

if ((pX - floor(pX)) < 0.5)
    _roundedPX = floor(pX);
else
    _roundedPX = ceil(pX);

var _roundedPY;

if ((pY - floor(pY)) < 0.5)
    _roundedPY = floor(pY);
else
    _roundedPY = ceil(pY);

x = _roundedPX - radius;
y = _roundedPY - radius;

if (vX == 0 && vY == 0 && bX == 0 && bY == 0 && wall != -4)
{
    if (!collision_rectangle(bbox_left - 8, bbox_top - 8, bbox_right + 8, bbox_bottom + 8, o33___Wall, false, true) && !collision_rectangle(bbox_left - 8, bbox_top - 8, bbox_right + 8, bbox_bottom + 8, o33___Ball, false, true))
    {
        pX = x + radius;
        pY = y + radius;
    }
}

if (wall != -4)
{
    hasBounced = true;
    var surfaceX, surfaceY;
    
    if (wall.shape == 0)
    {
        wallStack = false;
        surfaceX = 0;
        surfaceY = 0;
        var i = 0;
        
        for (var j = 0; j < instance_number(o33___Wall); j++)
        {
            var currentWall = instance_find(o33___Wall, j);
            
            if (currentWall != -4)
            {
                if (instance_place(lastX - radius, lastY - radius, currentWall))
                {
                    if (dot_product(bX, bY, currentWall.sX, currentWall.sY) < 0)
                    {
                        wallStack[i] = currentWall;
                        i++;
                    }
                }
            }
        }
        
        var wallNum = array_length(wallStack);
        
        if (wallNum > 0)
        {
            for (var j = 0; j < wallNum; j++)
            {
                surfaceX += wallStack[j].sX;
                surfaceY += wallStack[j].sY;
            }
            
            surfaceX /= wallNum;
            surfaceY /= wallNum;
            var magTemp = sqrt((surfaceX * surfaceX) + (surfaceY * surfaceY));
            surfaceX /= magTemp;
            surfaceY /= magTemp;
        }
        else
        {
            exit;
        }
    }
    else if (wall.shape == 1)
    {
        surfaceX = pX - wall.pX;
        surfaceY = pY - wall.pY;
        var magTemp = sqrt((surfaceX * surfaceX) + (surfaceY * surfaceY));
        
        if (magTemp > 0)
        {
            surfaceX = surfaceX / magTemp;
            surfaceY = surfaceY / magTemp;
        }
        else
        {
            magTemp = 0;
        }
    }
    
    var alreadyCollidedThisStep = false;
    
    if (is_array(bounceList))
    {
        for (var i = 0; i < array_length(bounceList); i++)
        {
            if (bounceList[i] == wall.id)
                alreadyCollidedThisStep = true;
        }
    }
    
    if (!alreadyCollidedThisStep)
    {
        var uX = dot_product(bX, bY, surfaceX, surfaceY) * surfaceX;
        var uY = dot_product(bX, bY, surfaceX, surfaceY) * surfaceY;
        var wX = bX - uX;
        var wY = bY - uY;
        vX = wX - uX;
        vY = wY - uY;
        vX *= bounceFric;
        vY *= bounceFric;
        
        if (wall.isMoveable)
        {
            if (!ghost)
            {
                with (wall)
                    scr33_AddBounce(other.id);
            }
            
            scr33_AddBounce(wall.id);
            surfaceX *= -1;
            surfaceY *= -1;
            mag = sqrt((vX * vX) + (vY * vY));
            
            if (mag > 0)
            {
                nX = vX / mag;
                nY = vY / mag;
            }
            else
            {
                mag = 0;
            }
            
            if (wall.vX != 0 || wall.vY != 0)
            {
                wall.mag = sqrt((wall.vX * wall.vX) + (wall.vY * wall.vY));
                wall.nX = wall.vX / wall.mag;
                wall.nY = wall.vY / wall.mag;
            }
            else
            {
                wall.mag = 0;
                wall.nX = -surfaceX;
                wall.nY = -surfaceY;
            }
            
            var oldMag = mag;
            var oldMagWall = wall.mag;
            var totalMomentum = (mag * mass) + (wall.mag * wall.mass);
            var halfMomentum = totalMomentum / 2;
            mag = halfMomentum / mass;
            
            if (!ghost)
                wall.mag = halfMomentum / wall.mass;
            
            if (immobile && oldMag == 0)
                mag = 0;
            
            if (wall.immobile && oldMagWall == 0)
                wall.mag = 0;
            
            vX = nX * mag;
            vY = nY * mag;
            vX *= bounceAccel;
            vY *= bounceAccel;
            
            if (!ghost)
            {
                wall.vX = wall.nX * wall.mag;
                wall.vY = wall.nY * wall.mag;
                uX = dot_product(wall.vX, wall.vY, surfaceX, surfaceY) * surfaceX;
                uY = dot_product(wall.vX, wall.vY, surfaceX, surfaceY) * surfaceY;
                wX = wall.vX - uX;
                wY = wall.vY - uY;
                wall.vX = wX - uX;
                wall.vY = wY - uY;
                wall.vX *= wall.bounceAccel;
                wall.vY *= wall.bounceAccel;
            }
        }
        else if (!wall.isMoveable)
        {
            vX *= pinballAccel;
            vY *= pinballAccel;
            vX *= bounceAccel;
            vY *= bounceAccel;
        }
    }
}
