scrInputClear();
scr09_GetConstants();
EVENT_SUPERJOY = 2;
EVENT_DIAGONAL_MOVEMENT = 3;
EVENT_WALL_COLLISIONS = 4;
EVENT_DROP_EVERYTHING = 6;
EVENT_BOUNDARY_CLAMP = 7;
image_speed = 0.1;
faceLeft = false;
player = 0;
ghost = -4;
state = 0;
origX = x;
hspd = 0;
vspd = 0;
hsf = 0;
vsf = 0;
img = 0;
animState = UnknownEnum.Value_0;
animStart = 0;
animEnd = 0;
animSpeed = 10;
animSpeedSecondary = 0;
animFrame = 0;
firePressedTimerMax = 8;
fire1pressedTimer = 0;
fire2pressedTimer = 0;
superJoyEnabled = false;
hpMax = 100;
hp = hpMax;
hpRegen = 20;
chargePunchThresh = 80;
chargePunchKickInThresh = 20;
cash = 0;
myPower = o09__Game.p1_power;
myRecov = o09__Game.p1_recov;
myTough = o09__Game.p1_tough;
myThrow = o09__Game.p1_throw;
walkSpeed = 1;
dashSpeed = 2;
rollSpeed = 2;
rollTime = 30;
pickupTime = 20 - (myRecov * 3);
landTime = 10 - (myRecov * 2);
throwWindupTime[0] = 30;
throwWindupTime[1] = 15;
throwWindupTime[2] = 5;
grabbed = false;
grabber = -1;
grabbing = false;
grabbee = -4;
grabCount = 0;
carrying = false;
itemType = -1;
itemHP = 0;
hasWeapon = false;
dashing = false;
dashCount = 0;
dashDir = 0;
hopCount = 0;
hopDir = 0;
z = 0;
zVel = 0;
grav = 0.25;
floorCount = 0;
deathDrop = false;
flaming = false;
combo = 0;
comboCount = 0;
comboCountMax = 30;
hitConfirm = false;
blinkTime = 6;
blinkToggle = false;
floorCountHurt = 60;
floorCountDead = 200;
floorCount = 0;
fallCount = 0;
stunCount = 0;
chargeBlink = false;
throwCharge = -1;
throwChargeMax = 70;
pileCharge = -1;
pileChargeMax = 70;
jumpAgainCountMax = 30;
jumpAgainCount = 0;
chargeCount = -1;
chargeCountMax = 90;
spinCount = 0;
spinCountMax = 30;
acid = 0;

zeroSpeed = function()
{
    hspd = 0;
    vspd = 0;
};

isMoving = function()
{
    return hspd != 0 || vspd != 0;
};

endCharge = function()
{
    chargeCount = -1;
    throwCharge = -1;
    pileCharge = -1;
    chargeBlink = false;
    alarm[2] = -1;
};

animFree = function()
{
    if (animState != UnknownEnum.Value_12 && animState != UnknownEnum.Value_15 && animState != UnknownEnum.Value_13 && animState != UnknownEnum.Value_14 && animState != UnknownEnum.Value_16 && animState != UnknownEnum.Value_9 && animState != UnknownEnum.Value_4 && animState != UnknownEnum.Value_5 && animState != UnknownEnum.Value_6 && animState != UnknownEnum.Value_10 && animState != UnknownEnum.Value_22 && animState != UnknownEnum.Value_21 && animState != UnknownEnum.Value_25)
        return true;
    else
        return false;
};

enum UnknownEnum
{
    Value_0,
    Value_4 = 4,
    Value_5,
    Value_6,
    Value_9 = 9,
    Value_10,
    Value_12 = 12,
    Value_13,
    Value_14,
    Value_15,
    Value_16,
    Value_21 = 21,
    Value_22,
    Value_25 = 25
}
