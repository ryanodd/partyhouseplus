event_inherited();
scrFlickerInit(id);
RIGHT = 0;
LEFT = 1;
var nestLimiter = instance_place(x, y, o29_NestLimiter);

if (instance_exists(nestLimiter))
{
    firesRightOffscreen = false;
    
    with (nestLimiter)
        instance_destroy();
}
else
{
    firesRightOffscreen = true;
}

image_speed = 0;
image_index = 0;
dir = RIGHT;
imageIndexBase = 0;
depth = 35;
timer = 100;
TIME_TO_SPAWN = 180;
TRIGGER_DISTANCE = 600;
wontSpawn = false;
playerX = room_width;
playerY = room_height;
burnCounter = 0;
onFire = false;
bonusCount = 3;
