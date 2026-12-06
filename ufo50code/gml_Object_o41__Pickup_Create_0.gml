event_inherited();
depth = 40;
scr41_InitConstants();
CARRIES_PASSENGERS = true;
SIDE_BOUNCINESS = 0.7;
scr41_ObjectClear(id);
seed = scr41_ObjectSeed();
type = object_index;
category = CAT_PICKUP;
pickedUp = false;
shiftX = -8;
shiftY = -2;
iconLeft = 1;
iconTop = 1;
carryHeight = scr41_ObjectGetCarryHeight(id);
sprite = sprite_index;
image = image_index;
carrySprite = sprite;
addHeight = ADDITIONAL_HEIGHT;
hp = 1;
throwDamage = 1;
hurtTimer = 0;
image_speed = 0;
var arrow = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + 24, o41_LeftArrowStart, 0, 1);

if (verify(arrow))
    faceDirection = LEFT;
else
    faceDirection = RIGHT;

with (arrow)
    instance_destroy();

disableMovement = false;
jumpDownTimer = 0;
canPickup = true;
scrFlickerInit(id);
scrRandomize(0);
