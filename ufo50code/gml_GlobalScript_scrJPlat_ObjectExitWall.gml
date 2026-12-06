function scrJPlat_ObjectExitWall(arg0, arg1)
{
    with (arg0)
    {
        var objectCheck;
        
        if (arg1)
            objectCheck = oJPlat___Wall;
        else
            objectCheck = oJPlat__ObjectNS;
        
        var leftWall = collision_rectangle(bbox_left - 1, bbox_top + 1, bbox_left + 1, (bbox_bottom - 1) + ADDITIONAL_HEIGHT, objectCheck, false, true);
        
        if (instance_exists(leftWall) && !ignoreWalls)
        {
            touchLeft = true;
            
            if (deltaX < 0 && bounceX == 0)
                stopX = true;
            
            while (collision_rectangle(bbox_left, bbox_top + 1, bbox_left + 1, (bbox_bottom - 1) + ADDITIONAL_HEIGHT, objectCheck, false, true))
                x += 1;
            
            aX = x;
        }
        else
        {
            touchLeft = false;
        }
        
        var rightWall = collision_rectangle(bbox_right - 1, bbox_top + 1, bbox_right + 1, (bbox_bottom - 1) + ADDITIONAL_HEIGHT, objectCheck, false, true);
        
        if (instance_exists(rightWall) && !ignoreWalls)
        {
            touchRight = true;
            
            if (deltaX > 0 && bounceX == 0)
                stopX = true;
            
            while (collision_rectangle(bbox_right - 1, bbox_top + 1, bbox_right, (bbox_bottom - 1) + ADDITIONAL_HEIGHT, objectCheck, false, true))
                x -= 1;
            
            aX = x;
        }
        else
        {
            touchRight = false;
        }
    }
}
