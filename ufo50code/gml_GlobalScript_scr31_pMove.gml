function scr31_pMove(arg0, arg1)
{
    var xMov = arg0;
    var yMov = arg1;
    
    if (xMov == 0 && yMov == 0)
        exit;
    
    if (xMov == 0 || yMov == 0)
    {
        var xS, yS;
        
        if (dir == 0 || dir == 270)
        {
            xS = floor(xx + xMov);
            yS = floor(yy + yMov);
        }
        else
        {
            xS = ceil(xx + xMov);
            yS = ceil(yy + yMov);
        }
        
        if (dir == 0 || dir == 180)
        {
            if (instance_place(xS, yS, oBlockPar))
            {
                if (!instance_place(xS, yS - 8, oBlockPar))
                    scrMovY(-1);
                else if (!instance_place(xS, yS + 8, oBlockPar))
                    scrMovY(1);
            }
            
            scrMovY(yMov);
            scrMovX(xMov);
            exit;
        }
        else
        {
            if (instance_place(xS, yS, oBlockPar))
            {
                if (!instance_position(xS - 6, (y - 16) + (sign(yMov) * 20), oBlockPar))
                    scrMovX(-1);
                else if (!instance_position(xS + 6, (y - 16) + (sign(yMov) * 20), oBlockPar))
                    scrMovX(1);
            }
            
            scrMovX(xMov);
            scrMovY(yMov);
            exit;
        }
    }
    else
    {
        scrMovY(yMov);
        scrMovX(xMov);
        exit;
    }
}
