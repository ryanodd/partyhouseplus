scrInputClear();
depth = -10;
active = true;
num = 0;
shipTilt = 20;
cFlash = 0;
pFlash = 0;
xx = x;
yy = y;
dir = 0;
mSpeed = 1.5;
damaged = 0;
tDamaged = 0;
tFire = 0;
fireRate = 5;
fireCharge = 0;
burstCount = 0;
photoChargeMax = 400;
photoCharge = photoChargeMax;
photoAimFlicker = 0;
photoX = x + 128;
photoY = y + 2;
sNormal[0] = s46_Player1;
sDamaged[0] = s46_Player1b;
sNormal[1] = s46_Player2;
sDamaged[1] = s46_Player2b;

if (room == rm46_PhotoShoot06)
    damaged = 9;

image_speed = 0;
image_index = 2;
