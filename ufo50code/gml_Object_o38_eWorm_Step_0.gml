event_inherited();

if (!active)
    exit;

if (state == 0)
{
    sine += 0.5;
    
    if (sine >= 360)
        sine -= 360;
    
    turn = sin(degtorad(sine)) * 1;
    
    if (sine == 90 || sine == 270)
    {
        if (scrIRandomRange(0, 1) == 0)
        {
            t = 420;
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (t-- == 0)
        state = 0;
}

dir += turn;
xsp = lengthdir_x(spd, dir);
ysp = lengthdir_y(spd, dir);
scrMovX(xsp);
scrMovY(ysp);

if (place_meeting(x + sign(xsp), y, oBlockPar))
{
    xsp *= -1;
    dir = point_direction(x, y, x + xsp, y + ysp);
}

if (place_meeting(x, y + sign(ysp), oBlockPar))
{
    ysp *= -1;
    dir = point_direction(x, y, x + xsp, y + ysp);
}

var fdir = round(dir / 45);

if (((fdir * 45) % 90) == 0)
    img = 0;
else
    img = 2;

rot = floor(fdir * 0.5) * 90;

if (tt++ == 10)
{
    tt = 0;
    
    if (bite == 0)
        bite = 1;
    else
        bite = 0;
}

image_index = img + bite;

for (var i = 100; i > 0; i--)
{
    xb[i] = xb[i - 1];
    yb[i] = yb[i - 1];
}

xb[0] = x;
yb[0] = y;

for (var i = 0; i < 9; i++)
{
    if (instance_exists(body[i]))
    {
        body[i].x = xb[(i + 1) * spread];
        body[i].y = yb[(i + 1) * spread];
    }
    else
    {
        safetyKill = true;
    }
}

if (safetyKill)
    instance_destroy();
