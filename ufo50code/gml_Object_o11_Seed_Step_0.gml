if (!instance_exists(dad))
{
    instance_destroy();
    exit;
}

var xTrack = dad.x - (16 * dad.face);
var yTrack = dad.y - 12;

if (x < (xTrack - 12))
{
    if (xsp < 0)
        xsp *= 0.9;
    
    if (x > (xTrack - 16))
        xsp += acc;
    else
        xsp += (acc * 2);
}
else if (x > (xTrack + 12))
{
    if (xsp > 0)
        xsp *= 0.9;
    
    if (x < (xTrack + 16))
        xsp -= acc;
    else
        xsp -= (acc * 2);
}
else if (abs(xsp) > 0.1)
{
    xsp *= 0.95;
}
else
{
    xsp = 0;
}

xsp = clamp(xsp, -1.5, 1.5);
xx += xsp;
var yref = y - ysin;

if (yref < (yTrack - 4))
{
    if (ysp < 0)
        ysp *= 0.9;
    
    if (yref > (yTrack - 24))
        ysp += acc;
    else
        ysp += (acc * 2);
}
else if (yref > (yTrack + 4))
{
    if (ysp > 0)
        ysp *= 0.9;
    
    if (yref < (yTrack + 24))
        ysp -= acc;
    else
        ysp -= (acc * 2);
}
else if (abs(ysp) > 0.1)
{
    ysp *= 0.9;
}
else
{
    ysp = 0;
}

ysp = clamp(ysp, -1.5, 1.5);
yy += ysp;
sine -= 3;

if (sine <= 0)
    sine += 360;

ysin += (dsin(sine) * 0.3);
x = round(xx);
y = round(yy + ysin);
