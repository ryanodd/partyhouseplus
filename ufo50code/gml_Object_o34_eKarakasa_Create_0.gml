event_inherited();
life = 2;
worth = 100;
xCenter = 8;
yCenter = 8;
face = 1;

if (y == 176)
{
    state = 10;
    y = 512;
}
else
{
    state = -1;
}

fdir = -1;
image_speed = 0;
jumpCount = 0;

if (global.g34_loop == 0)
    loopP = 1;
else
    loopP = 2;

if (instance_number(o34_eKarakasa) > 4)
{
    instance_destroy();
    exit;
}
