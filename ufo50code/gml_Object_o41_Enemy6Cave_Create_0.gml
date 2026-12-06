event_inherited();
PLATFORM_GRACE_PIXELS = 1;
ADDITIONAL_HEIGHT = 14;
MOVE_SPEED = 0.6;
MOVE_ACCELERATION = 0.3;
TURN_AT_ROOM_EDGE = true;
TURN_AT_EDGE = true;
TURN_AT_WALL = true;
TURN_AT_PATROLLER = true;
EDGE_PIXEL_TOLERANCE = 3;
DROP_PIXEL_TOLERANCE = 17;
shiftX = 0;
shiftY = -2;
carryHeight = scr41_ObjectGetCarryHeight(id);
addHeight = ADDITIONAL_HEIGHT;
hp = 4;
commandLevel = 2;
damage = 3;
isMicro = true;
asymmetrical = false;
gravDir = 1;
willFlip = true;
hopTimer = scrIRandom(75);
point = instance_create(-32, -32, o41_Enemy6DamageZone);

with (point)
{
    owner = other.id;
    damage = 4;
}
