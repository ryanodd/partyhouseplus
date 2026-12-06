if (t++ >= 30)
    t = 0;

yspboost *= 0.9;
sine += 8;

if (sine >= 360)
    sine -= 360;

xsp = sin(degtorad(sine)) * 0.2;
x += xsp;
y += (ysp + yspboost);

if (ysp < 0)
{
    if (y < ykill)
    {
        instance_destroy();
        exit;
    }
}
else if (y > ykill)
{
    instance_destroy();
    exit;
}
