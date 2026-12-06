sine += 9;

if (sine >= 360)
    sine -= 360;

ys += (sin(degtorad(sine)) * 0.2);

if (state == 0)
{
    if (t++ == 120)
    {
        t = 0;
        var xpre = xpos;
        var ypre = ypos;
        
        while (xpre == xpos && ypre == ypos)
        {
            xpos = scrChoose(-1, 0, 1);
            ypos = scrChoose(-1, 0, 1);
        }
        
        xsp = ((xpos - xpre) * 16) / 60;
        ysp = ((ypos - ypre) * 16) / 60;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ == 60)
    {
        t = scrChoose(0, 30, 60);
        state = 0;
    }
    else
    {
        xx += xsp;
        yy += ysp;
    }
}

x = round(xx);
y = round(yy + ys);
