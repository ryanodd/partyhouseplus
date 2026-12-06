n = 0;
r = 12;

for (var i = 0; i < 4; i++)
{
    for (var j = 0; j < 18; j++)
    {
        if (scrIRandomRange(0, r) == 0)
        {
            r = 12;
            xx[n] = j * 16;
            yy[n] = i * 16;
            img[n] = scrIRandomRange(0, 3);
            n++;
        }
        else
        {
            r--;
        }
    }
}

depth = 200;
