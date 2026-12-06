event_inherited();
PLATFORM_GRACE_PIXELS = 1;
ADDITIONAL_HEIGHT = 44;
MOVE_SPEED = 0.6;
MOVE_ACCELERATION = 0.3;
TURN_AT_ROOM_EDGE = true;
TURN_AT_EDGE = true;
TURN_AT_WALL = true;
TURN_AT_PATROLLER = true;
EDGE_PIXEL_TOLERANCE = 3;
DROP_PIXEL_TOLERANCE = 17;
mode = STOP;
shiftX = 0;
shiftY = 1;
iconTop = 15;
iconLeft = 18;
hp = 400;
throwDamage = 2;
harmful = true;
damage = 15;
struggle = 12;
carryHeight = scr41_ObjectGetCarryHeight(id);
addHeight = ADDITIONAL_HEIGHT;
commandLevel = 1;
faceDirection = LEFT;
canPickup = false;
stayDead = true;
vulnerable = false;

if (!global.mmUpgrades[UP_BUGSAFE])
{
    jaws = instance_create(x, y, o41_BlockerBugDamageZone);
    
    with (jaws)
    {
        owner = other.id;
        damage = other.damage;
    }
}
else
{
    jaws = -4;
}
