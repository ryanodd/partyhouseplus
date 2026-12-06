image_speed = 0.5;
targetX = o45__pCrosshair.x;
targetY = o45__pCrosshair.y;
vspeed = -8;
distX = abs(x - targetX);

if (distX < 4)
{
    hspeed = 0;
}
else if (distX < 32)
{
    if (targetX > x)
        hspeed = 1;
    else if (targetX < x)
        hspeed = -1;
}
else if (distX < 64)
{
    if (targetX > x)
        hspeed = 2;
    else if (targetX < x)
        hspeed = -2;
}
else if (distX < 96)
{
    if (targetX > x)
        hspeed = 3;
    else if (targetX < x)
        hspeed = -3;
}
else if (targetX > x)
{
    hspeed = 4;
}
else if (targetX < x)
{
    hspeed = -4;
}
