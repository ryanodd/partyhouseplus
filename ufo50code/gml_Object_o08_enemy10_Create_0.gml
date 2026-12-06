event_inherited();
invincible = true;
z = 0;
tSmile = -1;
speed = 8;
image_index = 0;
xStop = x;

if (x > (room_width / 2))
    direction = 180;

if (direction == 0)
    x = -224;
else
    x = room_width + 224;

scr08_perspective();
warnX = xP + (xStop - x);
