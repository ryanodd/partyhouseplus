y -= 0.25;
xsin = scrWrap(xsin - 4, 360);
x += (dsin(xsin) * 0.1);

if (t++ >= 240)
{
    instance_destroy();
    exit;
}

if (place_meeting(x, y, oBlockPar))
    instance_destroy();
