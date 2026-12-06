y += 0.25;
sine += 2;

if (sine >= 360)
    sine -= 360;

x += (dsin(sine) * 0.5);

if (t++ >= 120)
    instance_destroy();
