if (t++ >= 3)
{
    t = 0;
    img++;
    
    if (img >= 4)
        img -= 4;
}

if (tVis != -1)
{
    if (tVis-- <= 0)
    {
        tVis = -1;
        visible = false;
    }
}
