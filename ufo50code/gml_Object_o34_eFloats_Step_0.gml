event_inherited();
sine += 2;

if (sine > 360)
    sine -= 360;

ySpeed = sin(degtorad(sine));
y += ySpeed;

if (global.halfTime == 1)
    x += face;
