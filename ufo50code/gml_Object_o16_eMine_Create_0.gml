event_inherited();

if (place_meeting(x, y + 1, oBlockPar))
    dir = 0;
else if (place_meeting(x + 1, y, oBlockPar))
    dir = 90;
else if (place_meeting(x, y - 16, oBlockPar))
    dir = 180;
else
    dir = 270;

myDeathFx = 0;
myDeathSound = sfx_burn01;
image_index = 1;
depth += 5;
