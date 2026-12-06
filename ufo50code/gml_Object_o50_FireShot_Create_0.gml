child = instance_create(-32, -32, o50_FireShotShadow);

with (child)
    parent = other.id;

image_speed = 0.2;
startHeight = scr50_GetElevation(x, y);
distCounter = 0;
