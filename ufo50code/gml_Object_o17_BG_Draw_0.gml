for (var i = 0; i < 6; i++)
{
    var xBG = 64 * i;
    
    for (var j = 0; j < 5; j++)
    {
        if (sBG[i][j] == -1)
            continue;
        
        var yBG = (64 * j) + floor(yScroll);
        draw_sprite(sBG[i][j], iBG[i][j], xBG, yBG);
    }
}
