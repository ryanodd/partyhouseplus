if (tPhotoDamage > 0)
    tPhotoDamage--;

if (state == -1)
{
    if (photoed)
        photoed = false;
    
    if (instance_exists(o46_Mas) && instance_exists(oPlayer))
    {
        if (o46_Mas.camMode == 0)
            state = 5;
    }
    
    exit;
}

if (state == 5 && open == 0)
{
    if (tFire < 40)
    {
        tFire++;
    }
    else
    {
        if (verify(o46_Mas))
            scrSfx(o46_Mas.soundEggShot, 45);
        
        tFire = 0;
        var bullet = instance_create(x - 26, y, o46_eBullet1);
        var pp = scr46_ClosestPlayer(x, y);
        
        if (verify(pp))
            bullet.direction = round(point_direction(x, y, pp.x, pp.y) / 10) * 10;
        else
            bullet.direction = 180;
        
        bullet.speed = 2.5;
        bullet.image_index = 1;
        var fx = instance_create(x - 26, y, oFx2);
        fx.sprite_index = sWCircle;
        fx.image_index = 3;
        fx.depth = -60;
    }
    
    ySpeed += 0.05;
    
    if (!place_meeting(x, y + 23 + ySpeed, oBlockPar))
    {
        y += ySpeed;
    }
    else
    {
        ySpeed = -2.5;
        
        if (scrIRandomRange(0, 2) == 0)
        {
            tFire = 0;
            state = 10;
        }
    }
}
else if (state == 10 && open == 0)
{
    ySpeed += 0.05;
    
    if (!place_meeting(x, y + 23 + ySpeed, oBlockPar))
    {
        y += ySpeed;
    }
    else
    {
        if (verify(o46_Mas))
            scrSfx(o46_Mas.soundEggBounce, 45);
        
        ySpeed = -2.5;
        var bullet = instance_create((x - 26) + face, y + 21, o46_eBullet4);
        bullet.direction = 135;
        bullet.speed = 2;
        bullet = instance_create(x + 26 + face, y + 21, o46_eBullet4);
        bullet.direction = 45;
        bullet.speed = 2;
        var fx = scrFX(s46_FxDust, 0.25, (x - 20) + face, y + 16);
        fx = scrFX(s46_FxDust, 0.25, x + 20 + face, y + 16);
        fx.image_xscale = -1;
    }
    
    if (face < 0)
    {
        if (bounce == 0)
        {
            if (x > (camera_get_view_x(view_get_camera(0)) + 24))
            {
                x += face;
            }
            else
            {
                face *= -1;
                bounce++;
            }
        }
        else if (x > xOrig)
        {
            face *= 0.98;
            x += face;
        }
        else
        {
            face = -1;
            x = xOrig;
            bounce = 0;
            state = 5;
        }
    }
    else if (!place_meeting(x + 16, y, oBlockPar))
    {
        x += face;
    }
    else
    {
        face *= -1;
        bounce++;
    }
}

if (open == 0)
{
    if (photoed)
    {
        invincible = 0;
        ySpeedShell = -1;
        open = 1;
    }
}
else if (open == 1)
{
    ySpeedShell += 0.015;
    
    if ((yShell + ySpeedShell) < 0)
    {
        yShell += ySpeedShell;
    }
    else
    {
        invincible = 3;
        yShell = 0;
        open = 0;
        tDraw = 90;
        photoed = false;
    }
}

if (instance_exists(shell[0]))
{
    shell[0].y = y + shellYOff[0] + yShell;
    shell[0].x = x;
}

if (instance_exists(shell[1]))
{
    shell[1].y = y + shellYOff[1];
    shell[1].x = x;
}

if (state > 0)
{
    if (tBean > 0)
    {
        tBean--;
    }
    else
    {
        tBean = scrIRandomRange(30, 120);
        var beanPos = scrIRandomRange(0, 2);
        
        if (beanPos == 0)
            instance_create(4312, 0, o46_eBean90);
        else if (beanPos == 1)
            instance_create(4408, 0, o46_eBean90);
        else
            instance_create(4504, 0, o46_eBean90);
    }
}

if (bonusTimer > 0)
    bonusTimer--;

if (tDraw > 0)
    tDraw--;
