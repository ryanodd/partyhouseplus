if (!active)
    exit;

if (state == 0)
{
    if (spd < spdMax)
        spd += 0.025;
    else
        spd = spdMax;
    
    if (t++ >= 90)
    {
        t = 0;
        state++;
    }
}
else if (state == 1)
{
    if (spd != 0)
        spd *= 0.95;
    
    if (t++ >= 30)
    {
        t = 0;
        
        if (spd == 0)
        {
            xx = xWarp;
            yy = yWarp;
        }
        
        dir = 15 * scrIRandomRange(0, 23);
        
        if (instance_exists(o19_Lizard))
        {
            if (!o19_Lizard.misty)
            {
                dir = point_direction(xx, yy - ySin, o19_Lizard.x, o19_Lizard.y);
                dir = round(dir / 15) * 15;
                dir += scrChoose(-15, 0, 15);
            }
        }
        
        spdMax = scrChoose(0.6, 0.9, 1.2);
        state = 0;
    }
}

sine += 4;

if (sine > 360)
    sine -= 360;

ySin += (sin(degtorad(sine)) * 0.3);
xx += lengthdir_x(spd, dir);
yy += lengthdir_y(spd, dir);
x = round(xx);
y = round(yy + ySin);

if (tt++ >= 600)
    instance_destroy();
