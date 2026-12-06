boxDiff += 16;

if (width == 0 && boxDiff < 176)
{
    alarm[11] = 2;
}
else if (boxDiff < ((width / 2) - 16))
{
    alarm[11] = 2;
}
else
{
    currStr = 1;
    
    if (yesNoPosX == -1)
        yesNoPosX = (x + width) - 8;
    
    if (yesNoPosY == -1)
        yesNoPosY = y + height + 16;
}
