if (room != rmLibrary)
{
    instance_destroy();
    exit;
}

if (instance_number(oPet_Buddy) > 1)
{
    instance_destroy();
    exit;
}

STATE_THINK = 0;
STATE_WALK = 1;
STATE_GET_FOOD = 2;
STATE_EAT = 3;
STATE_POOP = 4;
STATE_SLEEP = 5;
STATE_WATER_BUSHES = 6;
STATE_GENERIC_ACTION = 7;
STATE_TELESCOPE = 8;
STATE_TRAPDOOR = 9;
STATE_GOLF = 10;
STATE_PREP_FOOD = 11;
STATE_BOOKSHELF = 12;
STATE_READ = 13;
EVENT_DEBUG = 15;
scrInitStateMachine();
state = STATE_THINK;
scrPetDefineNodes();
nodeHere = -1;
nodeNext = -1;
nodeDest = -1;
NEED_NONE = 0;
NEED_FOOD = 1;
NEED_PREP_FOOD = 2;
NEED_POOP = 3;
NEED_EAT = 4;
NEED_SLEEP = 5;
NEED_READ_SPOT = 6;
NEED_RETURN_BOOK = 7;
NEED_STRETCH = 8;
NEED_EXPRESS_JOY = 9;
need = 0;
fatigueThresh = 800;
hungerThresh = 800;
poopThresh = 700;
fatigue = scrIRandomRange(0, fatigueThresh);
hunger = scrIRandomRange(0, hungerThresh);
poop = scrChoose(0, 0, 10, poopThresh / 2);
STAT_INCREASE = 10;
DIR_UP = 0;
DIR_DOWN = 1;
DIR_LEFT = 2;
DIR_RIGHT = 3;
dir = DIR_DOWN;
z = 0;
zVel = 0;
zVelMax = 8;
zGrav = 0.2;
tempY = 0;
carrySprite = -1;
shadowY = -1;
scrPetGetData();
scrPetCreateItems();
interacted = false;
actionItem = -1;
actionPrev = -1;
WALK_SPEED = 0.2;
CHILL_CHANCE = 8;
CHILL_TIME_MIN = 120;
CHILL_TIME_MAX = 360;
chillTime = 0;
chilled = false;
fishTime = 240;
fishTimeMin = 240;
fishTimeMax = 600;
ACTION_CHANCE = 1;

if (numGarden >= 15)
    ACTION_CHANCE = 2;

if (numGarden >= 25)
    ACTION_CHANCE = 3;

IDLE_TIME = 0;
COOLDOWN_TIME = 40;
SHOW_NEED_TIME = 240;
GENERIC_TIME_MIN = 480;
GENERIC_TIME_MAX = 1800;
SLEEP_TIME_MIN = 3600;
SLEEP_TIME_MAX = 18000;
READ_TIME_MIN = 1800;
READ_TIME_MAX = 7200;

if (global.all50 > 0)
{
    instance_create_depth(camera_get_view_x(view_get_camera(0)) - 48, camera_get_view_y(view_get_camera(0)) + 64, 0, oPet_Ufo);
    nodeHere = NODE_OUT_FRONT_DOOR;
    scrSwitchState(STATE_GENERIC_ACTION);
}
else
{
    nodeHere = scrIRandomRange(0, NUM_NODES - 1);
}

var _nodeID = nodeID[nodeHere];

if (instance_exists(_nodeID))
{
    x = _nodeID.x;
    y = _nodeID.y;
}

frontDoorOpen = false;
flagTimer = 0;
bgZ = 0;
bgZVel = 0;
petDebugOn = false;
currentSound = -1;
sfxTrig = false;
soundEmote[NEED_POOP] = sfx__petNeedPoop00;
soundEmote[NEED_FOOD] = sfx__petNeedFood00;
soundEmote[NEED_SLEEP] = sfx__petNeedSleep00;
soundEmote[NEED_STRETCH] = sfx__petNeedStretch00;
soundEmote[NEED_EXPRESS_JOY] = sfx__petNeedExpressJoy00;
soundSuccess = sfx__petResult00a;
soundFailure = sfx__petResult00b;
soundPooping = sfx__petPooping00;
soundPooped = sfx__petPooped00;
soundEat = sfx__petEat00;
soundDrink = sfx__petDrink00;
soundFallAsleep = sfx__petFallAsleep00;
soundDoorOpen = sfx__petDoor00a;
soundDoorClose = sfx__petDoor00b;
soundFishingStart = sfx__petFishingStart00;
soundFishingTug = sfx__petFishingTug00;
soundJump = sfx__petJump00;
soundFall = sfx__petItemFall00;
soundItemPickUp = sfx__petItemPickUp00;
soundBookOpen = sfx__petBook00;
soundBedBounce = sfx__petBounce00;

for (var i = 50; i >= 0; i--)
    soundInteract[i] = -1;

soundInteract[ITEM_TUB] = sfx__petSplash00;
soundInteract[ITEM_HOT_TUB] = sfx__petSplash00;
soundInteract[ITEM_TELESCOPE] = sfx__petInspect00;
soundInteract[ITEM_STOVE] = sfx__petCook00;
soundInteract[ITEM_TV] = sfx__petTv00;
soundInteract[ITEM_LX] = sfx__petLx00;
soundInteract[ITEM_GUITAR] = sfx__petGuitar00;
soundInteract[ITEM_DESK] = sfx__petDesk00;
soundInteract[ITEM_GOLF_BALL] = sfx__petGolf00;
soundInteract[ITEM_MIRROR] = sfx__petInspect00;
soundInteract[ITEM_WATER_CAN] = sfx__petWater00;
soundInteract[ITEM_BLENDER] = sfx__petBlend00;
soundInteract[ITEM_PHONE] = sfx__petPhone00;
soundInteract[ITEM_BOOKS] = sfx__petInspect00;
soundInteract[ITEM_TRAPDOOR] = sfx__petDoor00a;
soundInteract[ITEM_BIKE] = sfx__petBike00;
soundInteract[ITEM_FRIDGE] = sfx__petFridge00;
soundInteract[ITEM_HAT_RACK] = sfx__petInspect00;
soundInteract[ITEM_CANVAS] = sfx__petInspect00;
