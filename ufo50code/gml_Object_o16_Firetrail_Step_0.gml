t++;

if ((t % 1) == 0)
{
    if (ii == 0)
        ii = 1;
    else
        ii = 0;
}

if ((t % 2) == 0)
{
    if ((step + (2 * num)) > 5)
        img++;
}

if ((t % 3) == 0)
{
    step++;
    
    if (step == (8 - (num * 2)))
    {
        instance_destroy();
        exit;
    }
}

if (t == 3)
{
    if (num == 0)
    {
        var xf = lengthdir_x(8, dir);
        var yf = lengthdir_y(8, dir);
        var xu = lengthdir_x(8, dir + (90 * face));
        var yu = lengthdir_y(8, dir + (90 * face));
        
        if (place_meeting(x - xu, y - yu, oBlockSq))
            diag = false;
        
        if (place_meeting(x + xf, y + yf, o16_Firetrail))
        {
            fin = true;
        }
        else if (place_meeting(x + xf, y + yf, oBlockPar))
        {
            if (!place_meeting(x + xf + xu, y + yf + yu, oBlockPar))
            {
                diag = true;
                xf += xu;
                yf += yu;
            }
            else if (diag)
            {
                diag = false;
                dir = scrWrap(dir + (90 * face), 360);
                xf = lengthdir_x(8, dir);
                yf = lengthdir_y(8, dir);
            }
            else
            {
                fin = true;
            }
        }
        else if (!place_meeting((x + xf) - xu, (y + yf) - yu, oBlockSq))
        {
            if (place_meeting((x + xf) - xu, (y + yf) - yu, oBlockDPar))
            {
            }
            else if (place_meeting(x - xu, y - yu, oBlockDPar))
            {
                xf -= xu;
                yf -= yu;
                diag = true;
            }
            else if (diag)
            {
                diag = false;
                dir = scrWrap(dir - (90 * face), 360);
                xf = lengthdir_x(8, dir);
                yf = lengthdir_y(8, dir);
            }
            else
            {
                fin = true;
            }
        }
        
        if (!fin)
        {
            var f = instance_create(x + xf, y + yf, o16_Firetrail);
            f.dir = dir;
            f.face = face;
            f.diag = diag;
        }
    }
    
    if (num < 3)
    {
        var xx = x + lengthdir_x(8, dir + (90 * face));
        var yy = y + lengthdir_y(8, dir + (90 * face));
        
        if (!place_meeting(xx, yy, oBlockPar))
        {
            var f = instance_create(xx, yy, o16_Firetrail);
            f.num = num + 1;
            f.dir = dir;
            f.face = face;
        }
    }
}
