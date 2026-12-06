sprite_index = s40_Block;
depth = 90;
state = 0;

if (place_meeting(x, y - 1, oBlockPar))
{
    tRef = 0;
    t = tRef;
    dir = -1;
}
else
{
    tRef = 90;
    t = tRef;
    dir = 1;
}

spear = instance_create(x, y, o40_Spear);
spear.dir = dir;
