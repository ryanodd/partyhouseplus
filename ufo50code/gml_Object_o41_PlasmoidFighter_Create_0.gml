event_inherited();
PLATFORM_GRACE_PIXELS = 1;
ADDITIONAL_HEIGHT = 26;
MOVE_SPEED = 0.6;
MOVE_ACCELERATION = 0.3;
TURN_AT_ROOM_EDGE = true;
TURN_AT_EDGE = true;
TURN_AT_WALL = true;
TURN_AT_OBJECT_JT = true;
TURN_AT_PATROLLER = true;
EDGE_PIXEL_TOLERANCE = 3;
DROP_PIXEL_TOLERANCE = 17;
shiftX = 0;
shiftY = -3;
iconLeft = 15;
iconTop = 18;
carryHeight = 12;
addHeight = ADDITIONAL_HEIGHT;
hp = 4;

if (room == rm41_Small)
    hp = 8;

damage = 4;
faceDirection = scrChoose(RIGHT, LEFT);
commandLevel = 3;
isMicro = true;

if (room != rm41_Small)
    stayDead = true;

canReplace = false;

if (room != rm41_Small && room != rm41_MicroHeist)
    spawnObj = o41_StarSmall;

spawnShiftX = -8;
spawnShiftY = 0;
moveTimer = 0;
spear = instance_create(x, y, o41_PlasmoidFighterDamageZone);

with (spear)
{
    owner = other.id;
    damage = other.damage;
}
