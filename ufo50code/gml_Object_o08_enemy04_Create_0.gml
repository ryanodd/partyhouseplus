event_inherited();
shrapnel = 1;
z = 0;
speed = 8;
image_index = 0;

if (y < 0)
    direction = 270;
else if (y > room_height)
    direction = 90;
else if (x > room_width)
    direction = 180;

scr08_perspective();
