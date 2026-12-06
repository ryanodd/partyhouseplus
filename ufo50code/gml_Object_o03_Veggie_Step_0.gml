if (!init)
{
    if (veggieNum == 0)
        sprite_index = s03_VegOnion;
    else
        sprite_index = scrChoose(s03_VegCarrot, s03_VegPaprika, s03_VegBroccoli);
    
    init = true;
}

if (spawnInvis > 0)
{
    spawnInvis--;
}
else if (!dangerous)
{
    dangerous = true;
    life = 1;
    stop = false;
}

if (stop)
    exit;

if (ascend > 0)
{
    ascend--;
    ySpeed = -1;
}

ySpeed += ugrav;
xSpeed = clamp(xSpeed, -maxFallSpeed, maxFallSpeed);
ySpeed = clamp(ySpeed, -maxHorizontalSpeed, maxHorizontalSpeed);

if (place_meeting(x + xSpeed, y, oBlockPar) && xSpeed != 0)
{
    var _xs = sign(xSpeed);
    var _safety = 0;
    
    while (!place_meeting(x + _xs, y, oBlockPar))
    {
        x += _xs;
        
        if (_safety++ >= 100)
            break;
    }
    
    xSpeed *= -1;
}

if (place_meeting(x, y + ySpeed, oBlockPar) && ySpeed != 0)
{
    var _ys = sign(ySpeed);
    var _safety = 0;
    
    while (!place_meeting(x, y + _ys, oBlockPar))
    {
        y += _ys;
        
        if (_safety++ >= 100)
            break;
    }
    
    ySpeed *= -1;
    ascend = scrRandomRange(25, 60);
}

x += xSpeed;
y += ySpeed;
