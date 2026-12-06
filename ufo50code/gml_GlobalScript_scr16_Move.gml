function scr16_Move(arg0, arg1)
{
    moveDir = arg0;
    var dchange = arg1;
    var fdir;
    
    if (arg0 == 1)
        fdir = arg1 - 90;
    else
        fdir = arg1 + 90;
    
    if ((arg1 % 90) == 0)
    {
        var xc = x + lengthdir_x(16, fdir);
        var yc = y + lengthdir_y(16, fdir);
        
        if (canPush && (dir == 90 || dir == 270))
        {
            var pblock = instance_place(xc, yc, o16_PushBlock);
            
            if (instance_exists(pblock))
            {
                pblock.xx = lengthdir_x(16, fdir);
                
                with (pblock)
                {
                    if (state == 0 && !place_meeting(x + xx, y, oBlockPar))
                    {
                        x += xx;
                        doff = sign(xx) * 8;
                    }
                }
            }
        }
        
        if (!instance_place(xc, yc, oBlockSq))
        {
            if (instance_place(xc, yc, oBlockDPar))
            {
                xStep = lengthdir_x(8, fdir);
                yStep = lengthdir_y(8, fdir);
                dchange = arg1 + (45 * arg0);
            }
            else if (instance_place(xc + lengthdir_x(8 * arg0, fdir - 90), yc + lengthdir_y(8 * arg0, fdir - 90), oBlockSq))
            {
                xStep = lengthdir_x(8, fdir);
                yStep = lengthdir_y(8, fdir);
            }
            else if (instance_place(xc + lengthdir_x(8, fdir - (90 * arg0)), yc + lengthdir_y(8, fdir - (90 * arg0)), oBlockDPar))
            {
                xStep = lengthdir_x(8, fdir) + lengthdir_x(8, fdir - (90 * arg0));
                yStep = lengthdir_y(8, fdir) + lengthdir_y(8, fdir - (90 * arg0));
                dchange = arg1 - (45 * arg0);
            }
        }
    }
    else
    {
        var xc = x + lengthdir_x(16, fdir + 45);
        var yc = y + lengthdir_y(16, fdir + 45);
        xc += lengthdir_x(16, fdir - 45);
        yc += lengthdir_y(16, fdir - 45);
        
        if (instance_place(xc, yc, oBlockSq))
        {
            xStep = lengthdir_x(8, fdir + (45 * arg0));
            yStep = lengthdir_y(8, fdir + (45 * arg0));
            dchange = arg1 + (45 * arg0);
        }
        else
        {
            xStep = lengthdir_x(8, fdir + 45) + lengthdir_x(8, fdir - 45);
            yStep = lengthdir_y(8, fdir + 45) + lengthdir_y(8, fdir - 45);
            
            if (!instance_place(xc, yc, oBlockDPar))
                dchange = arg1 - (45 * arg0);
        }
    }
    
    if (dchange >= 360)
        dchange -= 360;
    else if (dchange < 0)
        dchange += 360;
    
    return dchange;
}
