if (!verify(oGame))
    exit;

if (frameSkip)
{
    frameSkip = false;
    exit;
}

if (oGame.fadeOut)
    exit;

if (!visible)
    exit;

if (stunCount > 0)
{
    stunCount -= 1;
    exit;
}

if (instance_exists(oTextBox))
    exit;

xVel = 0;
yVel = 0;
scrGetInput(0);
accelerate = false;

if (holdUp && holdRight)
{
    faceLeft = false;
    direction = 45;
}
else if (holdUp && holdLeft)
{
    faceLeft = true;
    direction = 135;
}
else if (holdDown && holdLeft)
{
    faceLeft = true;
    direction = 225;
}
else if (holdDown && holdRight)
{
    faceLeft = false;
    direction = 315;
}
else if (holdUp)
{
    faceLeft = false;
    direction = 90;
}
else if (holdLeft)
{
    faceLeft = true;
    direction = 180;
}
else if (holdDown)
{
    faceLeft = false;
    direction = 270;
}
else if (holdRight)
{
    faceLeft = false;
    direction = 0;
}

if (holdUp)
{
    currSpeed = approach(currSpeed, walkSpeed, acc);
    yVel -= currSpeed;
    accelerate = true;
}

if (holdDown)
{
    currSpeed = approach(currSpeed, walkSpeed, acc);
    yVel += currSpeed;
    accelerate = true;
}

if (holdLeft)
{
    faceLeft = true;
    currSpeed = approach(currSpeed, walkSpeed, acc);
    xVel -= currSpeed;
    accelerate = true;
}
else if (holdRight)
{
    faceLeft = false;
    currSpeed = approach(currSpeed, walkSpeed, acc);
    xVel += currSpeed;
    accelerate = true;
}

if (holdUp)
    direction = 90;
else if (holdDown)
    direction = 270;
else if (holdLeft)
    direction = 180;
else if (holdRight)
    direction = 0;

if (!accelerate)
    currSpeed = 0;

if ((sqr(xVel) + sqr(yVel)) > sqr(currSpeed))
{
    xVel *= sqrt(0.5);
    yVel *= sqrt(0.5);
}

if (instance_place(x + xVel, y, obj_floor))
    xVel = 0;

if (instance_place(x, y + yVel, obj_floor))
    yVel = 0;

if (global.cheatID == 0)
{
    if (instance_place(x + xVel, y, o25_MapBlocker))
        xVel = 0;
    
    if (instance_place(x, y + yVel, o25_MapBlocker))
        yVel = 0;
}

x += xVel;
y += yVel;

if (fire2pressed)
{
    if (o25__Game.dispMapNameCount > 0)
    {
        muteBGM();
        o25__Game.musicTrig = false;
        scrSfx(sfx_transition00, 50);
        o25__Game.state = -3;
        oGame.fadeOut = true;
        substate = 0;
    }
}
