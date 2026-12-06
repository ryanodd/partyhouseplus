if (shakeCount > 0)
{
    shakeCount -= 1;
    
    if (shakeCount == 0)
    {
        x = origX;
        y = origY;
    }
    else
    {
        x = origX + randSpace(2);
        y = origY + randSpace(2);
    }
}
