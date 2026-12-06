scrInputClear();
depth = 1;
hp = 4;
image_speed = 0.1;
faceLeft = false;
eng_intro = -1;
eng_dialog = 0;

if (room == rm45_CyberOwls2)
{
    eng_intro = 0;
    eng_dialog = 4;
}

blink = 0;
blinkToggle = true;
invincibility = 0;
walkSpeed = 2;
fireCountMax = 10;
fireCount = 0;
holdingNade = false;
holdingNadeCount = 0;
combo = 1;
comboCount = 0;
instance_create(x, y - 96, o45__pCrosshair);
xVel = 0;
yVel = 0;
crossXoff = 0;
crossCountMax = 20;
crossCount = crossCountMax;
crossSpeed = 3;
crossDistX = 0;
crossLockCount = 0;
crossLockCountMax = 30;
dead = false;
recoveries = 1;
