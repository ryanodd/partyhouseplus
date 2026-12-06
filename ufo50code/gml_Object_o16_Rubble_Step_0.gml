if (t++ == 30)
    instance_destroy();

flicker++;

if (flicker >= 5)
    flicker = 0;

vspeed += 0.075;
