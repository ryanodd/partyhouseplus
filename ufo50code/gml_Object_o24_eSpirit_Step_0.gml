if (activeState == STATE_INACTIVE)
    exit;

if (state == 0)
{
    t = 120;
    xgr = 0;
    ygr = -64;
    
    if (instance_exists(oPlayer))
    {
        xg = oPlayer.x + xgr;
        yg = oPlayer.y + 16 + ygr;
        
        if (oPlayer.x < x)
            face = -1;
    }
    else
    {
        instance_destroy();
    }
    
    state = 11;
}

if (image_speed > 0.2)
{
    image_speed *= 0.9;
    
    if (image_speed <= 0.2)
    {
        image_index = floor(image_index);
        image_speed = 0.2;
    }
}

if (state == 10)
{
    if (instance_exists(oPlayer))
    {
        var ang = scrIRandomRange(20, 160);
        xgr = lengthdir_x(48, ang);
        ygr = lengthdir_y(48, ang);
        xg = oPlayer.x + xgr;
        yg = oPlayer.y + 16 + ygr;
        xg = max(camera_get_view_x(view_get_camera(0)) + 32, min(camera_get_view_x(view_get_camera(0)) + 352, xg));
        yg = max(camera_get_view_y(view_get_camera(0)) + 32, yg);
        state = 11;
    }
}
else if (state == 11)
{
    if (instance_exists(oPlayer))
    {
        xg = oPlayer.x + xgr;
        yg = oPlayer.y + 16 + ygr;
        
        if (oPlayer.x < x)
            face = -1;
        else
            face = 1;
    }
    
    if (point_distance(x, y + 16, xg, yg) < 32)
        state = 10;
    
    if (t++ >= 180)
    {
        t = 0;
        
        if (instance_exists(oPlayer))
        {
            if (point_distance(x, y + 16, oPlayer.x, oPlayer.y + 16) < 128)
            {
                xg = x;
                yg = y;
                state = 15;
            }
            else
            {
                t = 120;
            }
        }
    }
}
else if (state == 15)
{
    if (t++ >= 30)
    {
        t = 0;
        
        if (instance_exists(oPlayer))
        {
            with (o24_Mas)
                scrSfx(soundSpiritShot, 52);
            
            var bdir = round(point_direction(x, y + 16, oPlayer.x, oPlayer.y + 16) / 10) * 10;
            var bul = instance_create(x, y + 16, o24_eBullet11);
            bul.direction = bdir;
            bul.speed = 2;
            
            if (global.g24_deaths >= 5)
            {
                for (var i = -1; i < 2; i++)
                {
                    bul = instance_create(x, y + 16, o24_eBullet11);
                    bul.direction = bdir + (30 * i);
                    bul.speed = 2;
                }
            }
            
            xsp += lengthdir_x(2, bdir + 180);
            ysp += lengthdir_y(2, bdir + 180);
        }
        
        image_index = floor(image_index);
        image_speed = 1;
        state = 10;
    }
}

if (x < xg)
{
    if (xsp < 1)
        xsp += 0.025;
    else if (xsp > 1)
        xsp *= 0.8;
}
else if (xsp > -1)
{
    xsp -= 0.025;
}
else if (xsp < -1)
{
    xsp *= 0.8;
}

if (y < yg)
{
    if (ysp < 1)
        ysp += 0.025;
    else if (ysp > 1)
        ysp *= 0.8;
}
else if (ysp > -1)
{
    ysp -= 0.025;
}
else if (ysp < -1)
{
    ysp *= 0.8;
}

if (x < (camera_get_view_x(view_get_camera(0)) + 32))
    xsp += 0.1;
else if (x > (camera_get_view_x(view_get_camera(0)) + 352))
    xsp -= 0.1;

if (y < (camera_get_view_y(view_get_camera(0)) + 16))
    ysp += 0.1;

xx += xsp;
yy += ysp;

if (hasBeenInView)
{
    xx = clamp(xx, camera_get_view_x(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384);
    yy = clamp(yy, camera_get_view_y(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 216);
}

if (xsp < 0)
    x = ceil(xx);
else
    x = floor(xx);

if (ysp < 0)
    y = ceil(yy);
else
    y = floor(yy);
