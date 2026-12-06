if (!verify(o42_Game))
    exit;

if (disableAll)
    exit;

if (!inHand)
{
    if ((timer % 5) == 0)
        imageAngle += 90;
}

if (!inHand)
{
    if (deltaX > 0)
        faceDirection = RIGHT;
    else
        faceDirection = LEFT;
}
else
{
    var owner = o42_Game.fighter[fightID];
    
    if (verify(owner))
        faceDirection = owner.faceDirection;
}

image_index = 0;

if (timer > 48 && (timer % 8) < 4)
    image_index = 1;
