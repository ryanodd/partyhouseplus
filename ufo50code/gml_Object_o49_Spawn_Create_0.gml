image_speed = 0;
UP = 1;
LEFT = 2;
DOWN = 3;
RIGHT = 4;
BLUE_CAR = -2;
RED_CAR = -1;
NONE = 0;
TRUCK = 1;
BRUSH = 2;
SLUG = 3;
PLANE = 4;
SPIKE = 5;
FOURSPIKE = 6;
SPIKESNAIL = 7;
GRENADE = 8;
BLOB = 9;

if (verify(o49_Game))
    TILE_DIM = o49_Game.TILE_DIM;

counter = -1;
spawnType = NONE;
defaultDirection = UP;
defaultRotation = 1;
scrFlickerInit(id);
depth = 50;
