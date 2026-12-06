if (!active)
    exit;

xx += face;
sine += 2;

if (sine > 360)
    sine -= 360;

yy += dsin(sine);
x = round(xx);
y = round(yy);
