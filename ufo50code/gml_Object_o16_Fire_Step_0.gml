if (speed > 0.1)
    speed *= 0.76;
else
    speed = 0;

if (place_meeting(x, y, oBlockPar))
{
    instance_destroy();
    exit;
}

if (t++ >= 3)
{
    t = 0;
    image_index++;
    
    if (step++ >= 2)
        instance_destroy();
}
