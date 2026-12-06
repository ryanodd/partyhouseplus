if (!init)
{
    if (!place_meeting(x, y + 16, oBlockPar))
    {
        mask_index = s03_NoMask;
        spawnInvis = 40;
        spawned = false;
        state = STATE_HOVER;
    }
    
    init = true;
}

if (!spawned)
{
    if (spawnInvis > 0)
    {
        spawnInvis--;
    }
    else
    {
        mask_index = sprite_index;
        spawned = true;
    }
}

if (gotHit)
{
    gotHit = false;
    time = 0;
    var _dir = scrChoose(-1, 1);
    
    if (verify(o03_Ufo))
        _dir = sign((x + 8) - o03_Ufo.x);
    
    xSpeed = _dir * 0.65;
    ySpeed = -1;
    
    if (verify(oPlayer))
    {
        var oDir = point_direction(oPlayer.x, oPlayer.y, x + 8, y + 8);
        var _x = x + 8 + lengthdir_x(8, oDir);
        var _y = y + 8 + lengthdir_y(8, oDir);
        var orb = instance_create(_x, _y, o03_FuelOrb);
        orb.direction = oDir;
        orb.speed = 6;
        orb.state = 1;
        orb.pointsWorth = 0;
    }
    
    state = STATE_ACTIVE;
}

if (state == STATE_GROUNDED)
{
}
else if (state == STATE_HOVER)
{
    time += 0.1;
    yy = ystart + (sin(time) * 2);
    y = floor(yy);
}
else if (state == STATE_ACTIVE)
{
    ySpeed += ugrav;
    xSpeed = clamp(xSpeed, -1, 1);
    ySpeed = clamp(ySpeed, -1, 1);
    scrMovX(xSpeed);
    scrMovY(ySpeed);
    
    if (place_meeting(xx + xSpeed, y, oBlockPar) || place_meeting(xx + xSpeed, y, o03_BasketWall))
    {
        var _xs = sign(xSpeed);
        var _safety = 0;
        
        while (!place_meeting(x + _xs, y, oBlockPar) && !place_meeting(x + _xs, y, o03_BasketWall))
        {
            x += _xs;
            
            if (_safety++ >= 100)
                break;
        }
        
        xx = x;
        xSpeed *= -0.5;
    }
    
    if (place_meeting(x, yy + ySpeed, oBlockPar) || place_meeting(x, yy + ySpeed, o03_BasketWall))
    {
        var _ys = sign(ySpeed);
        var _safety = 0;
        
        while (!place_meeting(x, y + _ys, oBlockPar) && !place_meeting(x, y + _ys, o03_BasketWall))
        {
            y += _ys;
            
            if (_safety++ >= 100)
                break;
        }
        
        yy = y;
        xSpeed *= 0.75;
        ySpeed *= -0.75;
        
        if (ySpeed < 0 && abs(xSpeed) < 0.1)
        {
            xSpeed = 0;
            ySpeed = 0;
            image_index = floor(image_index);
            image_speed = 0;
            state = STATE_GROUNDED;
            exit;
        }
    }
    
    image_speed = abs(-ySpeed / 3);
}

if (place_meeting(x, y, o03_eSpikeBall))
{
    for (var i = 0; i < 6; i++)
    {
        var bDir = 30 + (60 * i);
        var _x = x + 8 + lengthdir_x(4, bDir);
        var _y = y + 8 + lengthdir_y(4, bDir);
        var bullet = instance_create(_x, _y, o03_eBullet6);
        bullet.direction = bDir;
        bullet.speed = 0.5;
    }
    
    life = 1;
    scrUFOeDamageA(false);
    var _newBall = instance_create(xstart, ystart, o03_BasketBall);
    
    with (_newBall)
        event_user(0);
}
