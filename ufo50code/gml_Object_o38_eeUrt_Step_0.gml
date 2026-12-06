if (!init)
{
    init = true;
    
    for (var i = 0; i < 3; i++)
    {
        legdir[i] = 150 + (120 * i);
        var ldir = legdir[i] + scrIRandomRange(-15, 15);
        leggrip[i] = true;
        legstretch[i] = 1;
        xleg[i][0] = x;
        yleg[i][0] = y;
        var safety = 0;
        
        while (!collision_rectangle(xleg[i][0] - 4, yleg[i][0] - 4, xleg[i][0] + 4, yleg[i][0] + 4, oBlockPar, 0, 0))
        {
            xleg[i][0] += lengthdir_x(4, ldir);
            yleg[i][0] += lengthdir_y(4, ldir);
            safety++;
            
            if (safety >= 100)
            {
                ldir += scrChoose(-15, 15);
                xleg[i][0] = x;
                yleg[i][0] = y;
            }
            
            if (safety >= 300)
            {
                instance_destroy();
                break;
            }
        }
        
        xleg[i][0] = round(xleg[i][0] / 8) * 8;
        yleg[i][0] = round(yleg[i][0] / 8) * 8;
        
        for (var j = 1; j < 9; j++)
        {
            var stretch = j * 0.125;
            xleg[i][j] = lerp(x, xleg[i][0], stretch);
            yleg[i][j] = lerp(y, yleg[i][0], stretch);
        }
    }
    
    xcenter = round((xleg[0][0] + xleg[1][0] + xleg[2][0]) / 3);
    ycenter = round((yleg[0][0] + yleg[1][0] + yleg[2][0]) / 3);
}

event_inherited();

if (!active)
    exit;

if (tImg++ >= 30)
{
    tImg = 0;
    
    if (limg == 0)
        limg = 1;
    else
        limg = 0;
}

if (state == 0)
{
    if (t++ >= 60)
    {
        t = 0;
        
        if (lengthdir_y(16, legdir[legactive]) < 0)
            legdir[legactive] = scrIRandomRange(225, 315);
        else
            legdir[legactive] = scrIRandomRange(45, 135);
        
        leggrip[legactive] = false;
        cspd = 0.02;
        recenter = true;
        state++;
    }
}
else if (state == 1)
{
    var i;
    
    for (i = 0; i < 3; i++)
    {
        if (!leggrip[i] && legstretch[i] > 0)
        {
            legstretch[i] *= 0.8;
            
            if (legstretch[i] < 0.03)
                legstretch[i] = 0;
        }
    }
    
    if (t++ >= 60)
    {
        t = 0;
        lspd = 0;
        cspd = 0.005;
        var ldir = legdir[legactive] + scrIRandomRange(-15, 15);
        xleg[legactive][0] = x;
        yleg[legactive][0] = y;
        var safety = 0;
        
        while (!collision_rectangle(xleg[legactive][0] - 4, yleg[legactive][0] - 4, xleg[legactive][0] + 4, yleg[legactive][0] + 4, oBlockPar, 0, 0))
        {
            xleg[legactive][0] += lengthdir_x(4, ldir);
            yleg[legactive][0] += lengthdir_y(4, ldir);
            safety++;
            
            if (safety >= 100)
            {
                ldir += scrChoose(-15, 15);
                xleg[i][0] = x;
                yleg[i][0] = y;
            }
            
            if (safety >= 300)
            {
                instance_destroy();
                break;
            }
        }
        
        xleg[legactive][0] = round(xleg[legactive][0] / 8) * 8;
        yleg[legactive][0] = round(yleg[legactive][0] / 8) * 8;
        state++;
    }
}
else if (state == 2)
{
    for (var i = 0; i < 3; i++)
    {
        lspd += 0.001;
        
        if (legstretch[i] < 1)
        {
            legstretch[i] += lspd;
            
            if (legstretch[i] >= 1)
            {
                legstretch[i] = 1;
                leggrip[i] = true;
                cspd = 0.005;
                recenter = true;
                state++;
                break;
            }
        }
    }
}
else if (state == 3)
{
    if (t++ >= 60)
    {
        t = 0;
        legactive = scrChoose(0, 1, 2);
        lbalance = 0;
        
        for (var i = 0; i < 3; i++)
        {
            if (yleg[i][0] <= y)
                lbalance--;
            else
                lbalance++;
        }
        
        if (abs(lbalance) == 1)
        {
            if (lbalance < 0)
            {
                var safety = 0;
                
                while (yleg[legactive][0] > y)
                {
                    legactive = scrChoose(0, 1, 2);
                    
                    if (safety++ >= 100)
                    {
                        instance_destroy();
                        break;
                    }
                }
            }
            else
            {
                var safety = 0;
                
                while (yleg[legactive][0] < y)
                {
                    legactive = scrChoose(0, 1, 2);
                    
                    if (safety++ >= 100)
                    {
                        instance_destroy();
                        break;
                    }
                }
            }
        }
        
        state = 0;
    }
}

if (recenter)
{
    recenter = false;
    
    if (leggrip[0] && leggrip[1] && leggrip[2])
    {
        xcenter = round((xleg[0][0] + xleg[1][0] + xleg[2][0]) / 3);
        ycenter = round((yleg[0][0] + yleg[1][0] + yleg[2][0]) / 3);
    }
    else if (!leggrip[0])
    {
        xcenter = round((xleg[1][0] + xleg[2][0]) / 2);
        ycenter = round((yleg[1][0] + yleg[2][0]) / 2);
    }
    else if (!leggrip[1])
    {
        xcenter = round((xleg[0][0] + xleg[2][0]) / 2);
        ycenter = round((yleg[0][0] + yleg[2][0]) / 2);
    }
    else
    {
        xcenter = round((xleg[0][0] + xleg[1][0]) / 2);
        ycenter = round((yleg[0][0] + yleg[1][0]) / 2);
    }
    
    var safety = 0;
    
    while (place_meeting(xcenter, ycenter, oBlockPar))
    {
        xcenter += lengthdir_x(4, point_direction(xcenter, y, x, y));
        ycenter += lengthdir_y(4, point_direction(x, ycenter, x, y));
        
        if (safety++ >= 100)
        {
            instance_destroy();
            break;
        }
    }
    
    xcenter = round(xcenter / 16) * 16;
    ycenter = round(ycenter / 16) * 16;
}

if (abs(xx - xcenter) > 0.5 || abs(yy - ycenter) > 0.5)
{
    xsp -= ((x - xcenter) * cspd);
    ysp -= ((y - ycenter) * cspd);
    xsp *= 0.85;
    ysp *= 0.85;
}
else
{
    xx = xcenter;
    yy = ycenter;
}

xx += xsp;
yy += ysp;
x = round(xx);
y = round(yy);

for (var i = 0; i < 3; i++)
{
    for (var j = 1; j < 9; j++)
    {
        var stretch = j * 0.125 * legstretch[i];
        xleg[i][j] = round(lerp(x, xleg[i][0], stretch));
        yleg[i][j] = round(lerp(y, yleg[i][0], stretch));
    }
}
