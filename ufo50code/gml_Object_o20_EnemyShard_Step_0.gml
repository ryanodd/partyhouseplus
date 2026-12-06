timer++;

if (xPos == 0 && xDirection == -1)
    range = 0;

if (xPos == 5 && xDirection == 1)
    range = 0;

if (yPos == 0 && yDirection == -1)
    range = 0;

if (yPos == 4 && yDirection == 1)
    range = 0;

if (scr20_GetBoardCount(PIECE_WALL, xPos + xDirection, yPos + yDirection) != onWall)
    range = 0;

hitPlayer = scr20_GetBoardID(PIECE_PLAYER, xPos, yPos);

if (verify(hitPlayer))
{
    range = 0;
    hitPlayer.isFlickering = true;
}

if (range > 0)
{
    x += (2 * xDirection);
    y += (2 * yDirection);
    moveCounter += 2;
}

if (moveCounter == 32)
{
    moveCounter = 0;
    range--;
    xPos += xDirection;
    yPos += yDirection;
}

if (range == 0)
{
    deathTimer++;
    
    if (verify(hitPlayer) && lethal)
        hitPlayer.hp = 0;
    
    if (deathTimer >= 65)
        instance_destroy();
}
