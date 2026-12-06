depth = 100;
image_speed = 0.5;
state = 0;
skipFrame = true;

for (var i = 0; i < 256; i++)
    segs[i] = -99;

segLast = 0;
multiplier = 1;
collected = 0;
eatMush = false;
z = 0;
zVel = 0;
jumpVel = 1.5;
grav = 0.1;
dir = 3;
direction = 0;
walkAnimToggle = 0;
alarm[0] = 20;
scrInputClear();
dirChoice = 0;
oldDirChoice = 0;
turned = false;
moveTimer = 0;
deltaX = 0;
deltaY = 0;
walkSpeed = 1;
waitOneFrame = false;
smoothMove = false;
chargeCount = 0;
chargeCountMax = 20;
eaterCountMax = 480;
eaterCount = 0;
saved = 0;
eaten = 0;
totalEaten = 0;
LATE_TURN_AMOUNT = 2;
debugBackedUp = false;
followList = ds_list_create();
NUM_HISTORY_STEPS = 1600;

for (var i = 0; i < NUM_HISTORY_STEPS; i++)
{
    xHistory[i] = x;
    yHistory[i] = y;
}

dropOffAnim = false;
soundGet[0] = sfx_collect05a;
soundGet[1] = sfx_collect05b;
soundGet[2] = sfx_collect05c;
soundGet[3] = sfx_collect05d;
