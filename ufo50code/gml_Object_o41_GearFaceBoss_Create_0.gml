event_inherited();
PLATFORM_GRACE_PIXELS = 1;
ADDITIONAL_HEIGHT = 36;
mode = STOP;
vulnerable = false;
immune = true;
nuclearImmune = true;
carryHeight = scr41_ObjectGetCarryHeight(id);
addHeight = ADDITIONAL_HEIGHT;
commandLevel = 4;
damage = 4;
canPickup = false;
isBoss = true;
spawnObj = o41_GearFaceDeathFX;
willExplode = true;
headX = 2;
headY = -15;
head = instance_create(x + headX, y + headY, o41_GearFaceHead);

with (head)
    damage = other.damage;

animTimer = 0;
headAttached = true;
