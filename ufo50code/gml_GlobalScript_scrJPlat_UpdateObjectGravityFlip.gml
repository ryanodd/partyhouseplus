function scrJPlat_UpdateObjectGravityFlip()
{
    if (deltaY <= -TERMINAL_VELOCITY)
        deltaY = -TERMINAL_VELOCITY;
    
    if (bounceY != 0)
    {
        deltaY = bounceY;
        bounceY = 0;
    }
    
    if (stopY)
    {
        deltaY = 0;
        stopY = false;
    }
    
    aY += deltaY;
    y = round(aY);
    var ground = collision_rectangle(bbox_left, (bbox_top - 1) + PLATFORM_GRACE_PIXELS, bbox_right, bbox_top - 1, oJPlat____Floor, false, true);
    
    if (instance_exists(ground) && deltaY <= 0 && !ignoreFloor)
    {
        onGround = true;
        
        if (deltaY < 0 && bounceY == 0)
            stopY = true;
        
        while (collision_rectangle(bbox_left, bbox_top + 3, bbox_right, bbox_top, oJPlat____Floor, false, true))
            y += 1;
        
        aY = y;
    }
    else
    {
        onGround = false;
    }
    
    carrierX = 0;
    
    if (onGround)
    {
        carrierPlatform = collision_rectangle(bbox_left, (bbox_top - 1) + PLATFORM_GRACE_PIXELS, bbox_right, bbox_top - 1, oJPlat__ObjectJT, false, true);
        
        if (!ver(carrierPlatform))
            carrierPlatform = collision_rectangle(bbox_left, (bbox_top - 1) + PLATFORM_GRACE_PIXELS, bbox_right, bbox_top - 1, oJPlat__Object, false, true);
        
        if (instance_exists(carrierPlatform))
        {
            if (carrierPlatform.CARRIES_PASSENGERS)
                carrierX = carrierPlatform.deltaX + carrierPlatform.carrierX;
        }
    }
    
    var ceiling = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom - 1, oJPlat___Wall, false, true);
    
    if (instance_exists(ceiling) && !ignoreWalls)
    {
        inCeiling = true;
        
        if (deltaY > 0 && bounceY == 0)
        {
            if (CEILING_SLOWDOWN)
                bounceY = deltaY / CEILING_SLOWDOWN;
            else
                stopY = true;
        }
        
        while (collision_rectangle(bbox_left, bbox_bottom + 1, bbox_right, bbox_bottom, oJPlat___Wall, false, true))
            y -= 1;
        
        aY = y;
    }
    else
    {
        inCeiling = false;
    }
    
    if (collision_rectangle(bbox_left, bbox_bottom + 1, bbox_right, bbox_bottom, oJPlat___Wall, false, true))
        touchCeiling = true;
    else
        touchCeiling = false;
    
    if (bounceX != 0)
    {
        deltaX = bounceX;
        bounceX = 0;
    }
    
    if (stopX)
    {
        deltaX = 0;
        carrierX = 0;
        stopX = false;
    }
    
    aX += deltaX;
    aX += carrierX;
    x = round(aX);
    var leftWall = collision_rectangle(bbox_left - 1, bbox_top + 1, bbox_left, bbox_bottom - 1, oJPlat___Wall, false, true);
    
    if (instance_exists(leftWall) && !ignoreWalls)
    {
        touchLeft = true;
        
        if (leftWall.SIDE_BOUNCINESS > 0 && deltaX < 0 && BOUNCEABLE)
            bounceX += (-leftWall.SIDE_BOUNCINESS * deltaX);
        
        if (deltaX < 0 && bounceX == 0 && STOP_X_AT_WALL)
            stopX = true;
        
        while (collision_rectangle(bbox_left, bbox_top + 1, bbox_left + 1, bbox_bottom - 1, oJPlat___Wall, false, true))
            x += 1;
        
        aX = x;
    }
    else
    {
        touchLeft = false;
    }
    
    var rightWall = collision_rectangle(bbox_right, bbox_top + 1, bbox_right + 1, bbox_bottom - 1, oJPlat___Wall, false, true);
    
    if (instance_exists(rightWall) && !ignoreWalls)
    {
        touchRight = true;
        
        if (rightWall.SIDE_BOUNCINESS > 0 && deltaX > 0 && BOUNCEABLE)
            bounceX += (-rightWall.SIDE_BOUNCINESS * deltaX);
        
        if (deltaX > 0 && bounceX == 0 && STOP_X_AT_WALL)
            stopX = true;
        
        while (collision_rectangle(bbox_right - 1, bbox_top + 1, bbox_right, bbox_bottom - 1, oJPlat___Wall, false, true))
            x -= 1;
        
        aX = x;
    }
    else
    {
        touchRight = false;
    }
    
    if (onGround)
    {
        if (deltaX > 0)
        {
            deltaX -= FRICTION;
            
            if (deltaX < 0)
                deltaX = 0;
        }
        
        if (deltaX < 0)
        {
            deltaX += FRICTION;
            
            if (deltaX > 0)
                deltaX = 0;
        }
    }
    
    if (!onGround)
    {
        if (deltaX > 0)
        {
            deltaX -= AIR_RESISTANCE;
            
            if (deltaX < 0)
                deltaX = 0;
        }
        
        if (deltaX < 0)
        {
            deltaX += AIR_RESISTANCE;
            
            if (deltaX > 0)
                deltaX = 0;
        }
    }
    
    if (!onGround && gravityOn)
        deltaY += GRAVITY;
}
