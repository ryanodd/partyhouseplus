event_inherited();

if (vspeed < 6)
    vspeed += 0.1;

if (hspeed < 0)
    hspeed += 0.05;
else if (hspeed > 0)
    hspeed -= 0.05;
