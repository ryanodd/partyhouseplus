sine += 3;

if (sine > 360)
    sine -= 360;

ySpeed = sin(degtorad(sine)) * 0.5;
y += ySpeed;
