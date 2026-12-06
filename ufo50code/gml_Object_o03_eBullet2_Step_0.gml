if (speed > 0)
    speed -= 0.01;
else
    speed = 0;

direction += 1;

if (t < 90)
    t++;
else
    instance_destroy();
