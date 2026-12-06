image_speed = 0.1;
scr09_GetConstants();
goodBoy = false;
superJoyEnabled = false;
hp = 10;
damage = 5;
walkSpeed = 1;
state = 0;
faceLeft = false;
moveCount = 0;
grabbed = false;
grabber = -1;
z = 0;
zVel = 0;
grav = 0.25;
blinkTime = 10;
blinkToggle = false;
floorCountHurt = 60;
floorCountDead = 100;
floorCount = 0;
oobCount = 0;
stunCount = 0;
deathDrop = false;
dropVel = grav;
combo = 0;
comboCount = 0;
comboCountMax = 30;
hitConfirm = false;
chargeCount = 0;
chargeCountMax = 200;
target = -4;
targetNearest = -4;
dist = 99999;
img = 0;
animState = UnknownEnum.Value_0;
animStart = 0;
animEnd = 0;
animSpeed = 10;
animFrame = 0;

enum UnknownEnum
{
    Value_0
}
