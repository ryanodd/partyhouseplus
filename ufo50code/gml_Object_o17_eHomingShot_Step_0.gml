event_inherited();

if (t++ >= 3)
    t = 0;

if (state == 0)
{
    if (speed > 0.2)
    {
        speed -= 0.1;
    }
    else
    {
        speed = 0.2;
        state = 1;
    }
}
else if (state == 1)
{
    if (instance_exists(oPlayer))
    {
        target = oPlayer;
        var pdir = point_direction(x, y, target.x, target.y);
        pdir = round(pdir / 30) * 30;
        
        if (turnClockwise)
            direction -= 6;
        else
            direction += 6;
        
        direction = scrWrap(direction, 360);
        
        if (abs(direction - pdir) < 12)
        {
            miscCount = 90;
            state = 2;
        }
    }
}
else if (state == 2)
{
    if (instance_exists(target))
    {
        var pdir = point_direction(x, y, target.x, target.y);
        pdir = round(pdir / 15) * 15;
        var turn = angle_difference(pdir, direction) * (miscCount / 90);
        turn = clamp(turn, -6, 6);
        direction += turn;
        direction = round(direction);
        
        if (miscCount-- <= 0)
        {
            state = 3;
            trail = false;
        }
    }
    else
    {
        state = 3;
        trail = false;
    }
}

if (state > 0)
{
    if (speed < 2.4)
    {
        speed *= 1.2;
        speed = min(speed, 2.4);
    }
}

for (var i = 10; i > 0; i--)
{
    xTrail[i] = xTrail[i - 1];
    yTrail[i] = yTrail[i - 1];
}

xTrail[0] = x;
yTrail[0] = y;
