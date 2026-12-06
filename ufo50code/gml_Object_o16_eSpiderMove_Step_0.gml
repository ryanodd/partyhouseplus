xPrev = x;
yPrev = y;

if (!init)
{
    t = 30;
    dirPrev = dir;
    tank = instance_create(x + 4, y + 4, o16_eSpider);
    tank.dad = id;
    tank.dir = dir;
    moveStep = 0;
    goDir = scrChoose(-1, 1);
    scr16_TankUpdate();
    init = true;
}

if (moveStep == 0)
{
    if (t++ >= 90)
    {
        t = 0;
        step = scrChoose(1, 3, 3, 5);
        moveStep = 1;
    }
}

if (moveStep == 1)
{
    if (t++ >= mspd)
    {
        t = 0;
        dir = scr16_Move(goDir, dir);
        x += xStep;
        y += yStep;
        scr16_TankUpdate();
        moveStep = 2;
    }
}

if (moveStep == 2)
{
    if (t++ >= mspd)
    {
        t = 0;
        x += xStep;
        y += yStep;
        xStep = 0;
        yStep = 0;
        scr16_TankUpdate();
        dirPrev = dir;
        step--;
        
        if (x == xPrev && y == yPrev)
        {
            goDir *= -1;
            t = 30;
            moveStep = 0;
        }
        else if (step <= 0 && (dir % 90) == 0 && ((x + y) % 32) != 0)
        {
            goDir = scrChoose(-1, 1);
            
            if (scrIRandomRange(0, 2) == 0 && scrOnScreenEx(0))
            {
                moveStep = 10;
            }
            else
            {
                t = scrChoose(-30, 0, 30);
                moveStep = 0;
            }
        }
        else
        {
            moveStep = 1;
        }
    }
}

if (moveStep == 10)
{
    if (t++ >= 20)
    {
        t = 0;
        tank.image_index = 8;
        moveStep++;
    }
}

if (moveStep == 11)
{
    if (t++ >= 20)
    {
        t = 0;
        
        if (instance_exists(oPlayer))
        {
            var bdir = point_direction(x + 8, y + 8, oPlayer.x + 8, oPlayer.y + 8);
            bdir = round(bdir / 15) * 15;
            var bullet = instance_create(round(x + 8 + lengthdir_x(6, bdir)), round(y + 8 + lengthdir_y(6, bdir)), o16_Bullet01);
            bullet.direction = bdir;
            bullet.speed = 2;
            bullet.sprite_index = s16_Bullet02;
            bullet.image_speed = 0.2;
        }
        
        moveStep++;
    }
}

if (moveStep == 12)
{
    if (t++ >= 60)
    {
        t = 0;
        tank.image_index = 0;
        moveStep = 0;
    }
}
