event_inherited();
PLATFORM_GRACE_PIXELS = 1;
ADDITIONAL_HEIGHT = 28;
MOVE_SPEED = 10;
MOVE_ACCELERATION = 0.3;
FRICTION = 0.2;
TURN_AT_ROOM_EDGE = false;
TURN_AT_EDGE = false;
TURN_AT_WALL = true;
TURN_AT_PATROLLER = false;
TURN_AT_OBJECT_NS = false;
TURN_AT_OBJECT_JT = false;
EDGE_PIXEL_TOLERANCE = 3;
DROP_PIXEL_TOLERANCE = 17;
mode = STOP;
depth = 25;
faceDirection = RIGHT;
addHeight = ADDITIONAL_HEIGHT;
commandLevel = 4;
hp = 5;
damage = 2;
canPickup = false;
spawnObj = o41_TardigradeDeathFX;
willExplode = true;
stayDead = true;
vulnerable = false;
nuclearImmune = true;
immune = true;
rider = -4;
timer = scrIRandomRange(1, 100);
subFlag = 0;
stunTimer = 0;
canReplace = false;
destroyOutsideRoom = false;
mask = sprite_duplicate(s41_TardigradeMask);
mask_index = mask;
spring = instance_create(x, y, o41_TardigradeSpring);

with (spring)
    gravityOn = false;

weakpoint = instance_create(x, y, o41_TardigradeWeakPoint);

with (weakpoint)
    hp = other.hp;
