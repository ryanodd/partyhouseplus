event_inherited();
shrapnel = 6;
z = 0;
zsp = 1;
xStop = x;
yStop = y;

if (x < (room_width * 0.5))
{
    x = -128;
    dir = 1;
}
else
{
    x = room_width + 128;
    dir = -1;
}

y = 192;
tThrust = 0;
scr08_perspective();
