function scr13_SetAimAngle()
{
    if (holdUp && onGround && !loadAimDelay && !loading && !inCrouch)
    {
        aimDirection = AIM_ANGLE_UP;
        
        if (loaded)
            deltaX = 0;
    }
    else if (inCrouch && faceDirection == RIGHT && onGround && !collision_rectangle(x + 4, bbox_bottom, x + 8, bbox_bottom + 1, oJPlat____Floor, false, true))
    {
        aimDirection = AIM_ANGLE_DOWN;
    }
    else if (inCrouch && faceDirection == LEFT && onGround && !collision_rectangle(x - 8, bbox_bottom, x - 4, bbox_bottom + 1, oJPlat____Floor, false, true))
    {
        aimDirection = AIM_ANGLE_DOWN;
    }
    else
    {
        aimDirection = AIM_STRAIGHT;
    }
}
