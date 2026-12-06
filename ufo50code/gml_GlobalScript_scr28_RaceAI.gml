function scr28_RaceAI()
{
    fire1pressed = false;
    var xspT = xSpeed + xSpeedXtra;
    var yspT = ySpeed + ySpeedXtra;
    var n = node[currNode];
    
    if (nudge > 0)
    {
        nudge--;
        exit;
    }
    
    if (collision_rectangle(x - 24, y - 24, x + 24, y + 24, n, 0, 0))
    {
        if (currNode < 8)
            currNode++;
        else
            currNode = 1;
    }
    
    tReact += scrIRandomRange(1, 4);
    
    if (tReact >= react)
    {
        tReact = 0;
        holdLeft = false;
        holdRight = false;
        fire2 = false;
        
        if (abs(x - (n.x + 8)) > 16)
        {
            rrr = scrIRandomRange(-6, 6);
            
            if (x < (n.x + 8 + rrr))
                holdRight = true;
            else if (x > (n.x + 8 + rrr))
                holdLeft = true;
        }
        
        var rrr = scrIRandomRange(-4, 4);
        
        if (y > (n.y + 8 + rrr))
            fire2 = true;
    }
    
    var turbopadd = collision_rectangle(x, y - 24, x + (xspT * 32), y + 24, o28_TurbopadL, 0, 0);
    
    if (turbopadd)
    {
        if (y < (turbopadd.y + 4))
            fire2 = false;
        else if (y > (turbopadd.y + 12))
            fire2 = true;
    }
    
    if (collision_rectangle(x - 2, y, x + 2, y + 16 + (4 * yspT), oBlockPar, 0, 0) && ySpeed > -0.3)
        fire2 = true;
    else if (collision_rectangle(x - 2, y, x + 2, (y - 16) + (4 * yspT), oBlockPar, 0, 0) && ySpeed < 0.3)
        fire2 = false;
    
    if (collision_rectangle((x - 16) + (4 * xspT), y - 2, x, y + 2, oBlockPar, 0, 0) && xSpeed < 0.3)
    {
        holdleft = false;
        holdRight = true;
    }
    else if (collision_rectangle(x + 16 + (4 * xspT), y - 2, x, y + 2, oBlockPar, 0, 0) && xSpeed > -0.3)
    {
        holdRight = false;
        holdLeft = true;
    }
    
    if (!inGoal)
    {
        tSlash--;
        
        if (tSlash <= 0)
        {
            if (scrIRandomRange(0, 3) == 0)
            {
                var otherUfoL = collision_rectangle(x - 16, y - 4, x - 6, y + 4, oUFO, 0, 1);
                var otherUfoR = collision_rectangle(x + 16, y - 4, x + 6, y + 4, oUFO, 0, 1);
                
                if (otherUfoL)
                {
                    if (otherUfoL.human)
                        tHumanSlash = 10;
                    
                    tSlash = scrChoose(10, 30, 60, 90);
                    holdRight = false;
                    holdLeft = true;
                    fire1pressed = true;
                }
                else if (otherUfoR)
                {
                    if (otherUfoR.human)
                        tHumanSlash = 10;
                    
                    tSlash = scrChoose(10, 30, 60, 90);
                    holdLeft = false;
                    holdRight = true;
                    fire1pressed = true;
                }
            }
        }
    }
}
