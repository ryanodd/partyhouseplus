event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (!attached)
{
    if (speed < 4)
        speed += 0.1;
}
else if (!instance_exists(dad))
{
    direction = 270;
    
    if (speed < 4)
        speed += 0.05;
}

if (place_meeting(x, y, oBlockPar))
    instance_destroy();
