if (!init)
{
    switch (tomatoNum)
    {
        case 0:
            sprite_index = s03_Tomato0;
            break;
        
        case 1:
            sprite_index = s03_Tomato1;
            break;
        
        case 2:
            sprite_index = s03_Tomato2;
            explosionType = 0;
            break;
    }
    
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
xSpeed = clamp(xSpeed, -speedMax, speedMax);
ySpeed = clamp(ySpeed, -speedMax, speedMax);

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
    with (o03_Mas)
        scrSfx(soundTomatoBounce, 60);
    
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
    var _bDir = 100;
    var _x = x + lengthdir_x(4, _bDir);
    var _y = y + lengthdir_y(4, _bDir);
    var bullet = instance_create(_x, _y, o03_eBullet6);
    bullet.direction = _bDir;
    bullet.speed = 2;
    bullet.gravity = 0.02;
    _bDir = 80;
    _x = x + lengthdir_x(4, _bDir);
    _y = y + lengthdir_y(4, _bDir);
    bullet = instance_create(_x, _y, o03_eBullet6);
    bullet.direction = _bDir;
    bullet.speed = 2;
    bullet.gravity = 0.02;
}

x += xSpeed;
y += ySpeed;
y = max(y, 48);
