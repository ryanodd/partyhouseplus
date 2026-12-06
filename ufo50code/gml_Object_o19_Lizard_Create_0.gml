scrInputClear();
swimActive = true;
inputActive = false;
inputDly = 20;
image_speed = 0;
xx = x;
yy = y;
yspeed = 0;
xspeed = 0;
cspeed = 0;
speedmax = 0.8;

for (var i = 0; i < 6; i++)
{
    if (global.g19_invEquip[i] == 82)
    {
        speedmax = 1;
        break;
    }
}

acc = 0.02;
ret = 0.01;
facedir = 3;
xface = 1;
yface = 1;
tBubble = 0;
iFrames = 0;
dFlash = 0;
currDepth = 0;

for (var i = 0; i <= 40; i++)
{
    xPearl[i] = x;
    yPearl[i] = y;
}

mySprite = 0;
mySpriteSub = 0;
yOffset = 0;
misty = false;

if (global.g19_misty > 0)
{
    misty = true;
    mySprite = 1;
}

sLizard[0][0] = s19_LizardA1;
sLizard[0][1] = s19_LizardA2;
sLizard[0][2] = s19_LizardA3;
sLizard[0][3] = s19_LizardA4;
sLizard[0][4] = s19_LizardA5;
sLizard[1][0] = s19_LizardB1;
sLizard[1][1] = s19_LizardB2;
sLizard[1][2] = s19_LizardB3;
sLizard[1][3] = s19_LizardB4;
sLizard[1][4] = s19_LizardB5;
godMode = false;
