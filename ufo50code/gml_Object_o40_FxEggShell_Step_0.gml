ySpeed += 0.2;
y += ySpeed;
x += face;

if (t < 15)
    t++;
else
    instance_destroy();
