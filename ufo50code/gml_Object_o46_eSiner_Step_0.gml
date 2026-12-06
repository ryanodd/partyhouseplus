event_inherited();

if (state < 0)
    exit;

if (photoed == true)
    exit;

sine += 3;

if (sine > 360)
    sine -= 360;

ySpeed = sin(degtorad(sine)) * 0.8;
y += ySpeed;
x -= 0.5;
