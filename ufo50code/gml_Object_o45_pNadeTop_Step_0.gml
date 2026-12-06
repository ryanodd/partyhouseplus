if (state == 0)
{
}
else if (speed > 0)
{
    speed -= 0.1;
}
else
{
    speed = 0;
}

x = clamp(x, o45__Game.areaX + 32, (o45__Game.areaX + o45__Game.areaWidth) - 32);
y = clamp(y, o45__Game.areaY + 32, (o45__Game.areaY + o45__Game.areaHeight) - 32);

if (zVel < 4)
    zVel += 0.2;

z += zVel;

if (z >= 0)
{
    z = 0;
    
    if (state == 0)
    {
        state = 1;
        alarm[0] = 80;
    }
    
    if (abs(zVel) < 0.5)
        zVel = 0;
    else
        zVel = -zVel * 0.5;
}

if (abs(zVel) < 0.05)
    zVel = 0;
