xx += (face * 0.5);
ySpeed += 0.1;
yy += ySpeed;
x = round(xx);
y = floor(yy);

if (t++ >= 60)
    instance_destroy();
