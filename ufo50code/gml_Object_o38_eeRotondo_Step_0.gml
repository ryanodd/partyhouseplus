event_inherited();

if (!active)
    exit;

if (state == 0)
{
    if (t++ >= 20)
    {
        t = 0;
        
        if (scrIRandomRange(0, 1) == 0 || sp == 10)
        {
            image_index = IMG_SQUAT;
            sp = 0;
            var dir;
            
            if (xpos == 1)
                dir = scrChoose(-1, 1);
            else if (xpos == 0)
                dir = 1;
            else
                dir = -1;
            
            xpos += dir;
            xsp = 0.4266666666666667 * dir;
            state = 1;
        }
        else
        {
            image_index = IMG_SHOOT;
            shotCount = scrChoose(1, 1, 2, 2, 3);
            sp = 10;
            t = 100;
            state = 10;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 10)
    {
        t = 0;
        image_index = IMG_JUMP;
        ysp = -3;
        state++;
    }
}
else if (state == 2)
{
    x += xsp;
    ysp += 0.08;
    var jumptest = scrMovGrav(ysp);
    
    if (jumptest == 1)
    {
        ysp *= 0.6;
    }
    else if (jumptest == 2)
    {
        ysp = 0;
        image_index = IMG_SQUAT;
        x = round(x / 8) * 8;
        state++;
    }
}
else if (state == 3)
{
    if (t++ >= 10)
    {
        t = 0;
        image_index = IMG_IDLE;
        state = 0;
    }
}
else if (state == 10)
{
    if (t++ >= 45)
    {
        t = 0;
        
        if (step++ >= shotCount)
        {
            step = 0;
            image_index = IMG_IDLE;
            state = 0;
        }
        else
        {
            if (scrOnScreenEx(32))
            {
                with (o38_Mas)
                    scrSfx(soundRotondoShoot, 50);
            }
            
            var b = instance_create(x - 20, y - 4, o38_Bomb);
            b.depth = -20;
        }
    }
}
