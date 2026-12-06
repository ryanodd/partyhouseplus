if (ySpeed < 3)
    ySpeed += 0.1;
else
    ySpeed = 3;

y += ySpeed;
x += xSpeed;

if (t++ >= 60)
    instance_destroy();
