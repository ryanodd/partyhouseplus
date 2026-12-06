timer = 0;

with (o29_Game)
{
    pointCounter++;
    other.value = pointCounter;
    
    if (pointCounter == 3)
    {
        scrSfx(soundExtendSmall, 70);
        pointCounter = 0;
        myLives++;
    }
}
