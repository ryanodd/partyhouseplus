if (disabled)
    exit;

scr48_SetDepth(25);
x += xSpeed;
y += ySpeed;
distanceTraveled += abs(xSpeed);
distanceTraveled += abs(ySpeed);
