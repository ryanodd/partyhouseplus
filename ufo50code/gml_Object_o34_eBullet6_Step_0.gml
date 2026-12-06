if (speed < 3)
    speed += 0.02;
else
    speed = 3;

if (!scrOnScreenEx(0))
    instance_destroy();
