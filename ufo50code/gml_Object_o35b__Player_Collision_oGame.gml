if (!oGame.fadeOut && state < 100)
{
    oGame.fadeOut = true;
    warpToX = other.warpToX;
    warpToY = other.warpToY;
    areaX = other.areaX;
    areaY = other.areaY;
    areaWidth = other.areaWidth;
    areaHeight = other.areaHeight;
    state = 100;
}
