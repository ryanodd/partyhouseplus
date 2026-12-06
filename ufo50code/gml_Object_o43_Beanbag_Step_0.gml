event_inherited();
depth = 500;

if (deltaX != 0 || deltaY != 0)
{
    bb = instance_create(x, y, o43_BeanbagSliding);
    bb.deltaX = deltaX;
    bb.deltaY = deltaY;
    bb.justCollided = justCollided;
    instance_destroy();
}

if (x <= 16 || x >= 368 || y <= 48 || y >= 208)
    instance_destroy();
