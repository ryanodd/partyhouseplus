event_inherited();
depth = 100;
scrInputClear();
image_speed = 0.2;
skipFrame = false;
state = 0;
type = 0;
hp = 1;
miscCount = 0;
faceLeft = false;

if (room == rm37_Incremental)
{
    direction = 270;
    sprite_index = s37_PlayerD;
}
else
{
    direction = 90;
    sprite_index = s37_PlayerU;
}

xVel = 0;
yVel = 0;
hsf = 0;
vsf = 0;
currSpeed = 0;
acc = 0.25;
walkSpeed = 2;
canCheck = true;
spinCountMax = 20;
spinCount = spinCountMax;
teleporterNum = 0;
moveCount = 0;
invincibility = 0;
blink = 0;
blinkToggle = false;
stagger = 0;
stunCount = 0;
