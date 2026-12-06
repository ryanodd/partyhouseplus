event_inherited();
scr41_InitConstants();
CARRIES_PASSENGERS = true;
scr41_ObjectClear(id);
seed = scr41_ObjectSeed();
type = object_index;
category = CAT_CREATURE;
shiftX = 0;
shiftY = 0;
iconLeft = 17;
iconTop = 17;
carryHeight = scr41_ObjectGetCarryHeight(id);
asymmetrical = true;
sprite = sprite_index;
image = image_index;
carrySprite = sprite;
struggle = 5;
hp = 1;
throwDamage = 1;
yFlip = 1;
var arrow = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + 24, o41_LeftArrowStart, 0, 1);

if (verify(arrow))
    faceDirection = LEFT;
else
    faceDirection = RIGHT;

with (arrow)
    instance_destroy();

disableMovement = false;
ignoreThrown = false;
harmful = true;
damage = 1;
hurtTimer = 0;
collideTimer = 0;
willExplode = false;
pickedUp = false;
command = false;
highObjectCarrier = false;
oldImageSpeed = 0.3;
commandLevel = 0;
explosionSafe = false;
canPickup = true;
isBoss = false;
roomID = room;
microSeed = scr41_GetMicroSeed(0);
subX = -4;
subY = -4;
subFlag = false;
needsBossUpdate = false;
stopCritical = false;
poisonTimer = 0;
destroyOutsideRoom = true;
canReplace = true;
oldImageSpeed = 0;
depth = 26;
scrFlickerInit(id);
scrRandomize(0);
