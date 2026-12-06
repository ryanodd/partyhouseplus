if (activeState == STATE_FROZEN)
    exit;

if (activeState == STATE_INACTIVE)
{
    if (camera_get_view_x(view_get_camera(0)) >= 10752)
    {
        activeState = STATE_ACTIVE;
        
        with (drone)
            activeState = STATE_ACTIVE;
    }
    else
    {
        exit;
    }
}

if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        if (oPlayer.x > (x - 384 - 384))
            state++;
    }
    
    exit;
}

if (tInvincible > 0)
{
    tInvincible--;
    
    if (tInvincible <= 0)
    {
        tInvincible = -1;
        invincible = 0;
    }
}

if (sSpawn == 0)
{
    if (tSpawn++ >= 60)
    {
        tSpawn = 0;
        
        if (cSpawn > 0)
            cSpawn--;
        
        var ec = instance_number(o24_eLordSpawn);
        
        if (scrIRandomRange(0, cSpawn + ec) == 0)
        {
            iHead = 1;
            sSpawn++;
        }
    }
}
else if (sSpawn == 1)
{
    if (tSpawn++ >= 60)
    {
        tSpawn = 0;
        iHead = 0;
        cSpawn = 3;
        sSpawn++;
    }
}
else if (sSpawn == 2)
{
    if (tSpawn++ >= 10)
    {
        tSpawn = 0;
        var _enemy = instance_create(x - 16, y + 52, o24_eLordSpawn);
        _enemy.visible = true;
        
        if (cSpawn > 0)
            cSpawn--;
        
        if (scrIRandomRange(0, cSpawn) == 0)
        {
            cSpawn = 5;
            sSpawn = 0;
        }
    }
}

if (s3 == 0)
{
    if (global.g24_deaths < 5)
    {
        if (t3-- <= 0)
        {
            t3 = 0;
            i3 = 0;
            s3++;
        }
    }
}
else if (s3 == 1)
{
    if (t3++ >= 5)
    {
        t3 = 0;
        i3 = 1;
        s3++;
    }
}
else if (s3 == 2)
{
    if (t3++ >= 20)
    {
        t3 = 0;
        
        if (instance_exists(oPlayer))
        {
            with (o24_Mas)
                scrSfx(soundLordShot, 50);
            
            var bdir = round(point_direction(x3, y3, oPlayer.x, oPlayer.y + 16) / 20) * 20;
            var bul = instance_create(x3, y3, o24_eBullet11);
            bul.direction = bdir;
            bul.speed = 2.5;
        }
        
        s3++;
    }
}
else if (s3 == 3)
{
    if (t3++ >= 90)
    {
        t3 = 0;
        i3 = 0;
        s3++;
    }
}
else if (s3 == 4)
{
    if (t3++ >= 5)
    {
        t3 = scrChoose(1, 4, 8) * 30;
        i3 = -1;
        s3 = 0;
    }
}

if ((plife - life) >= 40)
{
    plife = life;
    invincible = 2;
    tInvincible = 60;
}
