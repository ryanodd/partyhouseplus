if (!init)
{
    for (var i = 0; i < 3; i++)
    {
        vx[i] = round(scrIRandomRange(-128, siz - 128) / 16) * 16;
        vy[i] = round(scrIRandomRange(-128, siz - 128) / 16) * 16;
    }
    
    init = true;
}
