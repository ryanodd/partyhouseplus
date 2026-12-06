if (instance_exists(oPlayer))
{
    targetX = round(oPlayer.x);
    targetY = round(oPlayer.y);
}
else
{
    with (instance_nearest(x, y, o32__enemyPar))
    {
        other.targetX = x;
        other.targetY = y;
    }
}

chaseTime++;

if (chaseTime < 60)
{
    if (zHeight == -groundLevel)
    {
        if (scr32_OnScreen(32, x, y, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0))))
        {
            with (o32_Mas)
                scrSfx(soundOnionMonsterJump, 30, false, false);
        }
        
        faceDir = point_direction(x, y, targetX, targetY);
        legFrame = (legFrame + 1) % 4;
        zVel = -3 - (!scrOnScreenEx(32) * 1.5);
        
        if (x < targetX)
            xVel = clamp((targetX - x) * 0.04, 1 + (abs(targetY - y) < 32), 5);
        else if (x > targetX)
            xVel = clamp((targetX - x) * 0.04, -5, -1 - (abs(targetY - y) < 32));
        
        if (y < targetY)
            yVel = clamp((targetY - y) * 0.04, 1 + (abs(targetX - x) < 32), 5);
        else if (y > targetY)
            yVel = clamp((targetY - y) * 0.04, -5, -1 - (abs(targetX / -x) < 32));
        
        if (groundLevel == 0)
            instance_create(x + scrIRandomRange(-2, 2), y + scrIRandomRange(-2, 2), o32_FxDust);
    }
    else
    {
        faceDir -= clamp(angle_difference(faceDir, point_direction(x, y, targetX, targetY)), -10, 10);
        legFrame = (legFrame + 0.1) % 4;
    }
}
else if (!scrOnScreenEx(32))
{
    chaseTime = 0;
}
else if (chaseTime > 120)
{
    if (chaseTime > 240)
    {
        if (collision_line(x, y, targetX, targetY, oBlockPar, true, false) != -4)
            chaseTime = 0;
        else
            chaseTime = 90;
    }
    else
    {
        faceDir -= clamp(angle_difference(faceDir, point_direction(x, y, targetX, targetY)), -20, 20);
        legFrame = (legFrame + 0.5) % 4;
        
        if (x < targetX)
            xVel = clamp(xVel + 0.1, -2, 2);
        else if (x > targetX)
            xVel = clamp(xVel - 0.1, -2, 2);
        
        if (y < targetY)
            yVel = clamp(yVel + 0.1, -2, 2);
        else if (y > targetY)
            yVel = clamp(yVel - 0.1, -2, 2);
        
        if ((chaseTime % 4) == 0 && groundLevel == 0)
            instance_create(x + scrIRandomRange(-2, 2), y + scrIRandomRange(-2, 2), o32_FxDust);
    }
}
else if (zHeight == 0)
{
    if ((abs(xVel) > 0 || abs(yVel) > 0) && groundLevel == 0)
        instance_create(x + scrIRandomRange(-2, 2), y + scrIRandomRange(-2, 2), o32_FxDust);
    
    xVel = approach(xVel, 0, 0.1);
    yVel = approach(yVel, 0, 0.1);
    faceDir += (max(abs(xVel), abs(yVel)) * 25 * sign(xVel));
}

faceDir = scrWrap(faceDir, 360);

if (place_meeting(x, y, o32_dWaterWay) && place_meeting(x + 16, y, o32_dWaterWay) && place_meeting(x - 16, y, o32_dWaterWay) && (place_meeting(x, y + 16, o32_dWaterWay) || groundLevel == -32))
{
    groundLevel = -32;
    
    if (zHeight == -groundLevel)
    {
        zVel = 0;
        xVel *= 0.8;
        yVel *= 0.8;
        visible = false;
        
        if ((chaseTime % 4) == 0)
        {
            with (scrFX(s32_SlimeSplash, 0.2, x + scrIRandomRange(-2, 2), y + 32 + scrIRandomRange(-2, 2)))
            {
                image_xscale = sign(((other.chaseTime div 4) % 2) - 0.5);
                hspeed = image_xscale * 0.5;
                vspeed = -0.5;
            }
        }
    }
}
else
{
    visible = true;
    
    if (groundLevel != 0)
    {
        xVel = 0;
        yVel = 0;
    }
    
    groundLevel = approach(groundLevel, 0, 1);
}

var _zprev = zHeight;
zVel = approach(zVel, 3, 0.2);
zHeight = clamp(zHeight + zVel, -64, -groundLevel);

if (zHeight == groundLevel)
    zVel = 0;

x += xVel;

if (place_meeting(x, y, oBlockPar) && !place_meeting(xprevious, y, oBlockPar) && scrOnScreenEx(32))
{
    if (zHeight == groundLevel || (instance_place(x, y, oBlockPar).image_xscale > 1 && instance_place(x, y, oBlockPar).image_yscale > 1))
    {
        x = xprevious;
        
        if (abs(_zprev - zHeight) < 16)
            xVel *= -0.5;
        else
            xVel = 0;
    }
}

y += yVel;

if (place_meeting(x, y, oBlockPar) && !place_meeting(x, yprevious, oBlockPar) && scrOnScreenEx(32))
{
    if (zHeight == groundLevel || (instance_place(x, y, oBlockPar).image_xscale > 1 && instance_place(x, y, oBlockPar).image_yscale > 1))
    {
        y = yprevious;
        
        if (abs(_zprev - zHeight) < 16)
            yVel *= -0.5;
        else
            yVel = 0;
    }
}

if (abs(_zprev - zHeight) >= 16)
{
    zHeight = approach(_zprev, zHeight, 1);
    zVel = 0;
}

depth = -10 + ((zHeight < 0) * -32);
