if (!active)
    exit;

if (abs(xsp) > 0.1)
    xsp *= 0.98;
else
    xsp = 0;

if (abs(ysp) > 0.1)
    ysp *= 0.98;
else
    ysp = 0;

t++;

if (t == 40)
    image_index = 0;

if (t >= 60)
{
    t = 0;
    image_index = 1;
    rot = dir;
    xsp = lengthdir_x(1, dir);
    ysp = lengthdir_y(1, dir);
}

xx += xsp;
yy += ysp;
x = floor(xx);
y = floor(yy);
var turner = instance_position(x, y, o19_Dir);

if (turner)
{
    if (turner != pTurner)
    {
        xref = turner.x + 8;
        yref = turner.y + 8;
        
        if ((dir == 0 && x >= xref) || (dir == 90 && y <= yref) || (dir == 180 && x <= xref) || (dir == 270 && y >= yref))
        {
            pTurner = turner;
            dir = scrWrap(dir - (90 * turner.turn), 360);
        }
    }
}

if (dir == 0 || dir == 180)
{
    if (yy != yref)
    {
        if (abs(yy - yref) > 0.2)
            yy += ((yref - yy) * 0.05);
        else
            yy = yref;
    }
}
else if (xx != xref)
{
    if (abs(xx - xref) > 0.2)
        xx += ((xref - xx) * 0.05);
    else
        xx = xref;
}

for (var i = 36; i > 0; i--)
{
    xTrail[i] = xTrail[i - 1];
    yTrail[i] = yTrail[i - 1];
}

xTrail[0] = x;
yTrail[0] = y;
