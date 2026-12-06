if (!verify(o42_Game))
    exit;

if (disableAll)
    exit;

var owner = o42_Game.fighter[fightID];

if (!verify(owner))
    inHand = false;

if (inHand)
{
    deltaX = 0;
    deltaY = 0;
    gravityOn = false;
    ignoreFloor = true;
    ignoreWalls = true;
    x = owner.x + (8 * owner.faceDirection);
    y = owner.y;
    aX = round(x);
    aY = round(y);
}
else if (deflected)
{
    gravityOn = true;
    ignoreFloor = true;
    ignoreWalls = true;
}
else
{
    gravityOn = true;
    ignoreFloor = false;
    ignoreWalls = false;
}

event_inherited();

if (justDeflected)
{
    justDeflected = false;
    deltaX *= -0.5;
    deltaY = -2;
    harm = HARMLESS;
    timer = -999999;
    inHand = false;
    
    with (owner)
        holdingBomb = false;
    
    exit;
}

if (!deflected && bounceX != 0)
    harm = HARM_ALL;

if (timer >= 88)
{
    instance_destroy();
    exit;
}

if (y >= 216)
{
    instance_destroy();
    exit;
}
