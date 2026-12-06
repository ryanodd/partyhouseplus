if (alarm[1] > 0)
{
    alarm[0] = scrIRandomRange(40, 60);
    x = xstart;
    y = ystart;
    exit;
}

hspeed *= 0.9;

if (vspeed < -0.5)
    vspeed *= 0.8;
else
    vspeed = approach(vspeed, 0.5, 0.1);
