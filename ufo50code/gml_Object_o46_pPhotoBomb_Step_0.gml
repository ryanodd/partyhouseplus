if (flicker++ >= 30)
    flicker = 0;

if (t < 120)
    t++;
else
    instance_destroy();
