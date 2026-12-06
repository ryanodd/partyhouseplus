event_inherited();
coinValue = scrChoose(0, 1, 1);
image_speed = 0.2;

if (place_meeting(x - 8, y, oBlockPar))
{
    aim = 0;
    face = 1;
}
else
{
    aim = 180;
    face = -1;
}
