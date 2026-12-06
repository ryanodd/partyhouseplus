if (state == 0)
{
    if (t++ >= 30)
    {
        t = 0;
        canCollect = true;
        state++;
    }
    
    exit;
}

if (tAnim++ >= 20)
{
    tAnim = 0;
    
    if (aImg == 0)
        aImg = 1;
    else
        aImg = 0;
    
    image_index = aImg + aCol;
}

if (t++ >= 300)
    instance_destroy();

if (yBoost < 0.2)
    yBoost *= 0.96;
else
    yBoost = 0;

y += yBoost;
