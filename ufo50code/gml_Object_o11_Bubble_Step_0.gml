y -= 0.2;
sine += 7;

if (sine > 360)
    sine -= 360;

x += (sin(degtorad(sine)) * 0.1);

if (t++ == 120)
    instance_destroy();

if (place_meeting(x, y, oBlockPar))
    instance_destroy();
