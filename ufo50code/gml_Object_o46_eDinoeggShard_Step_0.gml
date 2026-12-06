event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (place_meeting(x, y, oBlockPar))
    instance_destroy();
