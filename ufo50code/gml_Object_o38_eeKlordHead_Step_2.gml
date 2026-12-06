if (!active)
    exit;

if (verify(tank))
{
    x = round(tank.x + xRel);
    y = round(tank.y + yRel + ySine);
}
