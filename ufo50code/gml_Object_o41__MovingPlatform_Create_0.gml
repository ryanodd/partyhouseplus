event_inherited();
depth = 100;
scr41_InitConstants();
CARRIES_PASSENGERS = true;
PLATFORM_GRACE_PIXELS = 1;
gravityOn = false;
ignoreFloor = true;
MOVE_SPEED = 0.6;
MOVE_ACCELERATION = 0.3;
TURN_AT_EDGE = false;
TURN_AT_WALL = true;
TURN_AT_OBJECT_JT = false;
TURN_AT_OBJECT_NS = false;
EDGE_PIXEL_TOLERANCE = 3;
DROP_PIXEL_TOLERANCE = 17;
AIR_PATROL = true;
mode = PATROL;
scr41_ObjectClear(id);
seed = scr41_ObjectSeed();
type = object_index;
category = CAT_MOVING_PLATFORM;
var arrow = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + 24, o41_LeftArrowStart, 0, 1);

if (verify(arrow))
    faceDirection = LEFT;
else
    faceDirection = RIGHT;

with (arrow)
    instance_destroy();

oldImageSpeed = 0.3;
depth = 100;
scrRandomize(0);
