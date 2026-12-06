event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (abs(hspeed) > 0.1)
    hspeed *= 0.98;
else
    hspeed = 0;

if (vspeed < 1)
    vspeed += 0.05;
else
    vspeed = 1;
