function scr13_SetGunOrigin()
{
    if (onLadder)
    {
        if (ladderYDir == -1)
        {
            xF = ORIGIN_LADDER_UP_X;
            yF = ORIGIN_LADDER_UP_Y;
            angleF = ORIGIN_LADDER_UP_ANG;
        }
        else if (ladderYDir == 1)
        {
            xF = ORIGIN_LADDER_DOWN_X;
            yF = ORIGIN_LADDER_DOWN_Y;
            angleF = ORIGIN_LADDER_DOWN_ANG;
        }
    }
    else if (aimDirection == AIM_STRAIGHT && !inCrouch)
    {
        if (faceDirection == RIGHT)
        {
            xF = ORIGIN_RIGHT_X;
            yF = ORIGIN_RIGHT_Y;
            angleF = ORIGIN_RIGHT_ANG;
        }
        else
        {
            xF = ORIGIN_LEFT_X;
            yF = ORIGIN_LEFT_Y;
            angleF = ORIGIN_LEFT_ANG;
        }
    }
    else if (aimDirection == AIM_STRAIGHT && inCrouch)
    {
        if (faceDirection == RIGHT)
        {
            xF = ORIGIN_CROUCH_RIGHT_X;
            yF = ORIGIN_CROUCH_RIGHT_Y;
            angleF = ORIGIN_CROUCH_RIGHT_ANG;
        }
        else
        {
            xF = ORIGIN_CROUCH_LEFT_X;
            yF = ORIGIN_CROUCH_LEFT_Y;
            angleF = ORIGIN_CROUCH_LEFT_ANG;
        }
    }
    else if (aimDirection == AIM_ANGLE_UP && onGround)
    {
        if (faceDirection == RIGHT)
        {
            xF = ORIGIN_UP_RIGHT_X;
            yF = ORIGIN_UP_RIGHT_Y;
            angleF = ORIGIN_UP_RIGHT_ANG;
        }
        else
        {
            xF = ORIGIN_UP_LEFT_X;
            yF = ORIGIN_UP_LEFT_Y;
            angleF = ORIGIN_UP_LEFT_ANG;
        }
    }
    else if (aimDirection == AIM_ANGLE_DOWN && onGround)
    {
        if (faceDirection == RIGHT)
        {
            xF = ORIGIN_DOWN_RIGHT_X;
            yF = ORIGIN_DOWN_RIGHT_Y;
            angleF = ORIGIN_DOWN_RIGHT_ANG;
        }
        else
        {
            xF = ORIGIN_DOWN_LEFT_X;
            yF = ORIGIN_DOWN_LEFT_Y;
            angleF = ORIGIN_DOWN_LEFT_ANG;
        }
    }
}
