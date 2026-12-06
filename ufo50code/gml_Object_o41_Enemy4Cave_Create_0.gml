event_inherited();
PLATFORM_GRACE_PIXELS = 1;
ADDITIONAL_HEIGHT = 12;
MOVE_SPEED = 0.9;
MOVE_ACCELERATION = 0.3;
TURN_AT_ROOM_EDGE = true;
TURN_AT_EDGE = false;
TURN_AT_WALL = false;
TURN_AT_PATROLLER = true;
shiftX = 0;
shiftY = 6;
climber = true;
carryHeight = scr41_ObjectGetCarryHeight(id);
addHeight = ADDITIONAL_HEIGHT;
commandLevel = 2;
hp = 2;
damage = 2;
throwDamage = 3;
melee = true;
isMicro = true;
climbing = false;
stopClimbing = false;
faceDirection = scrChoose(RIGHT, LEFT);
timeAlive = 0;
point = instance_create(-32, -32, o41_Enemy4CaveDamageZone);

with (point)
{
    owner = other.id;
    damage = 4;
}

climbingSpeed = 0.9;
