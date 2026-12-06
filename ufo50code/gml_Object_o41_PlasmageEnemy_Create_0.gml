event_inherited();
PLATFORM_GRACE_PIXELS = 1;
ADDITIONAL_HEIGHT = 27;
gravityOn = false;
MOVE_SPEED = 0.6;
MOVE_ACCELERATION = 0.3;
AIR_RESISTANCE = 0.2;
TURN_AT_ROOM_EDGE = true;
TURN_AT_EDGE = false;
TURN_AT_WALL = true;
TURN_AT_OBJECT_JT = true;
TURN_AT_PATROLLER = true;
EDGE_PIXEL_TOLERANCE = 3;
DROP_PIXEL_TOLERANCE = 17;
AIR_PATROL = true;
shiftX = 0;
shiftY = -2;
iconLeft = 17;
iconTop = 17;
carrySprite = s41_PlasmageEnemyCarried;
carryHeight = 12;
addHeight = ADDITIONAL_HEIGHT;
hp = 15;
damage = 3;
faceDirection = scrChoose(RIGHT, LEFT);
commandLevel = 3;
isMicro = true;

if (room != rm41_Small)
    stayDead = true;

throwDamage = 2;
flying = true;
canReplace = false;

if (room != rm41_Small)
    spawnObj = o41_StarSmall;

spawnShiftX = -8;
spawnShiftY = 0;
moveTimer = 0;
animationTimer = 0;
fire = -4;
fireAngle = 0;
fireRad = 32;
