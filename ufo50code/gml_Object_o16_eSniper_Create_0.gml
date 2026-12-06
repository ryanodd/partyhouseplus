event_inherited();
life = 3;

if (instance_place(x - 1, y, oBlockPar))
{
    face = 1;
    xOff = 0;
    xAim = x + 16;
}
else
{
    face = -1;
    xOff = 16;
    xAim = x;
}
