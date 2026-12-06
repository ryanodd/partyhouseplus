vspeed = approach(vspeed, 0, 0.01);

if (!blinking && vspeed < 0.25)
{
    alarm[0] = 1;
    blinking = true;
}

if (vspeed == 0)
    instance_destroy();
