event_inherited();
life = 1;
dropRate = 0;
dangerous = false;
invincible = 2;
runIn = true;
yOff = 0;
t = 110;

if (place_meeting(x, y - 16, oBlockPar))
{
    dir = 90;
    image_index = 1;
    face = 1;
}
else
{
    dir = 270;
    image_index = 0;
    face = 1;
}
