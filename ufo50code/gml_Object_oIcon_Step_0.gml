if (state == 0)
{
    if (selected)
    {
        yVel = sin(moveCount + 1.5707963267948966) * 0.2;
        moveCount += 0.2;
        x = xOrig + (xVel * 4);
        y = yOrig + (yVel * 4);
    }
    else
    {
        x = lerp(x, xOrig, 0.2);
        
        if (abs(x - xOrig) < 1)
            x = xOrig;
        
        y = approach(y, yOrig, 2);
        yVel = 0;
        moveCount = 0;
    }
}

if (state == 1)
{
    if (flash++ >= 4)
        flash = 0;
}

if (state == 2)
{
    var _dustOffStart = unveilTime[0] + unveilTime[1];
    var _imageChange = _dustOffStart + floor(unveilTime[2] * 0.5);
    var _dustOffEnd = _dustOffStart + unveilTime[2];
    var _textAppear = _dustOffEnd + unveilTime[3];
    var _startGame = _textAppear + unveilTime[4];
    lerptime++;
    var _cartLerp = min(lerptime / unveilTime[0], 1);
    xOrig = lerp(x, 177, _cartLerp);
    yOrig = lerp(y, 93, _cartLerp);
    x = xOrig;
    y = yOrig;
    
    if (lerptime == _dustOffStart)
    {
        with (oLibrary)
            scrSfxLibrary(soundCartDustOff);
    }
    
    if (lerptime >= _dustOffStart && lerptime < _dustOffEnd && (lerptime % 2) == 0)
    {
        var _fx = scrFX(sFX_CloudPuff, 0.5, x + scrIRandom(15), ((y + 32) - (_dustOffEnd - lerptime)) + scrIRandom(4));
        _fx.flickerMode = true;
        _fx.hspeed = scrRandom(4);
    }
    
    if (lerptime == _imageChange)
    {
        image_index -= 2;
        dustedOff = true;
    }
    
    if (lerptime == _textAppear)
    {
        with (oLibrary)
            scrSfxLibrary(soundCartSelect);
    }
    
    if (lerptime < _textAppear || lerptime >= (_textAppear + 50))
        flash = 4;
    else if (flash++ >= 4)
        flash = 0;
    
    if (lerptime >= _startGame)
        state = 3;
}
