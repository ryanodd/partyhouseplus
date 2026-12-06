if (offTimer)
{
    offTimer--;
    
    for (var i = 0; i <= 3; i++)
    {
        zap[i].x = -32;
        zap[i].y = -32;
    }
}
else if (state == 0)
{
    zap[0].x = x - 32;
    zap[1].x = x - 16;
    zap[2].x = x + 16;
    zap[3].x = x + 32;
    
    for (var i = 0; i < 4; i++)
        zap[i].y = y;
}
else if (state == 1)
{
    zap[0].y = y - 32;
    zap[1].y = y - 16;
    zap[2].y = y + 16;
    zap[3].y = y + 32;
    
    for (var i = 0; i < 4; i++)
        zap[i].x = x;
}
