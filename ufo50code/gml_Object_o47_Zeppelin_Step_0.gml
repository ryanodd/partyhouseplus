if (death > 0)
    exit;

x = room_width / 2;

if (active)
{
    if (abs((32 + (sin(time) * 4)) - y) > 1)
        y += (((32 + (sin(time) * 4)) - y) / 50);
    else
        y = 32 + (sin(time) * 4);
}

balloony = (y - 23) + (sin(time + 0.3) * 6);
time += 0.025;
var _turretCount = 3;

if (verify(boyCenter))
{
    boyCenter.x = x;
    boyCenter.y = y + 21;
}
else
{
    _turretCount--;
}

if (verify(boyLeft))
{
    boyLeft.x = x - 80;
    boyLeft.y = y + 21;
}
else
{
    _turretCount--;
}

if (verify(boyRight))
{
    boyRight.x = x + 80;
    boyRight.y = y + 21;
}
else
{
    _turretCount--;
}

if (verify(main))
{
    main.x = x;
    main.y = y;
}

if (_turretCount <= 0)
    event_user(0);
