t++;

if (z > 0)
    z += zVel;

if (zVel > -3)
    zVel -= 0.25;
else
    instance_destroy();
