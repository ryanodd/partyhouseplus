if (activeState == STATE_FROZEN)
    exit;

if (state == 0)
{
    if (collision_line(7296, 3520, 7680, 3520, o24_Player, 0, 0))
    {
        with (o24_Mas)
        {
            currZone = UnknownEnum.Value_7;
            scrBGM(zoneBgm[currZone]);
        }
        
        activeState = STATE_ACTIVE;
        
        for (var i = 0; i < 3; i++)
        {
            with (head[i])
            {
                activeState = STATE_ACTIVE;
                dangerous = true;
            }
        }
        
        if (global.g24_deaths >= 2)
        {
            spawner = instance_create(7296, 3360, o24_eFoolSpawner);
            spawner.spawnRate = 240;
        }
        
        state = 10;
    }
    
    exit;
}
else if (state == 10)
{
    if (t-- <= 0)
    {
        if (pos == 0)
            dir = 1;
        else if (pos == 4)
            dir = -1;
        else
            dir = scrChoose(-1, 1);
        
        pos += dir;
        xAim = x + (32 * dir);
        xsp = 0;
        state = 20;
    }
}
else if (state == 20)
{
    var stop = false;
    
    if (dir == -1)
    {
        if (abs(xx - xAim) < 16)
            xsp *= 0.98;
        else if (xx > xAim)
            xsp -= acc;
        
        if (xx <= xAim)
            stop = true;
    }
    else
    {
        if (abs(xx - xAim) < 16)
            xsp *= 0.98;
        else if (xx < xAim)
            xsp += acc;
        
        if (xx >= xAim)
            stop = true;
    }
    
    if (stop)
    {
        xx = xAim;
        t = scrChoose(60, 150);
        state = 10;
    }
    
    xx += xsp;
    x = round(xx);
}

if (state < 50)
{
    ySin -= 3;
    ySin = scrWrap(ySin, 360);
    yy += (dsin(ySin) * 0.1);
    y = floor(yy);
    var die = 0;
    
    for (var i = 0; i < 3; i++)
    {
        if (verify(head[i]))
        {
            head[i].xBase = x + xHead[i];
            head[i].yBase = y + yHead[i];
        }
        else
        {
            die++;
        }
    }
    
    if (die == 3)
    {
        t = 0;
        muteBGM();
        
        with (spawner)
            instance_destroy();
        
        with (o24_eFool)
        {
            repeat (4)
                var fx = scrFX(s24_FxSmoke, 1/3, x + scrIRandomRange(-8, 8), y + scrIRandomRange(-12, 12));
            
            instance_destroy();
        }
        
        with (o24_eBullet10)
        {
            var fx = scrFX(s24_FxSmoke, 1/3, x, y);
            instance_destroy();
        }
        
        with (o24_FireHaz)
        {
            var fx = scrFX(s24_FxSmoke, 1/3, x, y);
            instance_destroy();
        }
        
        state = 50;
    }
}

if (state == 50)
{
    t++;
    
    if ((t % 5) == 0)
        var fx = instance_create(x + scrIRandomRange(-48, 48), y + scrIRandomRange(-24, 24), o24_FxFire);
    
    if (t >= 120)
    {
        with (o24_Mas)
        {
            currZone = UnknownEnum.Value_3;
            tBgmStart = 30;
            camMode = 51;
            xCamMin = 7296;
            xCamMax = 8064;
            tCamSnap = -60;
            xCamPrev = camera_get_view_x(view_get_camera(0));
            yCamPrev = camera_get_view_y(view_get_camera(0));
            scr24_SetVisibility(UnknownEnum.Value_3);
        }
        
        instance_destroy();
    }
}

enum UnknownEnum
{
    Value_3 = 3,
    Value_7 = 7
}
