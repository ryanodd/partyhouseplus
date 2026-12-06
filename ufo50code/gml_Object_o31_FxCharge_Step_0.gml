for (var i = 0; i < 4; i++)
{
    siz[i] -= 2;
    
    if (siz[i] <= 0)
    {
        dir[i] = scrIRandomRange(0, 11) * 30;
        siz[i] += 24;
    }
}
