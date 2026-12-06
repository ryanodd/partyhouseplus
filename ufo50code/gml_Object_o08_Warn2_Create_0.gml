z = 0;
image_speed = 0.2;
scr08_perspective();
depth = 1;
state = 0;
siz = 24;

for (var i = 0; i < 4; i++)
{
    xx[i] = lengthdir_x(siz, 45 + (90 * i));
    yy[i] = lengthdir_y(siz, 45 + (90 * i));
}
