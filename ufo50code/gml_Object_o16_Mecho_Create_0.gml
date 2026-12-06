init = false;
state = 0;
xx = 0;
yy = 0;
dly = 0;

if (image_xscale < 1)
{
    sprite_index = s16_MechoB;
    image_xscale = 1;
}
else if (image_yscale < 1)
{
    sprite_index = s16_MechoC;
    image_yscale = 1;
}

depth = 90;
