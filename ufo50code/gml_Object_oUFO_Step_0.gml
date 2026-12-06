noFuelFxTrig = false;
thrusterFxTrig = false;

if (human)
    scrGetInput(num);

if (bubbled)
{
    bubSine = scrWrap(bubSine + 5, 360);
    bubSpeed = dsin(bubSine) * 0.1;
    y -= bubSpeed;
    
    if (fire2pressed)
    {
        if (global.currGameID == 3)
        {
            with (o03_Mas)
                scrSfx(soundBubblePop, 70);
        }
        
        y = round(y);
        yy = y;
        var fx = scrFX(sUFOBubble, 0.5, x, y);
        fx.image_index = 1;
        fx.depth = depth - 1;
        sprite_index = sUfo;
        image_index = 1;
        bubbled = false;
    }
    else
    {
        exit;
    }
}

if (damaged > 0)
    damaged--;

if (state == 0)
{
    if (holdLeft)
    {
        image_index = 0;
        tdir = -1;
    }
    else if (holdRight)
    {
        image_index = 2;
        tdir = 1;
    }
    else
    {
        image_index = 1;
    }
    
    if (abs(xSpeedXtra) > 0.1)
        xSpeedXtra *= 0.96;
    else
        xSpeedXtra = 0;
    
    if (abs(ySpeedXtra) > 0.1)
        ySpeedXtra *= 0.96;
    else
        ySpeedXtra = 0;
    
    if (global.currGameID == 3)
        event_user(0);
    
    if (!inWater)
    {
        ySpeed += grav;
        ySpeed = min(ySpeed, ySpeedMax);
    }
    else
    {
        if ((ySpeed + 0.02) < waterSpeedMax)
            ySpeed += 0.02;
        
        if (abs(xSpeed) > waterSpeedMax)
            xSpeed *= 0.98;
        
        if (abs(ySpeed) > waterSpeedMax)
            ySpeed *= 0.98;
    }
    
    var _fuelCheck;
    
    if (fuelUse)
        _fuelCheck = fuel;
    else
        _fuelCheck = 1;
    
    if (fire2 && (_fuelCheck > 0 || !human))
    {
        thrusterFxTrig = true;
        
        if (!inWater)
        {
            ySpeed += thrust;
            ySpeed = max(ySpeed, -ySpeedMax);
        }
        else
        {
            ySpeed -= 0.01;
            ySpeed = max(ySpeed, -waterSpeedMax);
        }
        
        if (fuelUse)
        {
            if (global.currGameID == 3)
                event_user(1);
            
            if (global.currGameID == 38)
                event_user(2);
        }
    }
    
    if (fire2pressed && fuel == 0)
        noFuelFxTrig = true;
    
    if (!inWater)
    {
        if (holdRight)
            xSpeed += tilt;
        else if (holdLeft)
            xSpeed -= tilt;
        
        xSpeed = clamp(xSpeed, -xSpeedMax, xSpeedMax);
        
        if (xSpeed > 0 && !holdRight)
            xSpeed -= (tilt * 0.5);
        
        if (xSpeed < 0 && !holdLeft)
            xSpeed += (tilt * 0.5);
        
        if (abs(xSpeed) < 0.05)
            xSpeed = 0;
    }
    else
    {
        if (holdRight)
            xSpeed += 0.02;
        else if (holdLeft)
            xSpeed -= 0.02;
        
        xSpeed = clamp(xSpeed, -waterSpeedMax, waterSpeedMax);
        
        if (xSpeed > 0 && !holdRight)
            xSpeed -= 0.01;
        
        if (xSpeed < 0 && !holdLeft)
            xSpeed += 0.01;
        
        if (abs(xSpeed) < 0.02)
            xSpeed = 0;
    }
    
    var wallBrake = 0.1;
    
    if (inWater)
        wallBrake = 0.05;
    
    if (xSpeed > 0.4)
    {
        if (instance_place(x + 6, y, oBlockPar))
            xSpeed -= wallBrake;
    }
    else if (xSpeed < -0.4)
    {
        if (instance_place(x - 6, y, oBlockPar))
            xSpeed += wallBrake;
    }
    
    if (ySpeed > 0.4)
    {
        if (instance_place(x, y + 6, oBlockPar))
            ySpeed -= wallBrake;
    }
    else if (ySpeed < -0.4)
    {
        if (instance_place(x, y - 6, oBlockPar))
            ySpeed += wallBrake;
    }
    
    yy += (ySpeed + ySpeedXtra);
    xx += (xSpeed + xSpeedXtra);
    x = round(xx);
    y = round(yy);
}

if (thtime < 5)
{
    thtime++;
}
else if (thrusterFxTrig)
{
    thtime = 0;
    
    if (!inWater)
    {
        var tfx = scrFX(sUFOThruster, 1/3, x, y + 4);
        tfx.flickerMode = true;
        
        if (fuel < fuelLowThreshold)
            tfx.sprite_index = sUFOThrusterLow;
        
        var block = instance_place(x, y + 8, oBlockSq);
        
        if (instance_exists(block))
        {
            if (!(instance_place(x, y + 4, oBlockD1) || instance_place(x, y + 4, oBlockD2)))
            {
                tfx.sprite_index = sUFOThruster2;
                tfx.y = block.y - 4;
                
                if (fuel < fuelLowThreshold)
                    tfx.sprite_index = sUFOThruster2Low;
            }
        }
    }
    else
    {
        var _x = (x - 4) + scrIRandomRange(-2, 2);
        var _y = y - 4;
        var tfx = scrFX(sFX_BubbleSmall, 0.1, _x, _y);
        tfx.flickerMode = true;
        tfx.vspeed = -1;
    }
}

if (noFuelFxTrig)
{
    if (global.currGameID == 3)
    {
        with (o03_Mas)
            scrSfx(soundNoFuel, 50);
    }
    
    fuelDist = 1;
}
