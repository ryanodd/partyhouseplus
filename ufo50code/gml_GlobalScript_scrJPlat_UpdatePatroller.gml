function scrJPlat_UpdatePatroller()
{
    if (disableMovement)
        exit;
    
    if (mode == PATROL)
    {
        if (onGround || AIR_PATROL)
        {
            deltaX += (MOVE_ACCELERATION * faceDirection);
            
            if (deltaX >= MOVE_SPEED)
                deltaX = MOVE_SPEED;
            
            if (deltaX <= -MOVE_SPEED)
                deltaX = -MOVE_SPEED;
        }
        
        directionChanged--;
        
        if (TURN_AT_WALL && !directionChanged)
        {
            if (touchRight)
            {
                faceDirection = LEFT;
                directionChanged = 5;
            }
            else if (touchLeft)
            {
                faceDirection = RIGHT;
                directionChanged = 5;
            }
        }
        
        if (TURN_AT_ROOM_EDGE && !directionChanged)
        {
            if (bboxRight() >= room_width)
            {
                faceDirection = LEFT;
                directionChanged = 5;
            }
            else if (bbox_left <= 0)
            {
                faceDirection = RIGHT;
                directionChanged = 5;
            }
        }
        
        if (TURN_AT_PATROLLER && !directionChanged)
        {
            if (collision_rectangle(bbox_right, bbox_top, bbox_right + ceil(2 * MOVE_SPEED), bbox_bottom, oJPlat_PatrollerJT, 0, 1))
            {
                faceDirection = LEFT;
                directionChanged = 20;
                deltaX *= -1;
            }
            else if (collision_rectangle(bbox_left - ceil(2 * MOVE_SPEED), bbox_top, bbox_left, bbox_bottom, oJPlat_PatrollerJT, 0, 1))
            {
                faceDirection = RIGHT;
                directionChanged = 20;
                deltaX *= -1;
            }
        }
        
        if (TURN_AT_OBJECT_JT && !directionChanged)
        {
            if (collision_rectangle(bbox_right, bbox_top, bbox_right + ceil(2 * MOVE_SPEED), bbox_bottom, oJPlat__ObjectJT, 0, 1))
            {
                faceDirection = LEFT;
                directionChanged = 20;
                deltaX *= -1;
            }
            else if (collision_rectangle(bbox_left - ceil(2 * MOVE_SPEED), bbox_top, bbox_left, bbox_bottom, oJPlat__ObjectJT, 0, 1))
            {
                faceDirection = RIGHT;
                directionChanged = 20;
                deltaX *= -1;
            }
        }
        
        if (TURN_AT_OBJECT_NS && !directionChanged)
        {
            if (collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom, oJPlat__ObjectNS, 0, 1))
            {
                faceDirection = LEFT;
                directionChanged = 20;
            }
            else if (collision_rectangle(bbox_left - 1, bbox_top, bbox_left, bbox_bottom, oJPlat__ObjectNS, 0, 1))
            {
                faceDirection = RIGHT;
                directionChanged = 20;
            }
        }
        
        if (TURN_AT_EDGE && onGround && !directionChanged)
        {
            var rectTop, rectBot;
            
            if (GRAVITY > 0)
            {
                rectTop = bbox_bottom + ADDITIONAL_HEIGHT;
                rectBot = bbox_bottom + ADDITIONAL_HEIGHT + DROP_PIXEL_TOLERANCE;
            }
            else
            {
                rectTop = bbox_top - DROP_PIXEL_TOLERANCE;
                rectBot = bbox_top;
            }
            
            if (faceDirection == LEFT)
            {
                if (!collision_rectangle(bbox_left, rectTop, bbox_left + EDGE_PIXEL_TOLERANCE, rectBot, oJPlat____Floor, false, true))
                {
                    faceDirection = RIGHT;
                    directionChanged = 5;
                }
            }
            else if (faceDirection == RIGHT)
            {
                if (!collision_rectangle(bbox_right - EDGE_PIXEL_TOLERANCE, rectTop, bbox_right, rectBot, oJPlat____Floor, false, true))
                {
                    faceDirection = LEFT;
                    directionChanged = 5;
                }
            }
        }
    }
}
