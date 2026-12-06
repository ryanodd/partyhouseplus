function scr06_PlayerAim()
{
    if (holdUp && holdLeft)
    {
        aimDir -= (sign(angle_difference(aimDir, 135)) * min(aimVel, abs(angle_difference(aimDir, 135) / 5)));
        
        if (aimVel < aimVelMax)
            aimVel += aimAcc;
    }
    else if (holdUp && holdRight)
    {
        aimDir -= (sign(angle_difference(aimDir, 45)) * min(aimVel, abs(angle_difference(aimDir, 45) / 5)));
        
        if (aimVel < aimVelMax)
            aimVel += aimAcc;
    }
    else if (holdDown && holdLeft)
    {
        aimDir -= (sign(angle_difference(aimDir, 225)) * min(aimVel, abs(angle_difference(aimDir, 225) / 5)));
        
        if (aimVel < aimVelMax)
            aimVel += aimAcc;
    }
    else if (holdDown && holdRight)
    {
        aimDir -= (sign(angle_difference(aimDir, 315)) * min(aimVel, abs(angle_difference(aimDir, 315) / 5)));
        
        if (aimVel < aimVelMax)
            aimVel += aimAcc;
    }
    else if (holdUp)
    {
        aimDir -= (sign(angle_difference(aimDir, 90)) * min(aimVel, abs(angle_difference(aimDir, 90) / 5)));
        
        if (aimVel < aimVelMax)
            aimVel += aimAcc;
    }
    else if (holdDown)
    {
        aimDir -= (sign(angle_difference(aimDir, 270)) * min(aimVel, abs(angle_difference(aimDir, 270) / 5)));
        
        if (aimVel < aimVelMax)
            aimVel += aimAcc;
    }
    else if (holdLeft)
    {
        aimDir -= (sign(angle_difference(aimDir, 180)) * min(aimVel, abs(angle_difference(aimDir, 180) / 5)));
        
        if (aimVel < aimVelMax)
            aimVel += aimAcc;
    }
    else if (holdRight)
    {
        aimDir -= (sign(angle_difference(aimDir, 0)) * min(aimVel, abs(angle_difference(aimDir, 0) / 5)));
        
        if (aimVel < aimVelMax)
            aimVel += aimAcc;
    }
    else
    {
        aimVel = 0;
    }
    
    aimVel = min(aimVel, aimVelMax);
    
    if (aimDir >= 360)
        aimDir -= 360;
    
    if (aimDir < 0)
        aimDir += 360;
}
