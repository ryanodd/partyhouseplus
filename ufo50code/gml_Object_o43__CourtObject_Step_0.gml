timer++;

if (inAir)
{
    deltaZ -= Z_GRAVITY;
    
    if (deltaZ < Z_TERMINAL_VELOCITY)
        deltaZ = Z_TERMINAL_VELOCITY;
    
    zHeight += deltaZ;
    
    if (zHeight < 0)
    {
        zHeight = 0;
        inAir = false;
    }
}

IGNORE_WALLS = inAir;

if (verify(thrower))
{
    if (thrower.SPECIAL_TRAIT == TRAIT_LOB_BAGS || thrower.SPECIAL_TRAIT == TRAIT_ROBOT)
        IGNORE_WALLS = false;
}

IGNORE_FRICTION = inAir;
event_inherited();

if (justBounced)
{
    thrower = -4;
    deltaX *= 0.65;
    deltaY *= 0.8;
}

if (justCollided)
    justCollided--;

otherObj = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, o43__CourtObject, false, true);

if (verify(otherObj))
{
    if (justCollided == 0 && otherObj.justCollided == 0 && (inAir + otherObj.inAir) != 1 && !otherObj.GHOST_OBJECT && (deltaX != 0 || deltaY != 0))
    {
        var sX = x - (2 * deltaX) - (otherObj.x - (2 * otherObj.deltaX));
        var sY = y - (2 * deltaY) - (otherObj.y - (2 * otherObj.deltaY));
        var m = sqrt((sX * sX) + (sY * sY));
        
        if (m > 0)
        {
            sX = sX / m;
            sY = sY / m;
        }
        else
        {
            sX = 0;
            sY = 0;
        }
        
        var uX = dot_product(deltaX, deltaY, sX, sY) * sX;
        var uY = dot_product(deltaX, deltaY, sX, sY) * sY;
        var wX = deltaX - uX;
        wY = deltaY - uY;
        deltaX = wX - uX;
        deltaY = wY - uY;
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
        
        if (!GHOST_OBJECT)
        {
            otherObj.sX = -sX;
            otherObj.sY = -sY;
            
            with (otherObj)
            {
                uX = dot_product(deltaX, deltaY, sX, sY) * sX;
                uY = dot_product(deltaX, deltaY, sX, sY) * sY;
                wX = deltaX - uX;
                wY = deltaY - uY;
                deltaX = wX - uX;
                deltaY = wY - uY;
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
            }
        }
        
        var totalMag = mag + otherObj.mag;
        var halfMag = totalMag / 2;
        
        if (normalX == 0 && normalY == 0)
        {
            normalX = -otherObj.normalX;
            normalY = otherObj.normalY;
        }
        
        deltaX = normalX * halfMag * 0.6;
        deltaY = normalY * halfMag * 0.6;
        justCollided = 10;
        thrower = -4;
        
        if (!GHOST_OBJECT)
        {
            if (otherObj.normalX == 0 && otherObj.normalY == 0)
            {
                otherObj.normalX = -normalX;
                otherObj.normalY = -normalY;
            }
            
            otherObj.deltaX = otherObj.normalX * halfMag * 0.6;
            otherObj.deltaY = otherObj.normalY * halfMag * 0.6;
            otherObj.justCollided = 10;
            otherObj.thrower = -4;
        }
        
        var xx = round((x + otherObj.x) / 2);
        var yy = round((y + otherObj.y) / 2);
        
        if (object_index == o43_Gatorade && otherObj.object_index == o43_Gatorade && totalMag > 1)
        {
            scrSfx(sfx_glass01, 45);
            scrFX(s43_FxHit, 1/3, xx, yy);
        }
        else if (drawHitFx && !GHOST_OBJECT && totalMag > 5)
        {
            for (var i = 0; i < 5; i++)
                mute(soundBonk[i]);
            
            scrSfx(soundBonk[scrIRandomRange(0, 4)], 45);
            scrFX(s43_FxHit, 1/3, xx, yy);
        }
    }
}

if (spinning)
{
    if ((timer % 5) == 0)
        imageAngle += 90;
    
    if (imageAngle >= 360)
        imageAngle -= 360;
}
