depth = -((y + 8) - yOff - camera_get_view_y(view_get_camera(0)));

if (tStun > 0)
{
    tStun--;
    exit;
}

if (state == 0)
{
    if (yd < 0)
    {
        yd += 8;
    }
    else
    {
        image_index = IMAGE_DOWN_IDLE;
        invincible = 0;
        state = 10;
    }
}
else if (state == 10)
{
    if (t++ >= 15)
    {
        t = 0;
        
        if (!atready)
        {
            first = false;
            dangerous = true;
            state = 20;
        }
        else
        {
            state = scrChoose(20, 20, 20, 30);
        }
        
        if (state == 20)
        {
            atready = true;
            ygrav = scrChoose(-2, -3);
            var p = scr31_pFind(x, y, 0);
            
            if (p != -1)
                dir = point_direction(x, y, p.x, p.y - 8);
            else
                dir = scrIRandom(11) * 30;
            
            dir += scrChoose(-30, 0, 30);
            dir = scrQuantize(dir, 30);
            dir = scrWrap(dir, 360);
            
            if (dir > 0 && dir <= 180)
                image_index = IMAGE_UP_JUMP;
            else
                image_index = IMAGE_DOWN_JUMP;
        }
        else
        {
            with (o31_Mas)
                scrSfx(soundPorkratSpin, 50, false, false);
            
            atready = false;
            spd = 0;
            dir = scrChoose(45, 135, 225, 315);
            invincible = 2;
            stunnable = false;
            image_index = IMAGE_TORNADO;
        }
    }
}
else if (state == 20)
{
    var xsp = lengthdir_x(spd, dir);
    var ysp = lengthdir_y(spd, dir);
    
    if (!place_meeting(xx + xsp, yy, oBlockPar))
        xx += xsp;
    
    if (!place_meeting(x, yy + ysp, oBlockPar))
        yy += ysp;
    
    ygrav += 0.2;
    yOff += ygrav;
    
    if (yOff >= 0)
    {
        yOff = 0;
        
        if (image_index == IMAGE_UP_JUMP)
            image_index = IMAGE_UP_IDLE;
        else
            image_index = IMAGE_DOWN_IDLE;
        
        state = 10;
    }
}
else if (state == 30)
{
    tImg = ++tImg % 3;
    
    if (tImg == 0)
    {
        image_index++;
        image_index = scrWrapRange(image_index, IMAGE_TORNADO, IMAGE_TORNADO + 3);
    }
    
    t++;
    var xsp = lengthdir_x(spd, dir);
    var ysp = lengthdir_y(spd, dir);
    
    if (!place_meeting(xx + xsp, y, oBlockPar))
    {
        xx += xsp;
    }
    else
    {
        xsp *= -1;
        dir = point_direction(x, y, x + xsp, y + ysp);
        dir = round(dir / 15) * 15;
    }
    
    if (!place_meeting(x, yy + ysp, oBlockPar))
    {
        yy += ysp;
    }
    else
    {
        ysp *= -1;
        dir = point_direction(x, y, x + xsp, y + ysp);
        dir = round(dir / 15) * 15;
    }
    
    var _acc = 0.08;
    
    if (t < 90)
    {
        if (spd < 3)
            spd = min(spd + _acc, 3);
    }
    else if (spd > 0)
    {
        spd = max(spd - _acc, 0);
    }
    else
    {
        t = 0;
        spd = 1;
        invincible = 0;
        stunnable = true;
        
        if (dir > 0 && dir <= 180)
            image_index = IMAGE_UP_IDLE;
        else
            image_index = IMAGE_DOWN_IDLE;
        
        state = 10;
    }
}

x = round(xx);
y = round(yy + yOff);
