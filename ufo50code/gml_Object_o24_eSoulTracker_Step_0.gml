if (state == 0)
{
    if (t-- <= 0)
    {
        t = scrChoose(60, 120, 180, 240);
        xOff = scrIRandomRange(-4, 4) * 8;
        yOff = scrIRandomRange(-4, 4) * 8;
        var rrand = scrIRandomRange(0, 4);
        
        if (rrand < 2 && instance_exists(o24_PlayerSoul))
        {
            with (o24_Mas)
                scrSfx(soundSoulTracker, 50, false, false);
            
            t = 60;
            sprite_index = s24_eSoulTrackerAtk;
            image_speed = 0.2;
            attDir = point_direction(x, y, o24_PlayerSoul.x, o24_PlayerSoul.y);
            attDir = round(attDir / 10) * 10;
            xsp *= 0.5;
            ysp *= 0.5;
            spdMax = 1.5;
            state = 2;
        }
        else if (rrand == 3)
        {
            t = 120;
            state = 1;
        }
    }
    
    if (instance_exists(o24_PlayerSoul))
    {
        if (x < ((o24_PlayerSoul.x + xOff) - 8))
            xsp += acc;
        else if (x > (o24_PlayerSoul.x + xOff + 8))
            xsp -= acc;
        else
            xsp *= 0.98;
        
        if (y < ((o24_PlayerSoul.y + yOff) - 8))
            ysp += acc;
        else if (y > (o24_PlayerSoul.y + yOff + 8))
            ysp -= acc;
        else
            ysp *= 0.98;
        
        if (abs(xsp) < 0.01)
            xsp = 0;
        
        if (abs(ysp) < 0.01)
            ysp = 0;
    }
}
else if (state == 1)
{
    if (instance_exists(o24_PlayerSoul))
    {
        if (point_distance(x, y, o24_PlayerSoul.x, o24_PlayerSoul.y) < 96)
        {
            if (x < o24_PlayerSoul.x)
                xsp -= acc;
            else
                xsp += acc;
            
            if (y < o24_PlayerSoul.y)
                ysp -= acc;
            else
                ysp += acc;
        }
        else
        {
            xsp *= 0.99;
            ysp *= 0.99;
            
            if (abs(xsp) < 0.01)
                xsp = 0;
            
            if (abs(ysp) < 0.01)
                ysp = 0;
        }
    }
    
    if (t-- <= 0)
    {
        t = 180;
        state = 0;
    }
}
else if (state == 2)
{
    xsp += lengthdir_x(0.1, attDir);
    ysp += lengthdir_y(0.1, attDir);
    
    if (t-- <= 0)
    {
        t = 180;
        spdMax = 0.8;
        sprite_index = s24_eSoulTracker;
        image_speed = 0.1;
        state = 0;
    }
}

xsp = clamp(xsp, -spdMax, spdMax);
ysp = clamp(ysp, -spdMax, spdMax);
xx += xsp;
yy += ysp;
xx = clamp(xx, camera_get_view_x(view_get_camera(0)) + 8, (camera_get_view_x(view_get_camera(0)) + 384) - 8);
yy = clamp(yy, camera_get_view_y(view_get_camera(0)) + 8, (camera_get_view_y(view_get_camera(0)) + 216) - 8);
x = round(xx);
y = round(yy);

if (state < 2)
{
    if (instance_exists(o24_PlayerSoul))
    {
        if (x < o24_PlayerSoul.x)
            face = 1;
        else
            face = -1;
    }
}
