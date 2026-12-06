function scrJPlat_UpdateObject()
{
    bounceID = -4;
    
    if (GRAVITY < 0)
    {
        scrJPlat_UpdateObjectGravityFlip();
        exit;
    }
    
    if (REPELS_MOVING_OBJECTS)
    {
        var movingObj = instance_place(x, y, oJPlat__Object);
        
        if (movingObj != -4)
        {
            if (movingObj.carrierX != 0 || movingObj.deltaX != 0)
                scrJPlat_ObjectExitWall(movingObj, false);
        }
    }
    
    if (deltaY >= TERMINAL_VELOCITY)
        deltaY = TERMINAL_VELOCITY;
    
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
    
    if (BOUNCEABLE && !ignoreFloor)
    {
        var objectBelow = collision_rectangle(bbox_left, (bbox_bottom - 2) + ADDITIONAL_HEIGHT, bbox_right, bbox_bottom + 1 + ADDITIONAL_HEIGHT, oJPlat__Object, false, true);
        
        if (objectBelow != -4)
        {
            if (objectBelow.deltaY < 0)
            {
                bounceY += (BOUNCEABLE * objectBelow.deltaY);
                bounceX += ((BOUNCEABLE * objectBelow.deltaX) / 2);
                bounceID = objectBelow;
            }
        }
    }
    
    var ground = collision_rectangle(bbox_left, ((bbox_bottom + 1) - PLATFORM_GRACE_PIXELS) + ADDITIONAL_HEIGHT, bbox_right, bbox_bottom + 1 + ADDITIONAL_HEIGHT, oJPlat____Floor, false, true);
    
    if (ground != -4 && deltaY >= 0 && !ignoreFloor)
    {
        var myHeight = ((bboxBottom() + ADDITIONAL_HEIGHT) - bbox_top) + 1;
        var myTopY = ground.bbox_top - myHeight;
        
        if (collision_rectangle(bbox_left, myTopY, bbox_right, myTopY + 1, oJPlat___Wall, false, true))
            ground = -4;
    }
    
    if (ground != -4 && deltaY >= 0 && !ignoreFloor)
    {
        onGround = true;
        offGround = 0;
        
        if (BOUNCEABLE && ground.TOP_BOUNCINESS > 0 && deltaY > 0)
        {
            bounceY += (-ground.TOP_BOUNCINESS * deltaY);
            
            if (abs(bounceY) < VERTICAL_BOUNCE_THRESHOLD)
                bounceY = 0;
        }
        
        if (deltaY > 0 && bounceY == 0)
            stopY = true;
        
        while (collision_rectangle(bbox_left, (bbox_bottom - PLATFORM_GRACE_PIXELS) + ADDITIONAL_HEIGHT, bbox_right, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat____Floor, false, true))
            y -= 1;
        
        aY = y;
    }
    else
    {
        onGround = false;
        offGround++;
    }
    
    carrierX = 0;
    
    if (onGround)
    {
        carrierPlatform = collision_rectangle(bbox_left, ((bbox_bottom + 1) - PLATFORM_GRACE_PIXELS) + ADDITIONAL_HEIGHT, bbox_right, bbox_bottom + 1 + ADDITIONAL_HEIGHT, oJPlat__ObjectJT, false, true);
        
        if (carrierPlatform == -4)
            carrierPlatform = collision_rectangle(bbox_left, ((bbox_bottom + 1) - PLATFORM_GRACE_PIXELS) + ADDITIONAL_HEIGHT, bbox_right, bbox_bottom + 1 + ADDITIONAL_HEIGHT, oJPlat__Object, false, true);
        
        if (carrierPlatform != -4)
        {
            if (carrierPlatform.CARRIES_PASSENGERS)
                carrierX = carrierPlatform.deltaX + carrierPlatform.carrierX;
        }
    }
    
    if (BOUNCEABLE && !ignoreWalls)
    {
        var objectAbove = collision_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_top, oJPlat__Object, false, true);
        
        if (objectAbove != -4)
        {
            if (objectAbove.deltaY > 0)
            {
                bounceY += (BOUNCEABLE * objectAbove.deltaY);
                bounceX += (BOUNCEABLE * objectAbove.deltaX * 2);
                bounceID = objectAbove;
            }
        }
    }
    
    var ceiling = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_top + 1, oJPlat___Wall, false, true);
    
    if (ceiling != -4 && !ignoreWalls)
    {
        inCeiling = true;
        
        if (ceiling.BOTTOM_BOUNCINESS > 0 && deltaY < 0)
            bounceY += (-ceiling.BOTTOM_BOUNCINESS * deltaY);
        
        if (deltaY < 0 && bounceY == 0)
        {
            var nudgingHappened = false;
            
            if (HORIZONTAL_NUDGING && deltaX == 0)
            {
                var nudgeMargin = floor((bbox_right - bbox_left) / 3);
                
                while (collision_rectangle(bbox_left, bbox_top, bbox_left + nudgeMargin, bbox_top + 1, oJPlat___Wall, 0, 0) && !collision_rectangle(bbox_left + nudgeMargin + 1, bbox_top, bbox_right, bbox_top + 1, oJPlat___Wall, 0, 0))
                {
                    nudgingHappened = true;
                    x++;
                }
                
                while (collision_rectangle(bbox_right - nudgeMargin, bbox_top, bbox_right, bbox_top + 1, oJPlat___Wall, 0, 0) && !collision_rectangle(bbox_left, bbox_top, bbox_right - nudgeMargin - 1, bbox_top + 1, oJPlat___Wall, 0, 0))
                {
                    nudgingHappened = true;
                    x--;
                }
                
                if (nudgingHappened)
                    aX = x;
            }
            
            if (!nudgingHappened)
            {
                if (CEILING_SLOWDOWN)
                    bounceY = deltaY / CEILING_SLOWDOWN;
                else
                    stopY = true;
            }
        }
        
        while (collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_top + 1, oJPlat___Wall, false, true))
            y += 1;
        
        aY = y;
    }
    else
    {
        inCeiling = false;
    }
    
    if (collision_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_top, oJPlat___Wall, false, true))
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
    
    if (BOUNCEABLE && !ignoreWalls)
    {
        var objectLeft = collision_rectangle(bbox_left - 1, bbox_top + 1, bbox_left, (bbox_bottom - 1) + ADDITIONAL_HEIGHT, oJPlat__Object, false, true);
        
        if (objectLeft != -4)
        {
            if (objectLeft.deltaX > 0)
            {
                bounceX += (BOUNCEABLE * objectLeft.deltaX);
                bounceID = objectLeft;
            }
        }
    }
    
    var leftWall = collision_rectangle(bbox_left - 1, bbox_top + 1, bbox_left, (bbox_bottom - 1) + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true);
    
    if (leftWall != -4 && !ignoreWalls)
    {
        touchLeft = true;
        
        if (leftWall.SIDE_BOUNCINESS > 0 && (deltaX + carrierX) < 0 && BOUNCEABLE)
            bounceX += (-leftWall.SIDE_BOUNCINESS * deltaX);
        
        if ((deltaX + carrierX) < 0 && bounceX == 0 && STOP_X_AT_WALL)
            stopX = true;
        
        while (collision_rectangle(bbox_left, bbox_top + 1, bbox_left + 1, (bbox_bottom - 1) + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true))
        {
            x += 1;
            aX = x;
        }
    }
    else
    {
        touchLeft = false;
    }
    
    if (BOUNCEABLE && !ignoreWalls)
    {
        var objectRight = collision_rectangle(bbox_right, bbox_top + 1, bbox_right + 1, (bbox_bottom - 1) + ADDITIONAL_HEIGHT, oJPlat__Object, false, true);
        
        if (objectRight != -4)
        {
            if (objectRight.deltaX < 0)
            {
                bounceX += (BOUNCEABLE * objectRight.deltaX);
                bounceID = objectRight;
            }
        }
    }
    
    var rightWall = collision_rectangle(bbox_right, bbox_top + 1, bbox_right + 1, (bbox_bottom - 1) + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true);
    
    if (rightWall != -4 && !ignoreWalls)
    {
        touchRight = true;
        
        if (rightWall.SIDE_BOUNCINESS > 0 && (deltaX + carrierX) > 0 && BOUNCEABLE)
            bounceX += (-rightWall.SIDE_BOUNCINESS * deltaX);
        
        if ((deltaX + carrierX) > 0 && bounceX == 0 && STOP_X_AT_WALL)
            stopX = true;
        
        while (collision_rectangle(bbox_right - 1, bbox_top + 1, bbox_right, (bbox_bottom - 1) + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true))
        {
            x -= 1;
            aX = x;
        }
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
    {
        if (!halfGravityOn)
            deltaY += GRAVITY;
        else
            deltaY += (GRAVITY / 2);
    }
    
    return true;
}
