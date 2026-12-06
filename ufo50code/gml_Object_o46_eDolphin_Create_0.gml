event_inherited();
life = 2;
photoType = 3;

if (instance_place(x - 1, y, oBlockPar))
{
    rotate = 0;
}
else if (instance_place(x, y + 1, oBlockPar))
{
    rotate = 1;
    photoType = 9;
}
else if (instance_place(x + 1, y, oBlockPar))
{
    rotate = 2;
}
else
{
    rotate = 3;
}

dir = 90 * rotate;
xd = x + lengthdir_x(8, dir);
yd = y + lengthdir_y(8, dir);
image_index = rotate;
depth = 10;
