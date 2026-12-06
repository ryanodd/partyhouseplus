if (!active)
    exit;

if (!init)
{
    gravity = 0.125;
    maxspeed = 5.25;
    speed = maxspeed;
    direction = 115;
    init = true;
}

speed = min(speed, maxspeed);

if (y > (ystart + 32))
{
    x = xstart;
    y = ystart;
    speed = maxspeed;
    direction = 115;
}
