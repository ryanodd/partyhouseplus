visible = false;
image_speed = 0.5;
depth = 50;
state = 0;
t = 0;
dest = 0;
wet = false;

if (global.g11_level == 6 || global.g11_level == 54 || global.g11_level == 56)
{
    x += 16;
    y += 16;
    wet = true;
}
