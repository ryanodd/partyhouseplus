if (!operational)
    exit;

xPrev = x;
yPrev = y;

if (!init)
{
    dirPrev = dir;
    tank = instance_create(x + 4, y + 4, o16_Trailo);
    tank.dad = id;
    tank.dir = dir;
    moveStep = 1;
    scr16_TankUpdate();
    moveStep = 1;
    upd = false;
    init = true;
}

if (moveStep == 1)
{
    if (t++ == 10)
    {
        t = 0;
        dir = scr16_Move(goDir, dir);
        x += xStep;
        y += yStep;
        scr16_TankUpdate();
        timg++;
        upd = true;
        moveStep = 2;
    }
}

if (moveStep == 2)
{
    if (t++ == 10)
    {
        t = 0;
        x += xStep;
        y += yStep;
        xStep = 0;
        yStep = 0;
        scr16_TankUpdate();
        timg++;
        dirPrev = dir;
        step--;
        upd = true;
        
        if ((dir % 90) == 0)
        {
            var xf = x + lengthdir_x(16, dir - (90 * goDir));
            var yf = y + lengthdir_y(16, dir - (90 * goDir));
            
            if (position_meeting(xf + 8, yf + 8, oBlockSq) || (!position_meeting(xf + 8 + lengthdir_x(16, dir + 180), yf + 8 + lengthdir_y(16, dir + 180), oBlockSq) && !place_meeting(xf, yf, oBlockDPar) && !place_meeting(xf + lengthdir_x(16, dir + 180), yf + lengthdir_y(16, dir + 180), oBlockDPar)))
                goDir *= -1;
        }
        
        moveStep = 1;
    }
}

if (upd)
{
    if (instance_exists(tank))
    {
        if (timg > 2)
            timg = 0;
        
        tank.image_index = timg;
    }
}

if (place_meeting(x, y, o16_PushBlock))
{
    scrSfx(myDeathSound, 55);
    
    with (tank)
        instance_destroy();
    
    x = round(x / 8) * 8;
    y = round(y / 8) * 8;
    instance_create(x, y, o16_FxExplosion);
    instance_destroy();
}
