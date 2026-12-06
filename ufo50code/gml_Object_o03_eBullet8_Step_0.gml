if (speed < 3)
    speed += 0.02;
else
    instance_destroy();

if (place_meeting(x, y, oBlockPar))
    instance_destroy();
