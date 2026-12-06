y += 8;

if (y >= (targetY - 8))
{
    y = targetY;
    scr20_CreateBoard(PIECE_TREASURE, xPos, yPos);
    instance_destroy();
}
